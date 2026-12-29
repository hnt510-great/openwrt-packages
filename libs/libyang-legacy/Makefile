#
# Copyright (C) 2017 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=libyang-legacy
PKG_VERSION:=3.13.6
PKG_RELEASE:=1

PKG_SOURCE:=libyang-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/CESNET/libyang/tar.gz/v$(PKG_VERSION)?
PKG_HASH:=5cd5018f39c830f97d70616c003990287ce5e820ae2792763a49e2a1f63af8d6

PKG_BUILD_DIR:=$(BUILD_DIR)/libyang-$(PKG_VERSION)

PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>
PKG_LICENSE:=BSD-3-Clause
PKG_LICENSE_FILES:=LICENSE
PKG_CPE_ID:=cpe:/a:cesnet:libyang

CMAKE_INSTALL:=1
CMAKE_BINARY_SUBDIR:=build

NATIVE_DEV_DEPENDS += libpcre2-dev libxxhash-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

define Package/libyang-legacy
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=YANG data modeling language library (legacy v3 ABI)
  URL:=https://github.com/CESNET/libyang
  DEPENDS:=+libpcre2 +libpthread +libxxhash
endef

define Package/libyang-legacy/description
  libyang-legacy ships the libyang 3.x runtime (libyang.so.3) for binaries
  still linked against the legacy ABI. It is install-time co-installable
  with libyang 5.x (libyang.so.5), whose SONAME differs.

  Select libyang-legacy-dev in an isolated build root for the v3 API.
endef

define Package/libyang-legacy/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libyang.so.3* $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libyang-legacy))

define Package/libyang-legacy-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libyang-legacy
  DEPENDS:=+libyang-legacy +libpcre2-dev +libxxhash-dev
  CONFLICTS:=libyang-dev
endef

define Package/libyang-legacy-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/libyang $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libyang.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libyang.pc $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,libyang-legacy-dev))
