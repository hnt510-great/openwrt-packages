include $(TOPDIR)/rules.mk

PKG_NAME:=lyaml
PKG_VERSION:=6.2.7
PKG_RELEASE:=2

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/gvvaughan/lyaml/tar.gz/v$(PKG_VERSION)?
PKG_HASH:=9bb489cefae48b150d66f6bab4141d8d5831fcb7465bfc52a9845fa01efc63b0

PKG_MAINTAINER:=Mathew McBride <matt@traverse.com.au>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

NATIVE_DEV_DEPENDS:=liblua-dev libyaml-dev
NATIVE_TOOL_DEPENDS:=lua

include $(INCLUDE_DIR)/package.mk

define Package/lyaml
  SUBMENU:=Lua
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=Lua lib-yaml bindings
  URL:=https://github.com/gvvaughan/lyaml
  DEPENDS:= +lua +libyaml
endef

define Package/lyaml/description
  Lua bindings for libyaml
endef

define Build/Compile
	$(NATIVE_PKG_RUN) --script 'CC=gcc LD=gcc /usr/bin/lua build-aux/luke \
		package=lyaml version=$(PKG_VERSION) LUA=/usr/bin/lua LUA_INCDIR=/usr/include \
		YAML_DIR=/usr YAML_INCDIR=/usr/include YAML_LIBDIR=/usr/lib \
		CFLAGS="$$$${CPPFLAGS-} $$$${CFLAGS-}" LIBFLAG=-shared LIB_EXTENSION=so OBJ_EXTENSION=o'
endef

define Package/lyaml/install
	$(INSTALL_DIR) $(1)/usr/lib/lua/lyaml
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/linux/yaml.so $(1)/usr/lib/lua/
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/lib/lyaml/*.lua $(1)/usr/lib/lua/lyaml/
endef

$(eval $(call BuildPackage,lyaml))
