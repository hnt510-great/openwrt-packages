include $(TOPDIR)/rules.mk

PKG_NAME:=luajit2
PKG_SOURCE_DATE:=2026-11-17
PKG_VERSION:=2.1.$(subst -,.,$(PKG_SOURCE_DATE))
PKG_RELEASE:=2

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://github.com/openresty/luajit2
PKG_MIRROR_HASH:=7bf0fed38cebfd7f6c7619d700a1e8c4a00ef30382c4117408c208199bd20c2b
PKG_SOURCE_VERSION:=2769af8852a4b32687dfdfc55040c4cb4e6a8417

PKG_MAINTAINER:=Javier Marcet <javier@marcet.info>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=COPYRIGHT

PKG_BUILD_FLAGS:=no-mips16

include $(INCLUDE_DIR)/package.mk

# HAS_LUAJIT_ARCH config is defined in luajit and is used to define
# arch deoendency for luajit. Since luajit2 is an improved version of
# luajit, they share the same arch dependency. Refer there to update
# dependency for them.
define Package/luajit2
 SECTION:=lang
 CATEGORY:=Languages
 SUBMENU:=Lua
 TITLE:=LuaJIT from OpenResty
 URL:=https://www.luajit.org
 DEPENDS:=@HAS_LUAJIT_ARCH
 PROVIDES:=luajit
endef

define Package/luajit2/description
 OpenResty's maintained branch of LuaJIT, a Just-In-Time (JIT) compiler for the Lua programming language
endef

PKG_INSTALL:=1
NATIVE_MAKE_FLAGS+=PREFIX=/usr TARGET_SYS=Linux BUILDMODE=dynamic
NATIVE_MAKE_INSTALL_FLAGS+=$(NATIVE_MAKE_FLAGS)

define Package/luajit2-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=LuaJIT headers and linker files
  DEPENDS:=+luajit2
  CONFLICTS:=luajit-dev
endef

define Package/luajit2-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/include/luajit-2.1 $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/*.so $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/luajit.pc $(1)/usr/lib/pkgconfig/
endef

define Package/luajit2/install
	$(INSTALL_DIR) $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/*.so.* $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/bin
	$(CP) $(PKG_INSTALL_DIR)/usr/bin/luajit-* $(1)/usr/bin/$(PKG_NAME)
endef

$(eval $(call BuildPackage,luajit2))
$(eval $(call BuildPackage,luajit2-dev))
