include $(TOPDIR)/rules.mk

PKG_NAME:=crun
PKG_VERSION:=1.28
PKG_RELEASE:=1

# The release archive includes libocispec and upstream's .tarball-version
# and .tarball-git-version.h, both missing from the GitHub tag snapshot.
PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION)-release.tar.gz
PKG_SOURCE_URL:=https://github.com/containers/crun/releases/download/$(PKG_VERSION)
PKG_SOURCE_URL_FILE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_HASH:=eb8fe73ffe44d868b14bb94fa6c295bd57e8bf023de43b61579da826c07cc406

NATIVE_DEV_DEPENDS:=libseccomp-dev libcap-dev libjson-c-dev OPENWRT_SYSTEMD:systemd-dev
NATIVE_TOOL_DEPENDS:=python3 gperf
PKG_BUILD_PARALLEL:=1
PKG_INSTALL:=1
PKG_CONFIG_DEPENDS:=CONFIG_OPENWRT_SYSTEMD

PKG_MAINTAINER:=Oskari Rauta <oskari.rauta@gmail.com>
PKG_LICENSE:=GPL-2.0-or-later
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:crun_project:crun

include $(INCLUDE_DIR)/package.mk

define Package/crun
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=crun
  URL:=https://github.com/containers/crun
  DEPENDS:=@!arc +libseccomp +libcap +libjson-c +OPENWRT_SYSTEMD:libsystemd
endef

define Package/crun/description
  A fast and low-memory footprint OCI Container Runtime fully written in C.
endef

NATIVE_CONFIGURE_ARGS += \
	--$(if $(CONFIG_OPENWRT_SYSTEMD),enable,disable)-systemd \
	--enable-caps \
	--enable-dl \
	--enable-seccomp \
	--enable-bpf

define Package/crun/install
	$(INSTALL_DIR) $(1)/usr/bin/
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/crun $(1)/usr/bin/
endef

$(eval $(call BuildPackage,crun))
