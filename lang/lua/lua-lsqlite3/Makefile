#
# Copyright (C) 2006-2016 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=lsqlite3
PKG_VERSION:=0.9.5
PKG_RELEASE:=1

PKG_SOURCE:=lsqlite3_fsl09y.zip
PKG_SOURCE_URL:=https://lua.sqlite.org/home/zip/
PKG_HASH:=d38402aa7640055d260c1246c36e6d6d31b425a25a805431f13695694466b722

PKG_LICENSE:=MIT
PKG_MAINTAINER:=Oskari Rauta <oskari.rauta@gmail.com>

PKG_BUILD_DIR:=$(BUILD_DIR)/lsqlite3-$(BUILD_VARIANT)/$(basename $(PKG_SOURCE))

NATIVE_DEV_DEPENDS:=libsqlite3-dev
NATIVE_DEV_DEPENDS/lua-51:=liblua-dev
NATIVE_DEV_DEPENDS/lua-53:=liblua5.3-dev

include $(INCLUDE_DIR)/package.mk

define Package/lsqlite3/default
  SUBMENU:=Lua
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=Lua wrapper for the SQLite3 library
  URL:=https://lua.sqlite.org/home/home
  DEPENDS:=+libsqlite3
endef

define Package/lsqlite3
  $(Package/lsqlite3/default)
  DEPENDS+=+liblua
  VARIANT:=lua-51
endef

define Package/lsqlite3-lua5.3
  $(Package/lsqlite3/default)
  DEPENDS+=+liblua5.3
  VARIANT:=lua-53
endef

define Package/lsqlite3/default/description
 LuaSQLite3 is a thin wrapper around the public domain SQLite3 database engine.
endef

Package/lsqlite3/description = $(Package/lsqlite3/default/description)
Package/lsqlite3-lua5.3/description = $(Package/lsqlite3/default/description)

ifeq ($(BUILD_VARIANT),lua-53)
  NATIVE_EXTRA_CFLAGS+=-I/usr/include/lua5.3
endif

define Build/Compile
	$(NATIVE_PKG_RUN) --script 'gcc $$$${CPPFLAGS:-} $$$${CFLAGS:-} -fPIC -shared \
		-std=gnu99 -DLUA_USE_LINUX -DLSQLITE_VERSION=\"$(PKG_VERSION)\" -o lsqlite3.so lsqlite3.c -lsqlite3 -lpthread $$$${LDFLAGS:-}'
endef

define Package/lsqlite3/install
	$(INSTALL_DIR) $(1)/usr/lib/lua
	$(CP) $(PKG_BUILD_DIR)/*.so $(1)/usr/lib/lua/
endef

define Package/lsqlite3-lua5.3/install
	$(INSTALL_DIR) $(1)/usr/local/lib/lua/5.3
	$(CP) $(PKG_BUILD_DIR)/*.so $(1)/usr/local/lib/lua/5.3
endef

$(eval $(call BuildPackage,lsqlite3))
$(eval $(call BuildPackage,lsqlite3-lua5.3))
