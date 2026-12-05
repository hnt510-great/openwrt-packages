# Copyright (C) 2019 Lucian Cristian <lucian.cristian@gmail.com>
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.

include $(TOPDIR)/rules.mk

PKG_NAME:=libpciaccess
PKG_VERSION:=0.18.1
PKG_RELEASE:=1

PKG_SOURCE_URL:=https://www.x.org/releases/individual/lib/
PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_HASH:=4af43444b38adb5545d0ed1c2ce46d9608cc47b31c2387fc5181656765a6fa76

PKG_MAINTAINER:= Lucian Cristian <lucian.cristian@gmail.com>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=COPYING

PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/meson.mk

define Package/libpciaccess
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=Generic PCI access library
  URL:=https://gitlab.freedesktop.org/xorg/lib/libpciaccess
  DEPENDS:=+LIBPCIACCESS_ZLIB:zlib
endef

define Package/libpciaccess/config
config LIBPCIACCESS_ZLIB
	bool "Read compressed PCI IDs with zlib"
	depends on PACKAGE_libpciaccess
	default n
endef

NATIVE_DEV_DEPENDS:=LIBPCIACCESS_ZLIB:zlib-dev
PKG_CONFIG_DEPENDS+=CONFIG_LIBPCIACCESS_ZLIB
MESON_ARGS += -Dzlib=$(if $(CONFIG_LIBPCIACCESS_ZLIB),enabled,disabled)

define Package/libpciaccess/install
	$(INSTALL_DIR) \
	  $(1)/usr/lib

	$(CP) \
	  $(PKG_INSTALL_DIR)/usr/lib/*.so.* \
	  $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libpciaccess))

define Package/libpciaccess-dev
  $(call Package/libpciaccess)
  TITLE+= development files
  ABI_VERSION:=
  DEPENDS:=+libpciaccess
endef

define Package/libpciaccess-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/include/pciaccess.h $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libpciaccess.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/pciaccess.pc $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,libpciaccess-dev))
