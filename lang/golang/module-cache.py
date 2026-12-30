#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-2.0-only
"""Reuse a locked Go download only while its actual module cache is complete."""

import fcntl
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile


def sha256(path):
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def identity(path):
    stat = path.stat()
    return stat.st_dev, stat.st_ino, stat.st_size, stat.st_mtime_ns, stat.st_ctime_ns


def digest(value):
    return hashlib.sha256(json.dumps(value).encode()).hexdigest()


def cache_files(cache, output):
    # Go emits a stream of objects for the resolved graph, including version
    # replacements. Local replacements are already inputs to manifest preparation.
    files = set()
    decoder = json.JSONDecoder()
    pos = 0
    while pos < len(output):
        if output[pos].isspace():
            pos += 1
            continue
        module, pos = decoder.raw_decode(output, pos)
        if module.get("Error"):
            raise ValueError(module["Error"])
        for field in ("Info", "GoMod", "Zip", "Dir"):
            files.add(str(Path(module[field]).relative_to(cache)))
        files.add(str(Path(module["Zip"] + "hash").relative_to(cache)))
    return sorted(files)


def cache_digest(cache, files):
    state = []
    for name in files:
        part = Path(name)
        if part.is_absolute() or ".." in part.parts:
            raise ValueError("invalid Go cache path")
        path = cache / part
        if path.suffix == ".zip" and path.with_suffix(".partial").exists():
            raise ValueError(f"incomplete Go module extraction for {path}")
        state.append((name, identity(path)))
    return digest(state)


def reusable(cache, receipt):
    try:
        files, expected = json.loads(receipt.read_text())
        return cache_digest(cache, files) == expected
    except (OSError, ValueError, TypeError):
        return False


def main(cache, source, expected, tool, command, *inputs):
    cache, source, tool = Path(cache), Path(source), Path(tool)
    records = cache / ".openwrt"
    records.mkdir(parents=True, exist_ok=True)

    def key():
        # The expanded recipe includes the pinned tool checksum, module list
        # and manifest overrides. Reuse large archives by verified file identity.
        return digest([command, expected, identity(source), identity(tool),
                       [(name, sha256(Path(name))) for name in (__file__, *inputs)]])

    with (records / (digest(command) + ".lock")).open("a") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX)
        name = key()
        receipt = records / (name + ".json")
        if reusable(cache, receipt):
            return
        if sha256(source) != expected:
            raise ValueError(f"Go source checksum mismatch for {source}")
        with tempfile.TemporaryDirectory() as tmp:
            (Path(tmp) / "src").mkdir()
            result = subprocess.run(["bash", "-euo", "pipefail", "-c", command],
                                    env={**os.environ, "tmp": tmp})
            output = Path(tmp) / "modules.json"
            # With -json Go reports individual errors on stdout.
            if result.returncode and output.exists():
                cache_files(cache, output.read_text())
            result.check_returncode()
            files = cache_files(cache, output.read_text())
            if name != key():
                raise ValueError("Go download inputs changed during preparation")
            pending = receipt.with_suffix(".tmp")
            pending.write_text(json.dumps([files, cache_digest(cache, files)]))
            os.replace(pending, receipt)


if __name__ == "__main__":
    try:
        main(*sys.argv[1:])
    except (OSError, ValueError, KeyError, subprocess.CalledProcessError) as error:
        sys.exit(str(error))
