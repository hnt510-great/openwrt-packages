#
# Copyright (C) 2015 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=ibrdtn
PKG_VERSION:=1.0.1
PKG_RELEASE:=4

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://www.ibr.cs.tu-bs.de/projects/ibr-dtn/releases
PKG_HASH:=288b14ccbaefb5e3234065c2778c247797ccb3c7afbb6746bb37dc12c620d360
PKG_MAINTAINER:=Johannes Morgenroth <jm@m-network.de>
PKG_LICENSE:=Apache-2.0

PKG_INSTALL:=1
PKG_FIXUP:=libtool

NATIVE_DEV_DEPENDS += ibrcommon-dev zlib-dev

include $(INCLUDE_DIR)/package.mk

define Package/ibrdtn
  SECTION:=libs
  CATEGORY:=Libraries
  DEPENDS:=+ibrcommon +zlib
  TITLE:=IBR-DTN Library
endef

define Package/ibrdtn/description
 Base library for IBR-DTN daemon and tools.
endef

NATIVE_CONFIGURE_ARGS += \
	--with-compression \
	--without-glib

NATIVE_EXTRA_CXXFLAGS +=-std=c++11

define Package/ibrdtn/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/*.so.* $(1)/usr/lib/
endef

$(eval $(call BuildPackage,ibrdtn))

define Package/ibrdtn-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for ibrdtn
  DEPENDS:=+ibrdtn +ibrcommon-dev +zlib-dev
endef

define Package/ibrdtn-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/ibrdtn-1.0 $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libibrdtn.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/ibrdtn.pc $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,ibrdtn-dev))
