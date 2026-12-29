include $(TOPDIR)/rules.mk

PKG_NAME:=gatling
PKG_VERSION:=0.16
PKG_RELEASE:=4

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=https://www.fefe.de/gatling/
PKG_HASH:=5f96438ee201d7f1f6c2e0849ff273b196bdc7493f29a719ce8ed08c8be6365b


PKG_MAINTAINER:=Martin Hübner <martin.hubner@web.de>
PKG_LICENSE:=GPL-2.0-only
PKG_LICENSE_FILES:=LICENSE

NATIVE_DEV_DEPENDS:=libowfat-dev zlib-dev libcap-dev libopenssl-dev

include $(INCLUDE_DIR)/package.mk

# Build with the GNU C dialect used by libowfat's buffer API.
NATIVE_EXTRA_CFLAGS += -std=gnu17

define Build/Compile
	$(NATIVE_PKG_RUN) --script 'exec make -j$(NATIVE_PKG_JOBS) EXTRA_CFLAGS="$$$$CFLAGS" EXTRA_LDFLAGS="$$$$LDFLAGS"'
endef

define Package/gatling
  SECTION:=net
  CATEGORY:=Network
  SUBMENU:=Web Servers/Proxies
  TITLE:=gatling - a high performance web server
  URL:=https://www.fefe.de/gatling/
  DEPENDS:=+zlib +libcap +libopenssl
endef

define Package/gatling/description
  gatling - a high performance web server
  with a a rather small binary size but a decent set of extra features
  like ftp, basic htaccess and basic DoS-Protection.
  Gatling is particularly good in situations with very high load.
endef

define Package/gatling/conffiles
/etc/config/gatling
endef

define Package/gatling/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/gatling $(1)/usr/bin/

	$(INSTALL_DIR) $(1)/etc/config
	$(INSTALL_CONF) ./files/gatling.conf $(1)/etc/config/gatling

	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./files/gatling.init $(1)/etc/init.d/gatling
endef

$(eval $(call BuildPackage,gatling))
