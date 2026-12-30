include $(TOPDIR)/rules.mk

PKG_NAME:=luv
PKG_REAL_VERSION:=1.51.0-1
PKG_VERSION:=$(subst -,.,$(PKG_REAL_VERSION))
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_REAL_VERSION).tar.gz
PKG_SOURCE_URL:=https://github.com/luvit/luv/releases/download/$(PKG_REAL_VERSION)
PKG_HASH:=dc706d9141c185bdce08b6fc8a9d4df05c3ac3676809ee4e9e37e1553d821237

PKG_BUILD_DIR:=$(BUILD_DIR)/$(PKG_NAME)-$(PKG_REAL_VERSION)

PKG_MAINTAINER:=Morteza Milani <milani@pichak.co>
PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=LICENSE

PKG_CONFIG_DEPENDS+=CONFIG_LUV_USE_LUAJIT_ENGINE
NATIVE_DEV_DEPENDS:=libuv-dev !LUV_USE_LUAJIT_ENGINE:liblua-dev \
	LUV_USE_LUAJIT_CLASSIC:luajit-dev LUV_USE_LUAJIT_OPENRESTY:luajit2-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

define Package/luv
  SUBMENU:=Lua
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=Luv
  URL:=https://github.com/luvit/luv
  DEPENDS:=+libuv +!LUV_USE_LUAJIT_ENGINE:lua \
    +(LUV_USE_LUAJIT_CLASSIC&&HAS_LUAJIT_CLASSIC_ARCH):luajit-any \
    +(LUV_USE_LUAJIT_OPENRESTY&&HAS_LUAJIT_ARCH):luajit2
endef

define Package/luv/description
  Bare libuv bindings for lua
endef

define Package/luv/config
	source "$(SOURCE)/Config.in"
endef

CMAKE_OPTIONS += \
	-DLUA_BUILD_TYPE=System \
	-DWITH_SHARED_LIBUV=ON \
	-DBUILD_MODULE=OFF \
	-DBUILD_SHARED_LIBS=ON \
	-DWITH_LUA_ENGINE=$(if $(CONFIG_LUV_USE_LUAJIT_ENGINE),LuaJIT,Lua)

define Package/luv/install
	$(INSTALL_DIR) $(1)/usr/lib/lua
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libluv.so.* $(1)/usr/lib
	$(LN) ../libluv.so.1 $(1)/usr/lib/lua/luv.so
endef

$(eval $(call BuildPackage,luv))

define Package/luv-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=luv development files
  DEPENDS:=+luv +libuv-dev +!LUV_USE_LUAJIT_ENGINE:liblua-dev \
    +(LUV_USE_LUAJIT_CLASSIC&&HAS_LUAJIT_CLASSIC_ARCH):luajit-dev \
    +(LUV_USE_LUAJIT_OPENRESTY&&HAS_LUAJIT_ARCH):luajit2-dev
endef

define Package/luv-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/include/luv $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libluv.so $(1)/usr/lib
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libluv.pc $(1)/usr/lib/pkgconfig
endef

$(eval $(call BuildPackage,luv-dev))
