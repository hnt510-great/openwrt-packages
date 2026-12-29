#
# Copyright (C) 2014 - 2018 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=libxslt
PKG_VERSION:=1.1.42
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=@GNOME/libxslt/$(basename $(PKG_VERSION))
PKG_HASH:=85ca62cac0d41fc77d3f6033da9df6fd73d20ea2fc18b0a3609ffb4110e1baeb

PKG_MAINTAINER:=Jiri Slachta <jiri@slachta.eu>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:xmlsoft:libxslt

NATIVE_DEV_DEPENDS:=libxml2-dev
CMAKE_BINARY_SUBDIR:=openwrt-build

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

define Package/libxslt
  SECTION:=libs
  CATEGORY:=Libraries
  DEPENDS:=+libxml2
  TITLE:=Gnome XSLT library
  URL:=https://gitlab.gnome.org/GNOME/libxslt
endef

define Package/libxslt/description
 A library for XML transformation using XSLT.
endef

define Package/libexslt
  SECTION:=libs
  CATEGORY:=Libraries
  DEPENDS:=+libxslt
  TITLE:=Gnome XSLT library Extension
  URL:=https://gitlab.gnome.org/GNOME/libxslt
endef

define Package/libexslt/description
 An extension for XSLT.
endef

define Package/xsltproc
  SECTION:=utils
  CATEGORY:=Utilities
  DEPENDS:=+libxslt +libexslt
  TITLE:=Gnome XSLT xsltproc Utility
  URL:=https://gitlab.gnome.org/GNOME/libxslt
endef

define Package/xsltproc/description
 XSLT XML transformation utility.
endef

CMAKE_OPTIONS += \
	-DBUILD_SHARED_LIBS=ON \
	-DLIBXSLT_WITH_DEBUGGER=OFF \
	-DLIBXSLT_WITH_CRYPTO=OFF \
	-DLIBXSLT_WITH_MEM_DEBUG=OFF \
	-DLIBXSLT_WITH_MODULES=OFF \
	-DLIBXSLT_WITH_PROFILER=ON \
	-DLIBXSLT_WITH_PYTHON=OFF \
	-DLIBXSLT_WITH_TESTS=OFF \
	-DLIBXSLT_WITH_THREADS=ON \
	-DLIBXSLT_WITH_XSLT_DEBUG=OFF

define Package/libxslt/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) \
		$(PKG_INSTALL_DIR)/usr/lib/libxslt.so.* \
		$(1)/usr/lib/
endef

define Package/libexslt/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) \
		$(PKG_INSTALL_DIR)/usr/lib/libexslt.so.* \
		$(1)/usr/lib/
endef

define Package/xsltproc/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) \
		$(PKG_INSTALL_DIR)/usr/bin/xsltproc \
		$(1)/usr/bin/
endef

define Package/libxslt-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libxslt and libexslt
  DEPENDS:=+libxslt +libexslt +libxml2-dev
endef

define Package/libxslt-dev/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/xslt-config $(1)/usr/bin/
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/include/{libxslt,libexslt} $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/{libxslt.so,libexslt.so,cmake} $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/{libxslt,libexslt}.pc $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,libxslt))
$(eval $(call BuildPackage,libxslt-dev))
$(eval $(call BuildPackage,libexslt))
$(eval $(call BuildPackage,xsltproc))
