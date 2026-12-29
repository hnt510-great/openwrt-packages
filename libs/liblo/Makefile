#
# Copyright (C) 2010-2014 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=liblo
PKG_VERSION:=0.36
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=@SF/liblo
PKG_HASH:=c08d14832e8dcf8f06840405824a4f9611a0cb3daed0198946326c740941c8b6

PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>
PKG_LICENSE:=LGPL-2.1-or-later
PKG_LICENSE_FILES:=COPYING

CMAKE_SOURCE_SUBDIR:=cmake
PKG_CONFIG_DEPENDS:=CONFIG_PACKAGE_liblo-utils

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

define Package/liblo/Default
  TITLE:=Lightweight Open Sound Control (OSC)
  URL:=https://liblo.sourceforge.net/
endef

define Package/liblo
$(call Package/liblo/Default)
  SECTION:=libs
  CATEGORY:=Libraries
  SUBMENU:=Sound
  TITLE+= library
  DEPENDS:= +libpthread
endef

define Package/liblo-utils
$(call Package/liblo/Default)
  CATEGORY:=Sound
  TITLE+= utilities
  DEPENDS:= +liblo
endef

CMAKE_OPTIONS += \
	-DWITH_TOOLS=O$(if $(CONFIG_PACKAGE_liblo-utils),N,FF) \
	-DWITH_TESTS=OFF \
	-DWITH_EXAMPLES=OFF \
	-DWITH_CPP_TESTS=OFF \
	-DWITH_STATIC=OFF \
	-DTHREADING=ON

define Package/liblo/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/liblo.so.* $(1)/usr/lib/
endef

define Package/liblo-utils/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(CP) $(PKG_INSTALL_DIR)/usr/bin/osc{dump,send} $(1)/usr/bin/
endef

$(eval $(call BuildPackage,liblo))
$(eval $(call BuildPackage,liblo-utils))

define Package/liblo-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for liblo
  DEPENDS:=+liblo
endef

define Package/liblo-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/lo $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/liblo.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/cmake
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/cmake/liblo $(1)/usr/lib/cmake/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/liblo.pc $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,liblo-dev))
