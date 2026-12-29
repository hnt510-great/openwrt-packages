#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=luaposix
PKG_VERSION:=37.0
PKG_RELEASE:=1

PKG_SOURCE_URL:=https://codeload.github.com/$(PKG_NAME)/$(PKG_NAME)/tar.gz/v$(PKG_VERSION)?
PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_HASH:=3a0cf9fc9459ae0975afd1e24ea552decfcda2231651a0d3bd6e1f075e089e01
PKG_MAINTAINER:=Maxim Storchak <m.storchak@gmail.com>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=COPYING

NATIVE_DEV_DEPENDS:=liblua-dev libcrypt-compat-dev
NATIVE_TOOL_DEPENDS:=lua lua-bit32

include $(INCLUDE_DIR)/package.mk

define Package/luaposix
  SUBMENU:=Lua
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=POSIX binding for LuaJIT, Lua 5.1, 5.2 and 5.3
  URL:=https://github.com/luaposix/luaposix
  DEPENDS:= +USE_GLIBC:libcrypt-compat +lua +lua-bit32
endef

define Package/luaposix/description
  luaposix is a general POSIX library for Lua providing access
  to various low level libc functions.
endef

define Build/Compile
	$(NATIVE_PKG_RUN) --script '/usr/bin/lua build-aux/luke package=luaposix version=$(PKG_VERSION) \
		PREFIX=/usr LUA=/usr/bin/lua LUA_INCDIR=/usr/include CC=gcc LD=gcc \
		CFLAGS="$$$${CPPFLAGS:-} $$$${CFLAGS:-} -fPIC" LIBFLAG=-shared LIB_EXTENSION=so OBJ_EXTENSION=o'
endef

define Package/luaposix/install
	$(INSTALL_DIR) $(1)/usr/lib/lua/posix/sys
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/linux/posix/*.so $(1)/usr/lib/lua/posix/
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/linux/posix/sys/*.so $(1)/usr/lib/lua/posix/sys/
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/lib/posix/*.lua $(1)/usr/lib/lua/posix/
	rm -f $(1)/usr/lib/lua/posix/{deprecated,compat}.lua
endef

$(eval $(call BuildPackage,luaposix))
