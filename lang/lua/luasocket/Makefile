#
# Copyright (C) 2009-2013 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=luasocket
PKG_VERSION:=3.1.0
PKG_RELEASE:=3

PKG_SOURCE_PROTO:=git
PKG_SOURCE_VERSION:=v$(PKG_VERSION)
PKG_SOURCE_URL:=https://github.com/lunarmodules/luasocket
PKG_MIRROR_HASH:=1ee81f1f5a63d0d14c8c8571e8940604cbf1443c3b18ee7d3d1bac6791f853fc

PKG_MAINTAINER:=W. Michael Petullo <mike@flyn.org>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

NATIVE_DEV_DEPENDS/lua-51:=liblua-dev
NATIVE_DEV_DEPENDS/lua-53:=liblua5.3-dev
NATIVE_DEV_DEPENDS/lua-54:=liblua5.4-dev

include $(INCLUDE_DIR)/package.mk

define Package/luasocket/default
  SUBMENU:=Lua
  SECTION:=lang
  CATEGORY:=Languages
  URL:=https://lunarmodules.github.io/luasocket/
endef

define Package/luasocket
  $(Package/luasocket/default)
  TITLE:=LuaSocket
  DEPENDS:=+lua
  VARIANT:=lua-51
  DEFAULT_VARIANT:=1
endef

define Package/luasocket5.3
  $(Package/luasocket/default)
  TITLE:=LuaSocket 5.3
  DEPENDS:=+liblua5.3
  VARIANT:=lua-53
endef

define Package/luasocket5.4
  $(Package/luasocket/default)
  TITLE:=LuaSocket 5.4
  DEPENDS:=+liblua5.4
  VARIANT:=lua-54
endef

ifeq ($(BUILD_VARIANT),lua-51)
  LUA_VERSION=5.1
endif

ifeq ($(BUILD_VARIANT),lua-53)
  LUA_VERSION=5.3
endif

ifeq ($(BUILD_VARIANT),lua-54)
  LUA_VERSION=5.4
endif

define Package/luasocket/default/description
  LuaSocket is the most comprehensive networking support
  library for the Lua language. It provides easy access to
  TCP, UDP, DNS, SMTP, FTP, HTTP, MIME and much more.
endef
Package/luasocket/description     = $(Package/luasocket/default/description)
Package/luasocket5.3/description = $(Package/luasocket/default/description)
Package/luasocket5.4/description = $(Package/luasocket/default/description)

define Build/Configure
endef

define Build/Compile
	$(NATIVE_PKG_RUN) --script 'make LUAV=$(LUA_VERSION) LUAINC_linux_base=/usr/include \
		CC="gcc $$$${CPPFLAGS:-} $$$${CFLAGS:-} -fPIC" LD="gcc $$$${LDFLAGS:-} -shared" all'
endef

define Package/luasocket/install
	$(INSTALL_DIR) $(1)/usr/lib/lua
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/src/{ltn12,mime,socket}.lua $(1)/usr/lib/lua
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/src/mime-1.0.3.so $(1)/usr/lib/lua
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/src/socket-3.0.0.so $(1)/usr/lib/lua
	$(INSTALL_DIR) $(1)/usr/lib/lua/mime
	ln -sf ../mime-1.0.3.so $(1)/usr/lib/lua/mime/core.so
	$(INSTALL_DIR) $(1)/usr/lib/lua/socket
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/src/{ftp,http,smtp,tp,url,headers}.lua $(1)/usr/lib/lua/socket
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/src/unix.so $(1)/usr/lib/lua/socket
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/src/serial.so $(1)/usr/lib/lua/socket
	ln -sf ../socket-3.0.0.so $(1)/usr/lib/lua/socket/core.so
endef

ifneq ($(BUILD_VARIANT),lua-51)
define Build/Install
	$(call Build/Install/Default,-C src LUAV=$(LUA_VERSION) $(if $(filter lua-54,$(BUILD_VARIANT)),prefix=/usr) install)
endef
endif

define Package/luasocket5.3/install
	$(CP) $(PKG_INSTALL_DIR)/usr $(1)/
endef

Package/luasocket5.4/install = $(Package/luasocket5.3/install)

$(eval $(call BuildPackage,luasocket))
$(eval $(call BuildPackage,luasocket5.3))
$(eval $(call BuildPackage,luasocket5.4))
