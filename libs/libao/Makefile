#
# Copyright (C) 2006-2014 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=libao
PKG_VERSION:=1.2.0
PKG_RELEASE:=2

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://downloads.xiph.org/releases/ao/
PKG_HASH:=03ad231ad1f9d64b52474392d63c31197b0bc7bd416e58b1c10a329a5ed89caf

PKG_MAINTAINER:=Ted Hess <thess@kitschensync.net>

PKG_LICENSE:=GPL-2.0
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:xiph:libao

PKG_FIXUP:=autoreconf
PKG_INSTALL:=1

NATIVE_DEV_DEPENDS += alsa-lib-dev

include $(INCLUDE_DIR)/package.mk

define Package/libao
  SECTION:=libs
  DEPENDS:=+alsa-lib
  CATEGORY:=Libraries
  TITLE:=A cross platform audio library
  URL:=https://www.xiph.org/ao/
endef

define Package/libao/description
	Libao is a cross-platform audio library that allows programs to
	output audio using a simple API on a wide variety of platforms.
endef

NATIVE_CONFIGURE_ARGS += \
	--enable-shared \
	--enable-static \
	--disable-esd \
	--disable-arts \
	--disable-nas \
	--disable-pulse

NATIVE_EXTRA_CFLAGS += $(FPIC)

define Package/libao/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libao.so.* $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/ao/plugins-4
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/ao/plugins-4/lib*.so $(1)/usr/lib/ao/plugins-4/
endef

$(eval $(call BuildPackage,libao))

define Package/libao-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libao
  DEPENDS:=+libao
endef

define Package/libao-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/ao $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libao.so $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libao.a $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/ao.pc $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,libao-dev))
