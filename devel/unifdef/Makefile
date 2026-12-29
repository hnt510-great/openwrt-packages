include $(TOPDIR)/rules.mk

PKG_NAME:=unifdef
PKG_VERSION:=2.12
PKG_RELEASE:=2

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://dotat.at/prog/$(PKG_NAME)
PKG_HASH:=fba564a24db7b97ebe9329713ac970627b902e5e9e8b14e19e024eb6e278d10b

PKG_MAINTAINER:=Daniel Golle <daniel@makrotopia.org>
PKG_LICENSE:=BSD-2-Clause BSD-3-Clause
PKG_LICENSE_FILES:=COPYING

PKG_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/package.mk

NATIVE_EXTRA_CFLAGS += -std=gnu17

define Package/unifdef
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=selectively remove C preprocessor conditionals
  URL:=https://dotat.at/prog/unifdef
endef

define Package/unifdef/description
 The unifdef utility selectively processes conditional C preprocessor #if and
 #ifdef directives. It removes from a file both the directives and the
 additional text that they delimit, while otherwise leaving the file alone.
endef

define Package/unifdef/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/unifdef $(1)/usr/bin/
endef

$(eval $(call BuildPackage,unifdef))
