include $(TOPDIR)/rules.mk

PKG_NAME:=libsml
PKG_VERSION:=1.1.5
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/volkszaehler/libsml/tar.gz/v${PKG_VERSION}?
PKG_HASH:=58dbc19edab0122e28676acc62e456f964c71894b10ed55058bcab3f4e3a8cc7

PKG_MAINTAINER:=Andy Voigt <a.voigt@mailbox.org>
PKG_LICENSE:=GPL-3.0-or-later
PKG_LICENSE_FILES:=LICENSE

NATIVE_DEV_DEPENDS += util-linux-dev

include $(INCLUDE_DIR)/package.mk

define Package/libsml
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=Smart Message Language (SML) library
  URL:=https://volkszaehler.org
  DEPENDS:=+libuuid
  ABI_VERSION:=1
endef

define Package/libsml/description
 libSML implements the Smart Message Language (SML) protocol specified by
 VDE's Forum Netztechnik/Netzbetrieb (FNN). It can be used to communicate
 with SML-based smart meters and related components (EDL/MUC).
endef

define Build/Compile
	$(call Build/Compile/Default,-C sml)
endef

define Build/Install
	$(call Build/Install/Default,-C sml prefix=/usr install)
endef

define Package/libsml/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libsml.so.$(ABI_VERSION) $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libsml))

define Package/libsml-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libsml
  DEPENDS:=+libsml +util-linux-dev
endef

define Package/libsml-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/sml $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libsml.so $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libsml.a $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libsml-dev))
