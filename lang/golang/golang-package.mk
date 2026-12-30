#
# Copyright (C) 2018-2022 Jeffery To
#
# SPDX-License-Identifier: GPL-2.0-only

ifeq ($(origin GO_INCLUDE_DIR),undefined)
  GO_INCLUDE_DIR:=$(dir $(lastword $(MAKEFILE_LIST)))
endif

include $(GO_INCLUDE_DIR)/golang-values.mk


# Variables (all optional, except GO_PKG) to be set in package
# Makefiles:
#
# GO_PKG (required) - name of Go package
#
#   Go name of the package.
#
#   e.g. GO_PKG:=golang.org/x/text
#
#
# GO_PKG_INSTALL_EXTRA - list of regular expressions, default empty
#
#   Additional files/directories to install. By default, only these
#   files are installed:
#
#   * Files with one of these extensions:
#     .go, .c, .cc, .cpp, .h, .hh, .hpp, .proto, .s
#
#   * Files in any 'testdata' directory
#
#   * go.mod, go.sum and go.work, in any directory
#
#   e.g. GO_PKG_INSTALL_EXTRA:=example.toml marshal_test.toml
#
#
# GO_PKG_INSTALL_ALL - boolean (0 or 1), default false
#
#   If true, install all files regardless of extension or directory.
#
#   e.g. GO_PKG_INSTALL_ALL:=1
#
#
# GO_PKG_SOURCE_ONLY - boolean (0 or 1), default false
#
#   If true, 'go install' will not be called. If the package does not
#   (or should not) build any binaries, then specifying this option will
#   save build time.
#
#   e.g. GO_PKG_SOURCE_ONLY:=1
#
#
# GO_PKG_BUILD_PKG - list of build targets, default ./...
#
#   Build targets for compiling this Go package, i.e. arguments passed
#   to 'go install'.
#
#   e.g. GO_PKG_BUILD_PKG:=github.com/debian/ratt/cmd/...
#
#
# GO_PKG_EXCLUDES - list of regular expressions, default empty
#
#   Patterns to exclude from the build targets expanded from
#   GO_PKG_BUILD_PKG.
#
#   e.g. GO_PKG_EXCLUDES:=examples/
#
#
# GO_PKG_GO_GENERATE - boolean (0 or 1), default false
#
#   If true, 'go generate' will be called on all build targets (as
#   determined by GO_PKG_BUILD_PKG and GO_PKG_EXCLUDES). This is usually
#   not necessary.
#
#   e.g. GO_PKG_GO_GENERATE:=1
#
#
# GO_PKG_GCFLAGS - list of options, default empty
#
#   Additional go tool compile options to use when building targets.
#
#   e.g. GO_PKG_GCFLAGS:=-N -l
#
#
# GO_PKG_LDFLAGS - list of options, default empty
#
#   Additional go tool link options to use when building targets.
#
#   Note that the OpenWrt build system has an option to strip binaries
#   (enabled by default), so -s (Omit the symbol table and debug
#   information) and -w (Omit the DWARF symbol table) flags are not
#   necessary.
#
#   e.g. GO_PKG_LDFLAGS:=-r dir1:dir2 -u
#
#
# GO_PKG_LDFLAGS_X - list of string variable definitions, default empty
#
#   Each definition will be passed as the parameter to the -X go tool
#   link option, i.e. -ldflags "-X importpath.name=value".
#
#   e.g. GO_PKG_LDFLAGS_X:=main.Version=$(PKG_VERSION) main.BuildStamp=$(SOURCE_DATE_EPOCH)
#
#
# GO_PKG_TAGS - list of build tags, default empty
#
#   Build tags to consider satisfied during the build, passed as the
#   parameter to the -tags option for 'go install'.
#
#   e.g. GO_PKG_TAGS:=release,noupgrade
#
#
# GO_PKG_INSTALL_BIN_PATH - target directory path, default /usr/bin
#
#   Directory path under "dest_dir" where binaries will be installed by
#   '$(call GoPackage/Package/Install/Bin,dest_dir)'.
#
#   e.g. GO_PKG_INSTALL_BIN_PATH:=/sbin

# Credit for this package build process (GoPackage/Build/Configure and
# GoPackage/Build/Compile) belong to Debian's dh-golang completely.
# https://salsa.debian.org/go-team/packages/dh-golang


GO_PKG_BUILD_PKG?=./...
GO_PKG_INSTALL_BIN_PATH?=/usr/bin

GO_PKG_BUILD_BIN_DIR:=$(PKG_BUILD_DIR)/.go-bin
GO_PKG_BUILD_DEPENDS_PATH:=/usr/share/gocode

ifdef CONFIG_PKG_ASLR_PIE_ALL
  ifeq ($(strip $(PKG_ASLR_PIE)),1)
    ifeq ($(GO_TARGET_PIE_SUPPORTED),1)
      GO_PKG_ENABLE_PIE:=1
    else
      $(warning PIE buildmode is not supported for $(GO_OS)/$(GO_ARCH))
    endif
  endif
endif

ifdef CONFIG_PKG_ASLR_PIE_REGULAR
  ifeq ($(strip $(PKG_ASLR_PIE_REGULAR)),1)
    ifeq ($(GO_TARGET_PIE_SUPPORTED),1)
      GO_PKG_ENABLE_PIE:=1
    else
      $(warning PIE buildmode is not supported for $(GO_OS)/$(GO_ARCH))
    endif
  endif
endif

ifdef CONFIG_GOLANG_SPECTRE
  ifeq ($(GO_TARGET_SPECTRE_SUPPORTED),1)
    GO_PKG_ENABLE_SPECTRE:=1
  else
    $(warning Spectre mitigations are not supported for $(GO_ARCH))
  endif
endif

define GoPackage/GoSubMenu
  SUBMENU:=Go
  SECTION:=lang
  CATEGORY:=Languages
endef

GO_PKG_DEFAULT_GCFLAGS= \
	$(if $(GO_PKG_ENABLE_SPECTRE),-spectre all)

GO_PKG_DEFAULT_ASMFLAGS= \
	$(if $(GO_PKG_ENABLE_SPECTRE),-spectre all)

GO_PKG_CUSTOM_LDFLAGS= \
	$(GO_PKG_LDFLAGS) \
	$(patsubst %,-X %,$(GO_PKG_LDFLAGS_X))

# Keep the same language files, test data and recipe extras for source APKs.
define GoPackage/Package/Install/Src
	$(INSTALL_DIR) "$(1)$(GO_PKG_BUILD_DEPENDS_PATH)/src/$(GO_PKG)"
	cd "$(PKG_BUILD_DIR)" && \
		find . -path "*/.*" -prune -o -type f -print | \
		grep -E '$(if $(filter 1,$(GO_PKG_INSTALL_ALL)),.*,\.([ch]|cc|cpp|go|hh|hpp|proto|s)$$$$|/testdata/|/go\.(mod|sum|work)$$$$$(foreach re,$(GO_PKG_INSTALL_EXTRA),|$(re)))' | \
		$(TAR) -cf - -T - | $(TAR) -C "$(1)$(GO_PKG_BUILD_DEPENDS_PATH)/src/$(GO_PKG)" -xf -
endef

define GoPackage/Package/Install
	$(if $(filter 1,$(GO_PKG_SOURCE_ONLY)),,$(call GoPackage/Package/Install/Bin,$(1)))
	$(call GoPackage/Package/Install/Src,$(1))
endef

NATIVE_GO_VERSION:=$(GO_DEFAULT_VERSION)
NATIVE_GO:=/usr/lib/go-$(NATIVE_GO_VERSION)/bin/go
# Build/Compile is expanded once before the archive is unpacked.
NATIVE_GO_MOD = $$(if $$(wildcard $(PKG_BUILD_DIR)/$(GO_MODULE_SUBDIR)/vendor/modules.txt),vendor,readonly)

# download can run before any signed APK is available. Use the official Go
# distribution matching the compiler recipe only to fetch locked modules.
# Compilation always uses the signed compiler from NATIVE_TOOL_DEPENDS.
GO_MODULE_DIRS?=$(if $(strip $(GO_PKG)),$(or $(GO_MODULE_SUBDIR),.))
GO_DOWNLOAD_FILE:=go1.27.5.linux-amd64.tar.gz
GO_DOWNLOAD_HASH:=174b28eaedab04ef98bf14ee72d24122d14f66fcde618c76028b61d9f88fff91
GO_DOWNLOAD_SCRIPT:=$(GO_INCLUDE_DIR)/download-modules.sh
GO_CACHE_SCRIPT:=$(GO_INCLUDE_DIR)/module-cache.py

define Download/go-module-tool
  FILE:=$(GO_DOWNLOAD_FILE)
  URL:=https://go.dev/dl/ https://golang.google.cn/dl/
  HASH:=$(GO_DOWNLOAD_HASH)
endef

# Keep sibling modules for upstream local replacements. No source programs
# are executed, and the original release tree remains untouched.
define GoPackage/Prepare/Manifests
	$(HOST_TAR) -tf "$(DL_DIR)/$(PKG_SOURCE)" | \
		grep -E '/(go[.](mod|sum)|vendor/modules[.]txt)$$' > "$(1).files"; \
	$(HOST_TAR) -xf "$(DL_DIR)/$(PKG_SOURCE)" -C "$(1)" --strip-components=1 \
		--verbatim-files-from --no-recursion -T "$(1).files";
endef

define GoPackage/DownloadModules
	$(call GoPackage/Prepare/Manifests,$$tmp/src) \
	$(SHELL) "$(GO_DOWNLOAD_SCRIPT)" "$$tmp" "$(DL_DIR)/$(GO_DOWNLOAD_FILE)" \
		"$(GO_DOWNLOAD_HASH)" "$(GO_MOD_CACHE_DIR)" $(GO_MODULE_DIRS)
endef

ifneq ($(strip $(GO_MODULE_DIRS)),)
  PKG_FILE_DEPENDS+=$(GO_DOWNLOAD_SCRIPT) $(GO_CACHE_SCRIPT) $(GO_MODULE_EXTRA_DEPS)
  ifndef DUMP
    $(eval $(call Download,go-module-tool))
    .PHONY: go-module-sources
    download: go-module-sources
    $(STAMP_PREPARED): | go-module-sources
    go-module-sources: $(DL_DIR)/$(PKG_SOURCE) $(DL_DIR)/$(GO_DOWNLOAD_FILE) $(GO_MODULE_EXTRA_DEPS)
	python3 -B "$(GO_CACHE_SCRIPT)" "$(GO_MOD_CACHE_DIR)" \
		"$(DL_DIR)/$(PKG_SOURCE)" "$(or $(filter-out x,$(PKG_HASH)),$(PKG_MIRROR_HASH))" \
		"$(DL_DIR)/$(GO_DOWNLOAD_FILE)" '$(subst ','\'',$(GoPackage/DownloadModules))' \
		"$(GO_DOWNLOAD_SCRIPT)" $(GO_MODULE_EXTRA_DEPS)
  endif
endif

NATIVE_GO_RUN = $(NATIVE_PKG_RUN) --extra-ro-bind "$(GO_MOD_CACHE_DIR):/work/go-mod" \
	--env GOTOOLCHAIN=local --env GOENV=off --env GOWORK=off \
	--env GOPROXY=off --env GOMODCACHE=/work/go-mod \
	--env GOCACHE=/work/build/.go-cache --env GOMAXPROCS=$(NATIVE_PKG_JOBS) \
	--env GOAMD64=v1 --env CGO_ENABLED=1 --env GOBIN=/work/src/.go-bin

GO_PKG_INSTALL_ARGS = -trimpath -buildvcs=false \
	$(if $(GO_PKG_ENABLE_PIE),-buildmode=pie) \
	$(if $(strip $(GO_PKG_DEFAULT_GCFLAGS)),-gcflags "all=$(GO_PKG_DEFAULT_GCFLAGS)") \
	$(if $(strip $(GO_PKG_DEFAULT_ASMFLAGS)),-asmflags "all=$(GO_PKG_DEFAULT_ASMFLAGS)") \
	$(if $(strip $(GO_PKG_GCFLAGS)),-gcflags "$(GO_PKG_GCFLAGS) $(GO_PKG_DEFAULT_GCFLAGS)") \
	$(if $(strip $(GO_PKG_CUSTOM_LDFLAGS)),-ldflags "$(strip $(GO_PKG_CUSTOM_LDFLAGS))")

define GoPackage/Build/Compile
	$(NATIVE_GO_RUN) --env 'GO_EXCLUDES=$(GO_PKG_EXCLUDES)' -- /usr/bin/bash -ec '\
		export CGO_CFLAGS="$$$${CFLAGS:-}" CGO_CPPFLAGS="$$$${CPPFLAGS:-}" CGO_LDFLAGS="$$$${LDFLAGS:-}"; \
		opts=(-mod=$(NATIVE_GO_MOD) $(if $(GO_PKG_TAGS),-tags "$(GO_PKG_TAGS)")); \
		targets="$$$$(go list "$$$${opts[@]}" $(GO_PKG_BUILD_PKG))"; \
		for pattern in $$$$GO_EXCLUDES; do targets="$$$$(printf "%s\n" "$$$$targets" | grep -v -- "$$$$pattern")"; done; \
		[ -n "$$$$targets" ]; \
		$(if $(filter 1,$(GO_PKG_GO_GENERATE)),go generate "$$$${opts[@]}" $$$$targets;) \
		$(if $(filter 1,$(GO_PKG_SOURCE_ONLY)),exit 0;,) \
		exec go install "$$$${opts[@]}" "$$$$@" $$$$targets' go-native $(GO_PKG_INSTALL_ARGS) $(1)
endef

define GoPackage/Package/Install/Bin
	$(INSTALL_DIR) "$(1)$(GO_PKG_INSTALL_BIN_PATH)"
	$(INSTALL_BIN) "$(GO_PKG_BUILD_BIN_DIR)"/* "$(1)$(GO_PKG_INSTALL_BIN_PATH)/"
endef

ifneq ($(strip $(GO_PKG)),)
  ifeq ($(GO_TARGET_SPECTRE_SUPPORTED),1)
    PKG_CONFIG_DEPENDS+=CONFIG_GOLANG_SPECTRE
  endif

  Build/Configure=
  Build/Compile=$(call GoPackage/Build/Compile)
  NATIVE_TOOL_DEPENDS += golang$(NATIVE_GO_VERSION)
endif

define GoPackage
  ifndef Package/$(1)/install
    Package/$(1)/install=$$(call GoPackage/Package/Install,$$(1))
  endif
endef

define GoBinPackage
  ifndef Package/$(1)/install
    Package/$(1)/install=$$(call GoPackage/Package/Install/Bin,$$(1))
  endif
endef

define GoSrcPackage
  ifndef Package/$(1)/install
    Package/$(1)/install=$$(call GoPackage/Package/Install/Src,$$(1))
  endif
endef
