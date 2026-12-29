#
# Copyright (C) 2008-2014 Christian Pointner,
#                         <equinox@anytun.org>
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#
# This Makefile builds uAnytun Package for OpenWRT
#
# $Id: $

include $(TOPDIR)/rules.mk

PKG_NAME:=uanytun
PKG_VERSION:=0.3.7
PKG_RELEASE:=4

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://anytun.org/download/
PKG_HASH:=076318c771c908386c4408dda0769171542da701785302903641ce23fd33a295
PKG_MAINTAINER:=Christian Pointner <equinox@spreadspace.org>
PKG_LICENSE:=GPL-3.0-or-later
PKG_LICENSE_FILES:=LICENSE
NATIVE_DEV_DEPENDS/gcrypt:=libgcrypt-dev libgpg-error-dev
NATIVE_DEV_DEPENDS/nettle:=libnettle-dev
NATIVE_DEV_DEPENDS/sslcrypt:=libopenssl-dev

include $(INCLUDE_DIR)/package.mk

define Package/uanytun/template
  SECTION:=net
  CATEGORY:=Network
  SUBMENU:=VPN
  DEPENDS:=+kmod-tun
  TITLE:=micro anycast tunneling daemon
  URL:=https://anytun.org/
endef

define Package/uanytun
  $(call Package/uanytun/template)
  TITLE+= (gcrypt)
  VARIANT:=gcrypt
  DEPENDS+=+libgcrypt
endef

define Package/uanytun/conffiles
/etc/config/uanytun
endef

define Package/uanytun/description
uAnytun is a tiny implementation of SATP the secure anycast tunneling protocol.
  SATP defines a protocol used for communication between any combination of
  unicast and anycast tunnel endpoints.  It has less protocol overhead than
  IPSec in Tunnel mode and allows tunneling of every ETHER TYPE protocol (e.g.
  ethernet, ip, arp ...). SATP directly includes cryptography and message
  authentication based on the methods used by SRTP.  It is intended to deliver
  a generic, scalable and secure solution for tunneling and relaying of packets
  of any protocol.
  Unlike Anytun which is a full featured implementation uAnytun has no support
  for multiple connections or synchronisation. It is a small single threaded
  implementation intended to act as a client on small platforms.
endef

define Package/uanytun-nettle
  $(call Package/uanytun/template)
  TITLE+= (nettle)
  VARIANT:=nettle
  CONFLICTS:=uanytun
  DEPENDS+=+libnettle
endef

Package/uanytun-nettle/conffiles=$(Package/uanytun/conffiles)
Package/uanytun-nettle/description=$(Package/uanytun/description)

define Package/uanytun-sslcrypt
  $(call Package/uanytun/template)
  TITLE+= (openssl)
  VARIANT:=sslcrypt
  CONFLICTS:=uanytun uanytun-nettle
  DEPENDS+=+libopenssl
endef

Package/uanytun-sslcrypt/conffiles=$(Package/uanytun/conffiles)
Package/uanytun-sslcrypt/description=$(Package/uanytun/description)

define Package/uanytun-nocrypt
  $(call Package/uanytun/template)
  TITLE+= (no crypt)
  VARIANT:=nocrypt
  CONFLICTS:=uanytun uanytun-nettle uanytun-sslcrypt
endef

Package/uanytun-nocrypt/conffiles=$(Package/uanytun/conffiles)
Package/uanytun-nocrypt/description=$(Package/uanytun/description)

UANYTUN_CRYPTO_gcrypt:=--use-gcrypt
UANYTUN_CRYPTO_nettle:=--use-nettle
UANYTUN_CRYPTO_sslcrypt:=--use-ssl-crypto
UANYTUN_CRYPTO_nocrypt:=--no-crypto

NATIVE_CONFIGURE_ARGS:=--prefix=/usr --sysconfdir=/etc --no-manpage \
	--no-examples $(UANYTUN_CRYPTO_$(BUILD_VARIANT))
NATIVE_MAKE_FLAGS += -C src

define Build/Configure
	$(NATIVE_PKG_RUN) --script 'cd src && \
		CFLAGS="$$$$CFLAGS " LDFLAGS="$$$$LDFLAGS -ldl " ./configure $(NATIVE_CONFIGURE_ARGS)'
endef

define Package/uanytun/install-generic
	$(INSTALL_DIR) $(1)/etc/config
	$(INSTALL_DATA) ./files/$(2) $(1)/etc/config/$(PKG_NAME)
	$(INSTALL_DIR) $(1)/usr/sbin
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/src/uanytun $(1)/usr/sbin/$(PKG_NAME)
	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./files/uanytun.init $(1)/etc/init.d/$(PKG_NAME)
endef

define Package/uanytun/install
  $(call Package/uanytun/install-generic,$(1),uanytun.config)
endef

define Package/uanytun-nettle/install
  $(call Package/uanytun/install-generic,$(1),uanytun.config)
endef

define Package/uanytun-sslcrypt/install
  $(call Package/uanytun/install-generic,$(1),uanytun.config)
endef

define Package/uanytun-nocrypt/install
  $(call Package/uanytun/install-generic,$(1),uanytun-nocrypt.config)
endef

$(eval $(call BuildPackage,uanytun))
$(eval $(call BuildPackage,uanytun-nettle))
$(eval $(call BuildPackage,uanytun-sslcrypt))
$(eval $(call BuildPackage,uanytun-nocrypt))
