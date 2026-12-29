# SPDX-License-Identifier: MIT

include $(TOPDIR)/rules.mk

PKG_NAME:=crowdsec-config
PKG_RELEASE:=1
PKG_LICENSE:=MIT

include $(INCLUDE_DIR)/package.mk

define Package/crowdsec-config
  SECTION:=net
  CATEGORY:=Network
  TITLE:=Shared UCI configuration for CrowdSec and its firewall bouncer
  PKGARCH:=all
endef

define Build/Configure
endef

define Build/Compile
endef

define Package/crowdsec-config/conffiles
/etc/config/crowdsec
endef

define Package/crowdsec-config/install
	$(INSTALL_DIR) $(1)/etc/config
	$(INSTALL_CONF) ./files/crowdsec.config $(1)/etc/config/crowdsec
endef

$(eval $(call BuildPackage,crowdsec-config))
