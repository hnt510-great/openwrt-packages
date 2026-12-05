#
# Copyright (C) 2007-2014 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=tdb
PKG_VERSION:=1.4.14
PKG_RELEASE:=1
PKG_LICENSE:=GPL-2.0

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://www.samba.org/ftp/tdb/
PKG_HASH:=144f407d42ed7a0ec1470a40ef17ad41133fe910bce865dd9fe084d49c907526

NATIVE_TOOL_DEPENDS:=python3
PKG_INSTALL:=1

include $(INCLUDE_DIR)/package.mk
define Package/tdb
  SUBMENU:=Database
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=Trivial Database
  URL:=https://tdb.samba.org/
  MAINTAINER:=
endef

define Package/tdb/description
  TDB is a Trivial Database. In concept, it is very much like GDBM,
  and BSD's DB except that it allows multiple simultaneous writers
  and uses locking internally to keep writers from trampling on
  each other. TDB is also extremely small.
endef

define Package/tdb-dev
  $(call Package/tdb)
  TITLE+= development files
  DEPENDS:=+tdb
endef

define Package/tdb-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/include/tdb.h $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libtdb.so $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/tdb.pc $(1)/usr/lib/pkgconfig/
endef

define Build/Configure
	$(NATIVE_PKG_RUN) -- ./configure --prefix=/usr --libdir=/usr/lib \
		--disable-python --disable-rpath --disable-rpath-install --disable-rpath-private-install
endef

define Package/tdb/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/*.so.* $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/* $(1)/usr/bin/
endef

$(eval $(call BuildPackage,tdb))

$(eval $(call BuildPackage,tdb-dev))
