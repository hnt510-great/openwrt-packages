#!/bin/sh
# SPDX-License-Identifier: GPL-2.0-only
set -eu

tmp=$1
archive=$2
checksum=$3
cache=$4
shift 4

cd "$tmp/src"
manifests() {
	find . -type f \( -name go.mod -o -name go.sum \) -print0 |
		LC_ALL=C sort -z | xargs -0 -r sha256sum
}

# No user configuration, credentials from go env, or automatic toolchain
# downloads. Only the module cache is shared with subsequent builds.
export GOENV=off GOTOOLCHAIN=local GOWORK=off GOFLAGS=
export GOPATH="$tmp/gopath" GOCACHE="$tmp/cache" GOMODCACHE="$cache"
export GOROOT="$tmp/go" GOSUMDB=sum.golang.org
unset GONOSUMDB GOPRIVATE
manifests > "$tmp/locked"
: > "$tmp/modules.json"
for module in "$@"; do
	[ ! -f "$module/vendor/modules.txt" ] || continue
	if [ ! -f "$module/go.mod" ]; then
		echo "No go.mod or vendor/modules.txt for $module" >&2
		exit 1
	fi
	if [ ! -d "$GOROOT" ]; then
		printf '%s  %s\n' "$checksum" "$archive" | sha256sum -c -
		tar -C "$tmp" -xzf "$archive"
	fi
	# Go 1.17+ without 'all' fetches the modules required by the manifest.
	# A release missing sums must receive a reviewed lock update first.
	(cd "$module" && "$GOROOT/bin/go" mod download -json) >> "$tmp/modules.json"
done
manifests > "$tmp/downloaded"
if ! cmp -s "$tmp/locked" "$tmp/downloaded"; then
	echo "Go dependency download changed go.mod or go.sum" >&2
	exit 1
fi
