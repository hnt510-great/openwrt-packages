#
# Copyright (C) 2010-2014 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=luasql
PKG_VERSION:=2.7.0
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/lunarmodules/luasql/tar.gz/$(PKG_VERSION)?
PKG_HASH:=15de59f0ea1a2ab205a11e0115d760f8e0c3fee0d3fcc37f52e326a53236e0c7

PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=doc/us/license.html

NATIVE_DEV_DEPENDS:=liblua-dev
NATIVE_DEV_DEPENDS/mysql:=libmariadb-dev zlib-dev
NATIVE_DEV_DEPENDS/postgres:=libpq-dev
NATIVE_DEV_DEPENDS/sqlite3:=libsqlite3-dev

include $(INCLUDE_DIR)/package.mk

define Package/luasql/Default
  SUBMENU:=Lua
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=Lua SQL binding
  URL:=https://lunarmodules.github.io/luasql/
  DEPENDS:= +lua
endef

define Package/luasql/Default/description
 LuaSQL is a simple interface from Lua to a DBMS.
endef

define Package/luasql-mysql
$(call Package/luasql/Default)
  TITLE+= for MySQL
  DEPENDS+= +libmysqlclient
  VARIANT:=mysql
endef

define Package/luasql-mysql/description
$(call Package/luasql/Default/description)
 .
 This package contains the MySQL binding.
endef

define Package/luasql-pgsql
$(call Package/luasql/Default)
  TITLE+= for PostgreSQL
  DEPENDS+= +libpq
  VARIANT:=postgres
endef

define Package/luasql-pgsql/description
$(call Package/luasql/Default/description)
 .
 This package contains the PostgreSQL binding.
endef

define Package/luasql-sqlite3
$(call Package/luasql/Default)
  TITLE+= for SQLite 3
  DEPENDS+= +libsqlite3
  VARIANT:=sqlite3
endef

define Package/luasql-sqlite3/description
$(call Package/luasql/Default/description)
 .
 This package contains the SQLite 3 binding.
endef

NATIVE_EXTRA_CFLAGS+=-fPIC -std=gnu99 -DLUA_USE_LINUX
NATIVE_MAKE_FLAGS+=LIB_OPTION=-shared
ifeq ($(BUILD_VARIANT),mysql)
  NATIVE_MAKE_FLAGS+=DRIVER_INCS_mysql=-I/usr/include/mariadb DRIVER_LIBS_mysql="-lmariadb -lz"
else ifeq ($(BUILD_VARIANT),postgres)
  NATIVE_MAKE_FLAGS+=DRIVER_LIBS_postgres=-lpq
else ifeq ($(BUILD_VARIANT),sqlite3)
  NATIVE_MAKE_FLAGS+=DRIVER_LIBS_sqlite="-lsqlite3 -lpthread"
endif

define Build/Compile
	$(call Build/Compile/Default,$(BUILD_VARIANT))
endef

define Package/Install/Default
	$(INSTALL_DIR) $(1)/usr/lib/lua/luasql
	$(CP) $(PKG_BUILD_DIR)/src/*.so $(1)/usr/lib/lua/luasql/
endef

Package/luasql-mysql/install = $(Package/Install/Default)
Package/luasql-pgsql/install = $(Package/Install/Default)
Package/luasql-sqlite3/install = $(Package/Install/Default)

$(eval $(call BuildPackage,luasql-mysql))
$(eval $(call BuildPackage,luasql-pgsql))
$(eval $(call BuildPackage,luasql-sqlite3))
