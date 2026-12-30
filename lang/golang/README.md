# Go toolchain package

Upstream Go releases are announced on [golang-announce](https://groups.google.com/g/golang-announce).
Source archives and checksums are published at [go.dev/dl](https://go.dev/dl).

## Native consumers

For x86/64, set GO_PKG before including golang-package.mk. The template
selects the signed golang1.27 APK and its matching source package, and runs
Go in the package sandbox. Use GO_MODULE_SUBDIR for a nested module and
GO_MODULE_DIRS for multiple modules. Keep go.mod and go.sum in sync with
the release source, including local replacements.

The download phase reads the verified source manifests with the official
pinned Linux amd64 Go distribution. It rejects changes to the manifests.
Go projects with a vendor/modules.txt use the upstream vendor tree.
Compilation receives a read-only module cache and GOPROXY=off.

The download step keeps receipts under `$(DL_DIR)/go-mod-cache/.openwrt`.
On a cache hit it checks the files and module directories reported by Go
without rescanning their contents. A missing recorded path, an interrupted
extraction or changed inputs trigger preparation again.
List external manifests, patches and local replacement archives in
`GO_MODULE_EXTRA_DEPS` when overriding `GoPackage/Prepare/Manifests`.

## Updating the Go toolchain

When merging upstream changes, update GO_DEFAULT_VERSION, the source
version and SHA-256, the required stage0 distribution, and the matching
download tool version and SHA-256 together. The signed Go compiler builds
from the Go source archive using the bootstrap tool inside the sandbox.
Keep the single native path when adapting upstream HostBuild changes.
Upstream stable-branch host package maintenance does not apply here.

## Commit format

Include all addressed CVEs as `Fixes:` trailers in version update commits:

```yaml
Fixes: CVE-YYYY-NNNNN
Fixes: CVE-YYYY-MMMMM
```

Include the upstream release link in the commit body:

```yaml
Changes: https://github.com/golang/go/issues?q=milestone%3AGo1.<minor>.<patch>+label%3ACherryPickApproved
```
