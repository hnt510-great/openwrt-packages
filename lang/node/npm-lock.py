# SPDX-License-Identifier: GPL-2.0-only
"""Download npm lockfile tarballs, then use those exact files in an offline npm ci."""

import argparse
import base64
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
from urllib.parse import urlsplit
from urllib.request import urlopen


def read_lockfile(source, archive_hash, member):
    if not archive_hash:
        return source.read_bytes()
    with source.open("rb") as stream:
        if hashlib.file_digest(stream, "sha256").hexdigest() != archive_hash:
            raise ValueError(f"Source checksum mismatch: {source}")
    return subprocess.check_output(["tar", "-xOf", source, "--wildcards", "--no-wildcards-match-slash", "*/" + member])


def fetch(url, path, digest):
    if path.is_file():
        with path.open("rb") as existing:
            if hashlib.file_digest(existing, "sha512").digest() == digest:
                return
    with tempfile.TemporaryDirectory(dir=path.parent) as directory:
        temporary = Path(directory) / path.name
        with urlopen(url, timeout=120) as remote, temporary.open("wb") as output:
            shutil.copyfileobj(remote, output)
        with temporary.open("rb") as stream:
            if hashlib.file_digest(stream, "sha512").digest() != digest:
                raise ValueError(f"Integrity mismatch: {url}")
        temporary.replace(path)


def npm_entries(data, sources):
    lock = json.loads(data)
    if lock["lockfileVersion"] != 3:
        raise ValueError("Expected an npm v3 lockfile")
    workspaces = set(lock["packages"][""].get("workspaces", []))
    for name, entry in lock["packages"].items():
        if not name or name in workspaces:
            continue
        if entry.get("link") and entry["resolved"] in workspaces:
            continue
        entry["resolved"] = register(sources, entry["resolved"], entry["integrity"])
    # Keep integrity fields for npm's own verification in the sandbox.
    return json.dumps(lock, indent=2) + "\n"


def register(sources, url, integrity):
    parsed = urlsplit(url)
    registries = {"registry.npmjs.org", "registry.npmmirror.com", "registry.yarnpkg.com"}
    if parsed.scheme != "https" or parsed.netloc not in registries:
        raise ValueError(f"Unexpected registry: {url}")
    algorithm, encoded = integrity.split("-", 1)
    digest = base64.b64decode(encoded, validate=True)
    if algorithm != "sha512" or len(digest) != 64:
        raise ValueError(f"Expected SHA-512 integrity: {url}")
    sources[digest] = "https://registry.npmjs.org" + parsed.path
    return "file:/work/npm-tarballs/" + digest.hex() + ".tgz"


def yarn_entries(data, sources, extra_integrity):
    # Classic Yarn locks can include a GitHub snapshot without SRI. Require a
    # separately pinned digest for that exact URL instead of trusting Git refs.
    extras = dict(item.split("=", 1) for item in extra_integrity)
    entries = data.decode().split("\n\n")
    for index, block in enumerate(entries):
        if not block.strip() or block.startswith("#"):
            continue
        url = re.search(r'^  resolved "([^"]+)"$', block, re.M)[1]
        if url in extras:
            digest = bytes.fromhex(extras[url])
            if len(digest) != 64 or not url.startswith("https://codeload.github.com/"):
                raise ValueError(f"Invalid GitHub snapshot: {url}")
            sources[digest] = url
            local = "file:/work/npm-tarballs/" + digest.hex() + ".tgz"
            block += "\n  integrity sha512-" + base64.b64encode(digest).decode()
        else:
            integrity = re.search(r"^  integrity (\S+)", block, re.M)[1]
            local = register(sources, url, integrity)
        entries[index] = block.replace('resolved "' + url + '"', 'resolved "' + local + '"')
    return "\n\n".join(entries)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("action", choices=["fetch", "prepare"])
    parser.add_argument("source", type=Path)
    parser.add_argument("cache", type=Path)
    parser.add_argument("--archive-hash")
    parser.add_argument("--member", default="package-lock.json")
    parser.add_argument("--snapshot", action="append", default=[])
    args = parser.parse_args()
    data = read_lockfile(args.source, args.archive_hash, args.member)
    sources = {}
    if args.member.endswith("yarn.lock"):
        lock = yarn_entries(data, sources, args.snapshot)
    else:
        lock = npm_entries(data, sources)
    files = [(url, args.cache / (digest.hex() + ".tgz"), digest)
             for digest, url in sources.items()]

    if args.action == "fetch":
        args.cache.mkdir(parents=True, exist_ok=True)
        with ThreadPoolExecutor(max_workers=6) as pool:
            tasks = [pool.submit(fetch, url, path, digest) for url, path, digest in files]
            for task in tasks:
                task.result()
    else:
        # Keep every integrity field for npm's own verification in the sandbox.
        for _, path, _ in files:
            if not path.is_file():
                raise FileNotFoundError(path)
        args.source.write_text(lock)


if __name__ == "__main__":
    main()
