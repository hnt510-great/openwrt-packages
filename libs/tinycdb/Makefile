# 
# Copyright (C) 2014 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=tinycdb
PKG_RELEASE:=4
PKG_SOURCE_URL:=https://www.corpit.ru/mjt/tinycdb/
PKG_VERSION:=0.78
PKG_HASH:=50678f432d8ada8d69f728ec11c3140e151813a7847cf30a62d86f3a720ed63c
PKG_MAINTAINER:=Denis Shulyaka <Shulyaka@gmail.com>
PKG_LICENSE:=NLPL

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz

PKG_INSTALL:=1

include $(INCLUDE_DIR)/package.mk

CDB_INST_STRING:=prefix=/usr install install-sharedlib install-piclib

define Package/tinycdb
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=a Constant DataBase
  URL:=https://www.corpit.ru/mjt/tinycdb.html
  ABI_VERSION=1
endef

define Package/tinycdb/description
 TinyCDB is a very fast and simple package for creating and reading constant data bases
endef

define Package/tinycdb/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libcdb.so.$(ABI_VERSION)* $(1)/usr/lib
endef

define Build/Compile
	$(NATIVE_PKG_RUN) --script 'exec make CFLAGS="$$$${CPPFLAGS:-} $$$$CFLAGS" LDFLAGS="$$$$LDFLAGS" shared staticlib piclib'
endef

define Build/Install
	$(call Build/Install/Default,$(CDB_INST_STRING))
endef

$(eval $(call BuildPackage,tinycdb))

define Package/tinycdb-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for tinycdb
  DEPENDS:=+tinycdb
endef

define Package/tinycdb-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/cdb.h $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libcdb.{a,so} $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libcdb_pic.a $(1)/usr/lib/
endef

$(eval $(call BuildPackage,tinycdb-dev))
