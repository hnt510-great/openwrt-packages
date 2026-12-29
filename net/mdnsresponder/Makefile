#
# Copyright (C) 2009-2014 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=mDNSResponder
PKG_VERSION:=2881.0.25
PKG_RELEASE:=1

PKG_SOURCE_PROTO:=git
PKG_SOURCE_VERSION:=$(PKG_NAME)-$(PKG_VERSION)
PKG_SOURCE_URL:=https://github.com/apple-oss-distributions/mDNSResponder
PKG_MIRROR_HASH:=876c5f449c6cca11febaab26abb53b1ffa2846f2af3e36b4e15efb116c9b83fa

PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>
PKG_LICENSE:=Apache-2.0
PKG_CPE_ID:=cpe:/a:apple:mdnsresponder

PKG_BUILD_PARALLEL:=0
PKG_INSTALL:=1

include $(INCLUDE_DIR)/package.mk

# sys/capability.h is not part of *libc*
NATIVE_DEV_DEPENDS:=libcap-dev

define Package/mDNSResponder/Default
  SECTION:=net
  CATEGORY:=Network
  SUBMENU:=IP Addresses and Names
  TITLE:=mDNS
  URL:=https://developer.apple.com/bonjour/
endef

define Package/mDNSResponder/Default/description
  Bonjour, also known as zero-configuration networking, enables
  automatic discovery of computers, devices, and services on
  IP networks.
endef

define Package/mdns-utils
$(call Package/mDNSResponder/Default)
  TITLE+= client utilities
  DEPENDS+= +mdnsd
endef

define Package/mdns-utils/description
$(call Package/mDNSResponder/Default/description)
 .
 This package contains mDNS client utilities:
 - dns-sd
 - mDNSClient
 - mDNSNetMonitor
 - mDNSProxyResponder
 - mDNSResponder
endef

define Package/mdnsd
$(call Package/mDNSResponder/Default)
  TITLE+= server daemon
endef

define Package/mdnsd/description
$(call Package/mDNSResponder/Default/description)
 .
 This package contains the mDNS server daemon.
endef

define Package/mdnsresponder
$(call Package/mDNSResponder/Default)
  TITLE+= suite (meta)
  DEPENDS+= +mdns-utils +mdnsd
endef

define Package/mdnsresponder/description
$(call Package/mDNSResponder/Default/description)
 .
 This meta package contains only dependencies on other packages.
endef

NATIVE_MAKE_FLAGS:= \
	-C mDNSPosix -j1 LD=gcc LINKOPTS=-lc LDCONFIG= \
	ETCBASE=/work/destdir/etc INSTBASE=/work/destdir/usr \
	NSSINSTPATH=/work/destdir/usr/lib MANPATH=/work/destdir/usr/man \
	STARTUPSCRIPTDIR=/work/destdir/etc/init.d RUNLEVELSCRIPTSDIR=/work/destdir/etc/rc.d \
	tls=no os=linux
NATIVE_EXTRA_CFLAGS+=-DMDNS_VERSIONSTR_NODTS=1

define Build/Compile
	$(NATIVE_PKG_RUN) --script 'exec make $(NATIVE_MAKE_FLAGS) CFLAGS_DEBUG="$$$$CFLAGS"'
endef

define Build/Install
	$(NATIVE_PKG_RUN) --script 'mkdir -p /work/destdir/{usr/{bin,sbin,lib,include,man/man{5,8}},etc/{init.d,rc.d/rc{0..6}.d}}; \
		exec make $(NATIVE_MAKE_FLAGS) CFLAGS_DEBUG="$$$$CFLAGS" install'
endef

define Package/mdnsd-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Bonjour DNS-SD development files
  DEPENDS:=+mdnsd
endef

define Package/mdnsd-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/include/dns_sd.h $(1)/usr/include/
	$(LN) libdns_sd.so.1 $(1)/usr/lib/libdns_sd.so
endef

define Package/mdns-utils/install
	$(INSTALL_DIR) $(1)/usr/bin/
	$(CP) $(PKG_INSTALL_DIR)/usr/bin/dns-sd $(1)/usr/bin/
	$(CP) $(PKG_BUILD_DIR)/mDNSPosix/build/prod/mDNSClientPosix $(1)/usr/bin/mDNSClient
	$(CP) $(PKG_BUILD_DIR)/mDNSPosix/build/prod/mDNSNetMonitor $(1)/usr/bin/mDNSNetMonitor
	$(CP) $(PKG_BUILD_DIR)/mDNSPosix/build/prod/mDNSProxyResponderPosix $(1)/usr/bin/mDNSProxyResponder
	$(CP) $(PKG_BUILD_DIR)/mDNSPosix/build/prod/mDNSResponderPosix $(1)/usr/bin/mDNSResponder
	$(INSTALL_DIR) $(1)/etc
	$(INSTALL_DATA) ./files/mDNSResponder.conf $(1)/etc/
	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./files/mDNSResponder.init $(1)/etc/init.d/mDNSResponder
endef

define Package/mdns-utils/conffiles
/etc/mDNSResponder.conf
endef

define Package/mdnsd/install
	$(INSTALL_DIR) $(1)/usr/sbin/
	$(CP) $(PKG_INSTALL_DIR)/usr/sbin/mdnsd $(1)/usr/sbin/
	$(INSTALL_DIR) $(1)/etc/hotplug.d/iface
	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./files/mdnsd.init $(1)/etc/init.d/mdnsd
	$(INSTALL_DIR) $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libdns_sd.so.1 $(1)/usr/lib/
endef

define Package/mdnsresponder/install
	:
endef

$(eval $(call BuildPackage,mdns-utils))
$(eval $(call BuildPackage,mdnsd))
$(eval $(call BuildPackage,mdnsd-dev))
$(eval $(call BuildPackage,mdnsresponder))
