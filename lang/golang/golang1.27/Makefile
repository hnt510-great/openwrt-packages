#
# Copyright (C) 2018-2023 Jeffery To
# Copyright (C) 2025-2026 George Sapkin
#
# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=golang1.27
GO_VERSION_MAJOR_MINOR:=1.27
GO_VERSION_PATCH:=4
GO_VERSION_RC:=
PKG_HASH:=73cfb8571aec0c01177687db87163d46aa20e9779672772891aa17654d9a6099

PKG_VERSION:=$(GO_VERSION_MAJOR_MINOR)$(if $(GO_VERSION_RC),.0)$(if $(GO_VERSION_PATCH),.$(GO_VERSION_PATCH))
PKG_FILE_VERSION:=$(GO_VERSION_MAJOR_MINOR)$(if $(GO_VERSION_RC),rc$(GO_VERSION_RC))$(if $(GO_VERSION_PATCH),.$(GO_VERSION_PATCH))
PKG_RELEASE:=1

GO_SOURCE_URLS:=https://go.dev/dl/ \
                https://golang.google.cn/dl/ \
                https://mirrors.nju.edu.cn/golang/ \
                https://mirrors.ustc.edu.cn/golang/

PKG_SOURCE:=go$(PKG_FILE_VERSION).src.tar.gz
PKG_SOURCE_URL:=$(GO_SOURCE_URLS)

PKG_MAINTAINER:=George Sapkin <george@sapk.in>
PKG_LICENSE:=BSD-3-Clause
PKG_LICENSE_FILES:=LICENSE
PKG_CPE_ID:=cpe:/a:golang:go

PKG_BUILD_DIR:=$(BUILD_DIR)/go-$(PKG_VERSION)
PKG_BUILD_PARALLEL:=1
PKG_BUILD_FLAGS:=no-mips16

GO_STAGE0_VERSION:=1.24.13
GO_STAGE0_FILE:=go$(GO_STAGE0_VERSION).linux-amd64.tar.gz

include $(INCLUDE_DIR)/package.mk
include ../golang-package.mk
include ../golang-compiler.mk

PKG_UNPACK:=$(HOST_TAR) -C "$(PKG_BUILD_DIR)" --strip-components=1 -xzf "$(DL_DIR)/$(PKG_SOURCE)"
RSTRIP:=$(subst $(SCRIPT_DIR)/rstrip.sh,../go-strip-helper $(SCRIPT_DIR)/rstrip.sh,$(RSTRIP))

define Download/go-stage0
  FILE:=$(GO_STAGE0_FILE)
  URL:=$(GO_SOURCE_URLS)
  HASH:=1fc94b57134d51669c72173ad5d49fd62afb0f1db9bf3f798fd98ee423f8d730
endef
$(eval $(call Download,go-stage0))

define Build/Prepare
	$(call Build/Prepare/Default)
	mkdir -p "$(PKG_BUILD_DIR)/.stage0"
	$(HOST_TAR) -C "$(PKG_BUILD_DIR)/.stage0" --strip-components=1 -xzf "$(DL_DIR)/$(GO_STAGE0_FILE)"
endef

define Build/Configure
endef

define Build/Compile
	+$(NATIVE_PKG_RUN) --env GOROOT_BOOTSTRAP=/work/src/.stage0 \
		--env GOROOT_FINAL=/usr/lib/go-$(GO_VERSION_MAJOR_MINOR) \
		--env GOAMD64=v1 --env GOENV=off --env GOTOOLCHAIN=local \
		--env GOPROXY=off --env GOSUMDB=off --env GOCACHE=/work/build/.go-cache \
		--env GOMAXPROCS=$(NATIVE_PKG_JOBS) \
		-- /usr/bin/bash -ec 'cd /work/src/src; exec ./make.bash --no-banner'
endef

$(eval $(call GoCompiler/AddProfile,Package,$(PKG_BUILD_DIR),/usr,$(GO_VERSION_MAJOR_MINOR),linux/amd64))

define Package/$(PKG_NAME)/Default
  $(call GoPackage/GoSubMenu)
  TITLE:=Go programming language
  URL:=https://go.dev/
  DEPENDS:=@TARGET_x86_64 @USE_GLIBC
endef

define Package/$(PKG_NAME)/Default/description
  The Go programming language is an open source project to make programmers more
  productive.

  Go is expressive, concise, clean, and efficient. Its concurrency mechanisms
  make it easy to write programs that get the most out of multi-core and
  networked machines, while its novel type system enables flexible and modular
  program construction. Go compiles quickly to machine code yet has the
  convenience of garbage collection and the power of run-time reflection. It's
  a fast, statically typed, compiled language that feels like a dynamically
  typed, interpreted language.
endef

ifeq ($(GO_DEFAULT_VERSION),$(GO_VERSION_MAJOR_MINOR))
  ALT_PRIORITY:=500
else
  ALT_PRIORITY:=100
endif

# go tool requires source present:
# https://github.com/golang/go/issues/4635
define Package/$(PKG_NAME)
  $(call Package/$(PKG_NAME)/Default)
  TITLE+= (compiler)
  DEPENDS+= +golang$(GO_VERSION_MAJOR_MINOR)-src
  EXTRA_DEPENDS:=golang$(GO_VERSION_MAJOR_MINOR)-src (=$(PKG_VERSION)-r$(PKG_RELEASE))
  PROVIDES:=@golang
  $(if $(filter $(GO_DEFAULT_VERSION),$(GO_VERSION_MAJOR_MINOR)),DEFAULT_VARIANT:=1)
  ALTERNATIVES:=\
  $(ALT_PRIORITY):/usr/bin/go:/usr/lib/go-$(GO_VERSION_MAJOR_MINOR)/bin/go \
  $(ALT_PRIORITY):/usr/bin/gofmt:/usr/lib/go-$(GO_VERSION_MAJOR_MINOR)/bin/gofmt
endef

define Package/$(PKG_NAME)/description
  $(call Package/$(PKG_NAME)/Default/description)

  This package provides an assembler, compiler, linker, and compiled libraries
  for the Go programming language.
endef

define Package/$(PKG_NAME)-doc
  $(call Package/$(PKG_NAME)/Default)
  TITLE+= (documentation)
  PKGARCH:=all
  PROVIDES:=@golang-doc
  $(if $(filter $(GO_DEFAULT_VERSION),$(GO_VERSION_MAJOR_MINOR)),DEFAULT_VARIANT:=1)
endef

define Package/$(PKG_NAME)-doc/description
  $(call Package/$(PKG_NAME)/Default/description)

  This package provides the documentation for the Go programming language.
endef

define Package/$(PKG_NAME)-misc
  $(call Package/$(PKG_NAME)/Default)
  TITLE+= (misc source files)
  PKGARCH:=all
  PROVIDES:=@golang-misc
  $(if $(filter $(GO_DEFAULT_VERSION),$(GO_VERSION_MAJOR_MINOR)),DEFAULT_VARIANT:=1)
endef

define Package/$(PKG_NAME)-misc/description
  $(call Package/$(PKG_NAME)/Default/description)

  This package provides the Go compiler miscellaneous sources.
endef

define Package/$(PKG_NAME)-src
  $(call Package/$(PKG_NAME)/Default)
  TITLE+= (source files)
  PKGARCH:=all
  PROVIDES:=@golang-src
  $(if $(filter $(GO_DEFAULT_VERSION),$(GO_VERSION_MAJOR_MINOR)),DEFAULT_VARIANT:=1)
endef

define Package/$(PKG_NAME)-src/description
  $(call Package/$(PKG_NAME)/Default/description)

  This package provides the Go programming language source files needed for
  cross-compilation.
endef

define Package/$(PKG_NAME)-tests
  $(call Package/$(PKG_NAME)/Default)
  TITLE+= (compiler tests)
  DEPENDS+= +golang$(GO_VERSION_MAJOR_MINOR)-src
  EXTRA_DEPENDS:=golang$(GO_VERSION_MAJOR_MINOR)-src (=$(PKG_VERSION)-r$(PKG_RELEASE))
  PKGARCH:=all
  PROVIDES:=@golang-tests
  $(if $(filter $(GO_DEFAULT_VERSION),$(GO_VERSION_MAJOR_MINOR)),DEFAULT_VARIANT:=1)
endef

define Package/$(PKG_NAME)-tests/description
  $(call Package/$(PKG_NAME)/Default/description)

  This package provides the Go compiler tests for stdlib.
endef

define Package/$(PKG_NAME)/install
	$(call GoCompiler/Package/Install/Bin,$(1)/usr,target)
endef

define Package/$(PKG_NAME)-doc/install
	$(call GoCompiler/Package/Install/Doc,$(1)/usr)
endef

define Package/$(PKG_NAME)-misc/install
	$(call GoCompiler/Package/Install/Misc,$(1)/usr)
endef

define Package/$(PKG_NAME)-src/install
	$(call GoCompiler/Package/Install/Src,$(1)/usr,target)
endef

define Package/$(PKG_NAME)-tests/install
	$(call GoCompiler/Package/Install/Tests,$(1)/usr)
endef

# src/debug contains ELF executables as test data and they reference these
# libraries we need to call this to pass CheckDependencies in package-pack.mk
define Package/$(PKG_NAME)-tests/extra_provides
	echo 'libc.so.6 libstdc++.so.6 libtiff.so.6' | tr ' ' '\n'
endef

$(eval $(call BuildPackage,$(PKG_NAME)))
$(eval $(call BuildPackage,$(PKG_NAME)-doc))
$(eval $(call BuildPackage,$(PKG_NAME)-misc))
$(eval $(call BuildPackage,$(PKG_NAME)-src))
$(eval $(call BuildPackage,$(PKG_NAME)-tests))
