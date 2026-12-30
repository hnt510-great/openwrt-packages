include $(TOPDIR)/rules.mk

PKG_NAME:=luajit
PKG_VERSION:=2.1.0
PKG_REAL_VERSION:=$(PKG_VERSION)-beta3
PKG_RELEASE:=10

PKG_SOURCE:=LuaJIT-$(PKG_REAL_VERSION).tar.gz
PKG_SOURCE_URL:=https://luajit.org/download
PKG_HASH:=1ad2e34b111c802f9d0cdf019e986909123237a28c746b21295b63c9e785d9c3
PKG_BUILD_DIR:=$(BUILD_DIR)/LuaJIT-$(PKG_REAL_VERSION)

PKG_MAINTAINER:=Morteza Milani <milani@pichak.co>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=COPYRIGHT
PKG_CPE_ID:=cpe:/a:luajit:luajit

PKG_BUILD_FLAGS:=no-mips16

include $(INCLUDE_DIR)/package.mk

define Package/luajit
  SUBMENU:=Lua
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=LuaJIT
  URL:=https://www.luajit.org
  DEPENDS:=@HAS_LUAJIT_CLASSIC_ARCH
  DEFAULT_VARIANT:=1
  CONFLICTS:=luajit2
endef

define Package/luajit/description
 LuaJIT is a Just-In-Time (JIT) compiler for the Lua programming language. *** Requires GCC Multilib on host system to build! ***
endef

define Package/luajit/config
config HAS_LUAJIT_ARCH
	bool
	default y if i386||x86_64||arm||aarch64||powerpc||mips||mipsel||mips64||riscv64

config HAS_LUAJIT_CLASSIC_ARCH
	def_bool HAS_LUAJIT_ARCH && !riscv64
endef

PKG_INSTALL:=1
NATIVE_MAKE_FLAGS+=PREFIX=/usr TARGET_SYS=Linux BUILDMODE=dynamic
NATIVE_MAKE_INSTALL_FLAGS+=$(NATIVE_MAKE_FLAGS)

define Package/luajit-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=LuaJIT headers and linker files
  # OpenResty also provides luajit. Match the linker symlink to this build.
  DEPENDS:=+luajit-any
  CONFLICTS:=luajit2-dev luajit2
endef

define Package/luajit-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/include/luajit-2.1 $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/*.so $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/luajit.pc $(1)/usr/lib/pkgconfig/
endef

define Package/luajit/install
	$(INSTALL_DIR) $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/*.so.* $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/bin
	$(CP) $(PKG_INSTALL_DIR)/usr/bin/luajit-$(PKG_REAL_VERSION) $(1)/usr/bin/$(PKG_NAME)
endef

$(eval $(call BuildPackage,luajit))
$(eval $(call BuildPackage,luajit-dev))
