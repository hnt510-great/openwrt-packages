#
# Copyright (C) 2006-2023 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=lua
PKG_VERSION:=5.4.7
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://www.lua.org/ftp/ \
	https://www.tecgraf.puc-rio.br/lua/ftp/
PKG_HASH:=9fbf5e28ef86c69858f6d3d34eccc32e911c1a28b4120ff3e84aaa70cfbf1e30
PKG_BUILD_PARALLEL:=1
PKG_INSTALL:=1

PKG_MAINTAINER:=Christian Marangi <ansuelsmth@gmail.com>

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=COPYRIGHT
PKG_CPE_ID:=cpe:/a:lua:lua

include $(INCLUDE_DIR)/package.mk

define Package/lua5.4/Default
  SUBMENU:=Lua
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=Lua programming language (version 5.4)
  URL:=https://www.lua.org/
endef

define Package/lua5.4/Default/description
  Lua is a powerful, efficient, lightweight, embeddable scripting language. It
  supports procedural programming, object-oriented programming, functional
  programming, data-driven programming, and data description.
endef

define Package/liblua5.4
$(call Package/lua5.4/Default)
  SUBMENU:=
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE+= (libraries)
  ABI_VERSION:=5.4
endef

define Package/liblua5.4/description
$(call Package/lua5.4/Default/description)
 This package contains the Lua shared libraries, needed by other programs.
endef

define Package/lua5.4
$(call Package/lua5.4/Default)
  DEPENDS:=+liblua5.4
  TITLE+= (interpreter)
endef

define Package/lua5.4/description
$(call Package/lua5.4/Default/description)
  This package contains the Lua language interpreter.
endef

define Package/luac5.4
$(call Package/lua5.4/Default)
  DEPENDS:=+liblua5.4
  TITLE+= (compiler)
endef

define Package/luac5.4/description
$(call Package/lua5.4/Default/description)
  This package contains the Lua language compiler.
endef

define Build/Prepare
	$(call Build/Prepare/Default)
	mv $(PKG_BUILD_DIR)/doc/lua.1 $(PKG_BUILD_DIR)/doc/lua5.4.1
	mv $(PKG_BUILD_DIR)/doc/luac.1 $(PKG_BUILD_DIR)/doc/luac5.4.1
	$(SED) '/^#define LUA_ROOT/i\#define LUA_PATH_DEFAULT "$(LUA_LMOD_DIR)/?.lua;$(LUA_LMOD_DIR)/?/init.lua;$(LUA_CMOD_DIR)/?.lua;$(LUA_CMOD_DIR)/?/init.lua;./?.lua;./?/init.lua"\n#define LUA_CPATH_DEFAULT "$(LUA_CMOD_DIR)/?.so;$(LUA_CMOD_DIR)/loadall.so;./?.so"' \
		$(PKG_BUILD_DIR)/src/luaconf.h
endef

LUA_LMOD_DIR:=/usr/share/lua/5.4
LUA_CMOD_DIR:=/usr/lib/lua/5.4

NATIVE_EXTRA_CFLAGS += -fPIC -std=gnu99

define Build/Compile
	+$(NATIVE_PKG_RUN) $(if $(MAKE_JOBSERVER),--jobserver-auth="$(MAKE_JOBSERVER)") \
		--script '/usr/bin/make $(NATIVE_MAKE_JOB_ARG) CC=gcc INSTALL_ROOT=/usr \
		MYCFLAGS="$$$${CFLAGS:-}" MYLDFLAGS="$$$${LDFLAGS:-}" PKG_VERSION=$(PKG_VERSION) linux'
endef

define Build/Install
	$(NATIVE_PKG_RUN) -- /usr/bin/make INSTALL_TOP=/work/destdir/usr install
endef

define Package/liblua5.4-dev
  $(call Package/liblua5.4)
  TITLE+= development files
  DEPENDS:=+liblua5.4
  ABI_VERSION:=
endef

define Package/liblua5.4-dev/install
	$(INSTALL_DIR) $(1)/usr/include/lua5.4 $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/include/lua5.4/lua.h $(PKG_INSTALL_DIR)/usr/include/lua5.4/lualib.h $(PKG_INSTALL_DIR)/usr/include/lua5.4/luaconf.h $(1)/usr/include/lua5.4/
	$(CP) $(PKG_INSTALL_DIR)/usr/include/lua5.4/lua.hpp $(1)/usr/include/lua5.4/
	$(CP) $(PKG_INSTALL_DIR)/usr/include/lua5.4/lauxlib.h $(1)/usr/include/lua5.4/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/liblua5.4.a $(PKG_INSTALL_DIR)/usr/lib/liblua5.4.so $(1)/usr/lib/
	$(LN) liblua5.4.so.0.0.0 $(1)/usr/lib/liblualib5.4.so
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) ./files/lua5.4.pc.in $(1)/usr/lib/pkgconfig/lua5.4.pc
	$(SED) 's,@VERSION@,$(PKG_VERSION),' $(1)/usr/lib/pkgconfig/lua5.4.pc
	$(LN) lua5.4.pc $(1)/usr/lib/pkgconfig/lua-5.4.pc
	$(LN) lua5.4.pc $(1)/usr/lib/pkgconfig/lua54.pc
endef

define Package/liblua5.4/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/liblua5.4.so.* $(1)/usr/lib/
endef

define Package/lua5.4/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/lua5.4 $(1)/usr/bin/
endef

define Package/luac5.4/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/luac5.4 $(1)/usr/bin/
endef

$(eval $(call BuildPackage,liblua5.4))
$(eval $(call BuildPackage,lua5.4))
$(eval $(call BuildPackage,luac5.4))
$(eval $(call BuildPackage,liblua5.4-dev))
