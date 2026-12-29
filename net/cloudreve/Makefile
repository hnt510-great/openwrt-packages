# SPDX-License-Identifier: GPL-3.0-only
#
# Copyright (C) 2021 ImmortalWrt.org

include $(TOPDIR)/rules.mk

PKG_NAME:=cloudreve
PKG_VERSION:=4.18.0
PKG_RELEASE:=1

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://github.com/cloudreve/Cloudreve.git
PKG_SOURCE_VERSION:=$(PKG_VERSION)
PKG_MIRROR_HASH:=138ceee15bba6e6a87c6d478b94b725be4c893f5c7353aff897e04a07a8a05a4

PKG_LICENSE:=GPL-3.0-only
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=Tianling Shen <cnsztl@immortalwrt.org>
PKG_CPE_ID:=cpe:/a:cloudreve:cloudreve

NATIVE_TOOL_DEPENDS:=node-yarn python3
PKG_BUILD_PARALLEL:=1
PKG_BUILD_FLAGS:=no-mips16

GO_PKG:=github.com/cloudreve/Cloudreve/v4
GO_PKG_EXCLUDES:=pkg/request/ssrftest
GO_PKG_LDFLAGS_X:= \
	$(GO_PKG)/application/constants.BackendVersion=$(PKG_VERSION) \
	$(GO_PKG)/application/constants.LastCommit=$(PKG_VERSION)

include $(INCLUDE_DIR)/package.mk
# The Go download target expands STAMP_PREPARED before npm-lock.mk is read.
PKG_FILE_DEPENDS+=$(CURDIR)/../../lang/node/npm-lock.mk $(CURDIR)/../../lang/node/npm-lock.py
include ../../lang/golang/golang-package.mk

define Package/cloudreve
  SECTION:=net
  CATEGORY:=Network
  SUBMENU:=Cloud Manager
  TITLE:=A project helps you build your own cloud in minutes
  URL:=https://cloudreve.org
  DEPENDS:=@(aarch64||arm||i386||i686||riscv64||x86_64) +ca-bundle
endef

define Package/cloudreve/description
  Self-deployed file management and sharing system, supports multiple
  storage providers.
endef

NPM_LOCK_SOURCE:=$(DL_DIR)/$(PKG_SOURCE)
NPM_ARCHIVE_HASH:=$(PKG_MIRROR_HASH)
NPM_LOCK_MEMBER:=assets/yarn.lock
YARN_SNAPSHOTS:=https://codeload.github.com/xqq/webworkify-webpack/tar.gz/24d1e719b4a6cac37a518b2bb10fe124527ef4ef=0cfa8d5bc09244d07ee707e889ae9eeb7034e00b8e9e414fb0164cb440764cc6d06c10dc9abb018309a9a62099665be5d6f7bd8b6a7a7fd8af08cb64cfcabcec
include ../../lang/node/npm-lock.mk

define Build/Prepare
	$(call Build/Prepare/Default)
	$(call Npm/Prepare,$(PKG_BUILD_DIR))
endef

define Build/Compile
	$(NATIVE_PKG_RUN) --chdir /work/src/assets --env YARN_CACHE_FOLDER=/work/build/yarn --script '\
		yarn install --offline --frozen-lockfile && \
		yarn version --new-version $(PKG_VERSION) --no-git-tag-version --offline && \
		yarn --offline run build'
	$(NATIVE_PKG_RUN) -- /usr/bin/python3 -c 'import shutil; shutil.make_archive("application/statics/assets", "zip", ".", "assets/build")'
	$(call GoPackage/Build/Compile)
endef

define Package/cloudreve/install
	$(call GoPackage/Package/Install/Bin,$(PKG_INSTALL_DIR))

	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/Cloudreve $(1)/usr/bin/cloudreve
endef

$(eval $(call GoBinPackage,cloudreve))
$(eval $(call BuildPackage,cloudreve))
