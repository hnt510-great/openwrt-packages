#
# Copyright (C) 2006-2017 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=net-snmp
PKG_VERSION:=5.9.5.2
PKG_RELEASE:=8

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=@SF/net-snmp
PKG_HASH:=16707719f833184a4b72835dac359ae188123b06b5e42817c00790d7dc1384bf
PKG_MAINTAINER:=Stijn Tintel <stijn@linux-ipv6.be>
PKG_LICENSE:=MIT BSD-3-Clause-Clear
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:net-snmp:net-snmp

PKG_FIXUP:=autoreconf
PKG_CONFIG_DEPENDS:=CONFIG_IPV6
NATIVE_DEV_DEPENDS:=libnl-dev libpci-dev libpcre2-dev
NATIVE_DEV_DEPENDS/ssl:=libopenssl-dev

include $(INCLUDE_DIR)/package.mk

define Package/net-snmp/Default
  SECTION:=net
  CATEGORY:=Network
  URL:=https://www.net-snmp.org/
endef

define Package/net-snmp/Default/description
 Simple Network Management Protocol (SNMP) is a widely used protocol for
 monitoring the health and welfare of network equipment (eg. routers),
 computer equipment and even devices like UPSs. Net-SNMP is a suite of
 applications used to implement SNMP v1, SNMP v2c and SNMP v3 using both
 IPv4 and IPv6.
endef


define Package/libnetsnmp/default
  SECTION:=libs
  CATEGORY:=Libraries
  SUBMENU:=Networking
  DEPENDS:=+libnl-core +libnl-route +libpci +libpcre2
  TITLE:=net-snmp - client library
endef


define Package/libnetsnmp-nossl
  $(call Package/libnetsnmp/default)
  TITLE+= (without SSL Support)
  VARIANT:=nossl
  PROVIDES:=libnetsnmp
  DEFAULT_VARIANT:=1
  CONFLICTS:=libnetsnmp-ssl
endef

define Package/libnetsnmp-nossl/description
  This package contains shared libraries, needed by other programs (nossl).
endef

define Package/snmp-utils-nossl
  $(call Package/net-snmp/Default)
  TITLE:=net-snmp - utilities (without SSL support)
  DEPENDS:=+libnetsnmp-nossl
  PROVIDES:=snmp-utils
  VARIANT:=nossl
endef

define Package/snmp-utils-nossl/description
  $(call Package/net-snmp/Default/description)
  This package contains SNMP client utilities (without SSL Support):
    - snmpget
    - snmpset
    - snmpstatus
    - snmptest
    - snmptrap
    - snmpwalk
endef

define Package/snmpd-nossl
  $(call Package/net-snmp/Default)
  TITLE:=net-snmp - daemon (without SSL Support)
  DEPENDS:=+libnetsnmp-nossl
  PROVIDES:=snmpd
  VARIANT:=nossl
endef

define Package/snmpd-nossl/description
  $(call Package/net-snmp/Default/description)
  This package contains the snmpd daemon (without SSL Support)
endef

define Package/snmptrapd-nossl
  $(call Package/net-snmp/Default)
  TITLE:=net-snmp - notification daemon (without SSL Support)
  DEPENDS:=+libnetsnmp-nossl
  PROVIDES:=snmptrapd
  VARIANT:=nossl
endef

define Package/snmptrapd-nossl/description
  $(call Package/net-snmp/Default/description)
  This package contains the notification receiver daemon (without SSL Support)
endef


define Package/libnetsnmp-ssl
  $(call Package/libnetsnmp/default)
  TITLE+= (with SSL Support)
  VARIANT:=ssl
  DEPENDS+= +libopenssl
endef

define Package/libnetsnmp-ssl/description
  This package contains shared libraries (with SSL Support)
endef

define Package/snmp-utils-ssl
  $(call Package/net-snmp/Default)
  TITLE:=net-snmp - utilities (with SSL support)
  DEPENDS:=+libnetsnmp-ssl
  PROVIDES:=snmp-utils
  VARIANT:=ssl
endef

define Package/snmp-utils-ssl/description
  $(call Package/net-snmp/Default/description)
  This package contains SNMP client utilities (with SSL Support):
    - snmpget
    - snmpset
    - snmpstatus
    - snmptest
    - snmptrap
    - snmpwalk
endef

define Package/snmpd-ssl
  $(call Package/net-snmp/Default)
  TITLE:=net-snmp - daemon (with SSL Support)
  DEPENDS:=+libnetsnmp-ssl
  PROVIDES:=snmpd
  VARIANT:=ssl
endef

define Package/snmpd-ssl/description
  $(call Package/net-snmp/Default/description)
  This package contains the snmpd daemon (with SSL Support)
endef

define Package/snmptrapd-ssl
  $(call Package/net-snmp/Default)
  TITLE:=net-snmp - notification daemon (with SSL Support)
  DEPENDS:=+libnetsnmp-ssl
  PROVIDES:=snmptrapd
  VARIANT:=ssl
endef

define Package/snmptrapd-ssl/description
  $(call Package/net-snmp/Default/description)
  This package contains the notification receiver daemon (with SSL Support)
endef


define Package/snmp-mibs
  $(call Package/net-snmp/Default)
  TITLE:=Open source SNMP implementation (MIB-files)
endef

define Package/snmp-mibs/description
  $(call Package/net-snmp/Default/description)
  This package contains SNMP MIB-Files.
endef


SNMP_MIB_MODULES_INCLUDED = \
	agent/extend \
	agentx \
	host/hr_device \
	host/hr_disk \
	host/hr_filesys \
	host/hr_network \
	host/hr_partition \
	host/hr_proc \
	host/hr_storage \
	host/hr_system \
	ieee802dot11 \
	if-mib/ifXTable \
	ip-mib/ipAddressTable \
	ip-mib/inetNetToMediaTable \
	ip-forward-mib/inetCidrRouteTable \
	ip-forward-mib/ipCidrRouteTable \
	mibII/at \
	mibII/icmp \
	mibII/ifTable \
	mibII/ip \
	mibII/snmp_mib \
	mibII/sysORTable \
	mibII/system_mib \
	mibII/tcp \
	mibII/udp \
	mibII/vacm_context \
	mibII/vacm_vars \
	snmpv3/snmpEngine \
	snmpv3/snmpMPDStats \
	snmpv3/usmConf \
	snmpv3/usmStats \
	snmpv3/usmUser \
	tunnel \
	ucd-snmp/disk_hw \
	ucd-snmp/dlmod \
	ucd-snmp/extensible \
	ucd-snmp/loadave \
	ucd-snmp/memory \
	ucd-snmp/pass \
	ucd-snmp/pass_persist \
	ucd-snmp/proc \
	ucd-snmp/vmstat \
	util_funcs \
	utilities/execute \

SNMP_MIB_MODULES_EXCLUDED = \
	agent_mibs \
	disman/event \
	disman/schedule \
	hardware \
	host \
	if-mib \
	ip-mib \
	mibII \
	notification \
	notification-log-mib \
	snmpv3mibs \
	target \
	tcp-mib \
	ucd_snmp \
	udp-mib \
	utilities \

SNMP_TRANSPORTS_INCLUDED = Callback UDP Unix

SNMP_TRANSPORTS_EXCLUDED = TCP TCPIPv6

NATIVE_EXTRA_CFLAGS+=-fPIC
NATIVE_EXTRA_LDFLAGS+=-lm -lc

NATIVE_CONFIGURE_ARGS += \
	--enable-mfd-rewrites \
	--enable-shared \
	--with-logfile=/var/log/snmpd.log \
	--with-persistent-directory=/usr/lib/snmp/ \
	--with-default-snmp-version=1 \
	--with-sys-contact=root@localhost \
	--with-sys-location=Unknown \
	--enable-applications \
	--disable-debugging \
	--disable-manuals \
	--disable-scripts \
	--with-out-mib-modules="$(SNMP_MIB_MODULES_EXCLUDED)" \
	--with-mib-modules="$(SNMP_MIB_MODULES_INCLUDED)" \
	--with-out-transports="$(SNMP_TRANSPORTS_EXCLUDED)" \
	--with-transports="$(SNMP_TRANSPORTS_INCLUDED)" \
	--without-libwrap \
	--without-mysql \
	--without-rpm \
	--without-zlib \
	--with-pcre2-8 \
	--with-nl \
	 $(call autoconf_bool,CONFIG_IPV6,ipv6) \
	--disable-perl-cc-checks \
	--disable-embedded-perl \
	--without-perl-modules

ifeq ($(CONFIG_IPV6),y)
SNMP_TRANSPORTS_INCLUDED+= UDPIPv6
endif

ifeq ($(BUILD_VARIANT),ssl)
NATIVE_CONFIGURE_ARGS+= --with-openssl=/usr
NATIVE_CONFIGURE_ARGS+= --enable-blumenthal-aes
else
NATIVE_CONFIGURE_ARGS+= --without-openssl
endif

NATIVE_MAKE_FLAGS:=all

define Build/Install
	$(NATIVE_PKG_RUN) -- make INSTALL_PREFIX=/work/destdir install
endef

define Package/libnetsnmp-nossl-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Net-SNMP development files (without SSL)
  VARIANT:=nossl
  DEPENDS:=+libnetsnmp-nossl +libnl-dev +libpci-dev +libpcre2-dev
  CONFLICTS:=libnetsnmp-ssl-dev
endef

define Package/libnetsnmp-ssl-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Net-SNMP development files (with SSL)
  VARIANT:=ssl
  DEPENDS:=+libnetsnmp-ssl +libnl-dev +libpci-dev +libpcre2-dev +libopenssl-dev
  CONFLICTS:=libnetsnmp-nossl-dev
endef

define Package/libnetsnmp-nossl-dev/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/net-snmp-config $(1)/usr/bin/
	$(CP) $(PKG_INSTALL_DIR)/usr/include/net-snmp $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libnetsnmp{,agent,helpers,mibs}.{a,so} $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/netsnmp*.pc $(1)/usr/lib/pkgconfig/
endef
Package/libnetsnmp-ssl-dev/install = $(Package/libnetsnmp-nossl-dev/install)

define Package/snmpd-nossl/conffiles
/etc/config/snmpd
endef
Package/snmpd-ssl/conffiles = $(Package/snmpd-nossl/conffiles)

define Package/libnetsnmp-nossl/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libnetsnmp{,agent,helpers,mibs}.so.* $(1)/usr/lib/
endef
Package/libnetsnmp-ssl/install = $(Package/libnetsnmp-nossl/install)

define Package/snmp-utils-nossl/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/snmp{get,set,status,test,trap,walk} $(1)/usr/bin/
endef
Package/snmp-utils-ssl/install = $(Package/snmp-utils-nossl/install)

define Package/snmpd-nossl/install
	$(INSTALL_DIR) $(1)/etc/config
	$(INSTALL_DATA) ./files/snmpd.conf $(1)/etc/config/snmpd
	$(INSTALL_DIR) $(1)/etc/snmp
	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./files/snmpd.init $(1)/etc/init.d/snmpd
	$(INSTALL_DIR) $(1)/usr/sbin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/sbin/snmpd $(1)/usr/sbin/snmpd
	$(INSTALL_DIR) $(1)/usr/libexec
	$(INSTALL_BIN) ./files/snmpd-restore-engine-state $(1)/usr/libexec/snmpd-restore-engine-state
endef
Package/snmpd-ssl/install = $(Package/snmpd-nossl/install)

define Package/snmptrapd-nossl/install
	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./files/snmptrapd.init $(1)/etc/init.d/snmptrapd
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libnetsnmptrapd.so.* $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/sbin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/sbin/snmptrapd $(1)/usr/sbin/
endef
Package/snmptrapd-ssl/install = $(Package/snmptrapd-nossl/install)


define Package/snmp-mibs/install
	$(INSTALL_DIR) $(1)/usr/share/snmp/mibs
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/share/snmp/mibs/* $(1)/usr/share/snmp/mibs/
endef

$(eval $(call BuildPackage,libnetsnmp-nossl))
$(eval $(call BuildPackage,libnetsnmp-nossl-dev))
$(eval $(call BuildPackage,snmp-utils-nossl))
$(eval $(call BuildPackage,snmpd-nossl))
$(eval $(call BuildPackage,snmptrapd-nossl))

$(eval $(call BuildPackage,libnetsnmp-ssl))
$(eval $(call BuildPackage,libnetsnmp-ssl-dev))
$(eval $(call BuildPackage,snmp-utils-ssl))
$(eval $(call BuildPackage,snmpd-ssl))
$(eval $(call BuildPackage,snmptrapd-ssl))

$(eval $(call BuildPackage,snmp-mibs))
