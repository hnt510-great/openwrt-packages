# SPDX-License-Identifier: GPL-3.0-or-later

include $(TOPDIR)/rules.mk

PKG_NAME:=uacme-dnsapi-adapter
PKG_VERSION:=1.8.1
PKG_RELEASE:=4
PKG_LICENSE:=GPL-3.0-or-later

include $(INCLUDE_DIR)/package.mk

define Package/uacme-dnsapi-adapter
  SECTION:=net
  CATEGORY:=Network
  TITLE:=Use acme.sh DNS API scripts with uacme
  URL:=https://github.com/ndilieto/uacme
  DEPENDS:=+uacme +acme-acmesh-dnsapi +curl +openssl-util
  PKGARCH:=all
endef

define Build/Configure
endef

define Build/Compile
endef

define Package/uacme-dnsapi-adapter/install
	$(INSTALL_DIR) \
	 $(1)/usr/lib/acme/client

	$(INSTALL_BIN) ./files/dnschalhook.sh $(1)/usr/lib/acme/client/dnschalhook.sh
	$(INSTALL_BIN) ./files/dnsapi_helper.sh $(1)/usr/lib/acme/client/dnsapi_helper.sh
endef

$(eval $(call BuildPackage,uacme-dnsapi-adapter))
