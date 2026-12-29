include $(TOPDIR)/rules.mk

PKG_NAME:=quickjs
PKG_VERSION:=2026.06.04
# The source versioning structure is somewhat bizarre as the file name
# might differ from the directory name and the version.
PKG_SRC_VERSION:=2026-06-04
PKG_SRC_VERSION_REV:=
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_SRC_VERSION)$(if $(PKG_SRC_VERSION_REV),-$(PKG_SRC_VERSION_REV)).tar.xz
PKG_SOURCE_URL:=https://bellard.org/quickjs/
PKG_HASH:=b376e839b322978313d929fd20663b11ba58b75df5a46c126dd19ea2fa70ad2a

PKG_MAINTAINER:=George Sapkin <george@sapk.in>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE
PKG_CPE_ID:=cpe:/a:quickjs_project:quickjs

PKG_BUILD_DIR:=$(BUILD_DIR)/$(PKG_NAME)-$(PKG_SRC_VERSION)
PKG_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/package.mk

NATIVE_MAKE_FLAGS+=EXTRA_LIBS=-latomic

define Package/quickjs
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=QuickJS JavaScript engine
  URL:=https://bellard.org/quickjs
  DEPENDS:=+libatomic
endef

define Package/quickjs/description
  QuickJS is a small and embeddable JavaScript engine. It supports the
  ES2023 specification including modules, asynchronous generators, proxies
  and BigInt.
endef

define Build/Compile
	$(call Build/Compile/Default,qjs)
endef

define Package/quickjs/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/qjs $(1)/usr/bin
endef

$(eval $(call BuildPackage,quickjs))
