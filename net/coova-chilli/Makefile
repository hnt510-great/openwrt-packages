#
# Copyright (C) 2007-2018 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=coova-chilli
PKG_VERSION:=1.8
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.bz2
PKG_SOURCE_URL:=https://github.com/coova/coova-chilli/releases/download/$(PKG_VERSION)
PKG_HASH:=d49f531ba4017b3126aec84dc5e9bfb813e0ba772a78eded1db519ebc67d369e

PKG_MAINTAINER:=Jaehoon You <teslamint@gmail.com>
PKG_LICENSE:=GPL-2.0-or-later
PKG_LICENSE_FILES:=COPYING

ifeq ($(NATIVE_USERSPACE_BUILD),1)
  PKG_FIXUP:=autoreconf
  PKG_INSTALL:=1
  PKG_BUILD_DIR:=$(BUILD_DIR)/$(PKG_NAME)-$(PKG_VERSION)
endif

PKG_CONFIG_DEPENDS:= \
  CONFIG_COOVACHILLI_JSONINTERFACE \
  CONFIG_COOVACHILLI_LARGELIMITS \
  CONFIG_COOVACHILLI_MINIPORTAL \
  CONFIG_COOVACHILLI_NOSSL \
  CONFIG_COOVACHILLI_OPENSSL \
  CONFIG_COOVACHILLI_PROXY \
  CONFIG_COOVACHILLI_REDIR \
  CONFIG_COOVACHILLI_UAMDOMAINFILE \
  CONFIG_COOVACHILLI_USERAGENT \
  CONFIG_COOVACHILLI_WOLFSSL \
  CONFIG_IPV6 \
  CONFIG_COOVACHILLI_NFCOOVA \
  CONFIG_PACKAGE_kmod-ipt-coova

NATIVE_DEV_DEPENDS:=COOVACHILLI_WOLFSSL:libwolfssl-dev COOVACHILLI_OPENSSL:libopenssl-dev \
	COOVACHILLI_JSONINTERFACE:libjson-c-dev COOVACHILLI_NFCOOVA:iptables-dev \
	PACKAGE_kmod-ipt-coova:iptables-dev

include $(INCLUDE_DIR)/kernel.mk
PKG_EXTMOD_SUBDIRS:=src/linux
include $(INCLUDE_DIR)/package.mk

define Package/coova-chilli
  SUBMENU:=Captive Portals
  SECTION:=net
  CATEGORY:=Network
  DEPENDS:=+kmod-tun +COOVACHILLI_MINIPORTAL:haserl \
  +COOVACHILLI_WOLFSSL:libwolfssl +COOVACHILLI_OPENSSL:libopenssl \
  +COOVACHILLI_JSONINTERFACE:libjson-c +PACKAGE_kmod-ipt-coova:libxtables \
  +COOVACHILLI_NFCOOVA:libxtables
  TITLE:=Wireless LAN HotSpot controller (Coova Chilli Version)
  URL:=https://coova.github.io/
  MENU:=1
endef

define Package/coova-chilli/description
	CoovaChilli is an open source access controller for wireless LAN
	access points and is based on ChilliSpot. It is used for authenticating
	users of a wireless (or wired) LAN. It supports web based login (UAM)
	which is today's standard for public HotSpots and it supports Wireless
	Protected Access (WPA) which is the standard of the future.
	Authentication,	authorization and accounting (AAA) is handled by your
	favorite radius server.
endef

define Package/coova-chilli/config
  source "$(SOURCE)/Config.in"
endef

define KernelPackage/ipt-coova
  URL:=https://coova.github.io/CoovaChilli/
  SUBMENU:=Netfilter Extensions
  DEPENDS:=+kmod-ipt-core +libxtables
  TITLE:=Coova netfilter module
  FILES:=$(PKG_BUILD_DIR)/src/linux/xt_*.$(LINUX_KMOD_SUFFIX)
  AUTOLOAD:=$(call AutoProbe,xt_coova)
endef

define KernelPackage/ipt-coova/description
	Netfilter kernel module for CoovaChilli
endef

ifeq ($(NATIVE_USERSPACE_BUILD),1)
NATIVE_EXTRA_CFLAGS += -fPIC
COOVA_NF := $(or $(CONFIG_COOVACHILLI_NFCOOVA),$(CONFIG_PACKAGE_kmod-ipt-coova))
ifneq ($(COOVA_NF),)
# src/linux's default targets recursively build and install a kernel module.
# Use the upstream userspace targets here. Kbuild owns xt_coova.ko.
define Build/Compile
	$(call Build/Compile/Default,-C bstring)
	$(if $(CONFIG_COOVACHILLI_JSONINTERFACE),$(call Build/Compile/Default,-C json))
	$(call Build/Compile/Default,-C src all-am)
	$(call Build/Compile/Default,-C src/linux libxt_coova.so)
endef

define Build/Install
	$(call Build/Install/Default,-C bstring install)
	$(if $(CONFIG_COOVACHILLI_JSONINTERFACE),$(call Build/Install/Default,-C json install))
	$(call Build/Install/Default,-C src install-am)
	$(call Build/Install/Default,-C conf install)
	$(if $(CONFIG_COOVACHILLI_MINIPORTAL),$(call Build/Install/Default,-C miniportal install))
endef
endif

define Build/Configure
	$(call Build/Configure/Default, \
	$(if $(CONFIG_COOVACHILLI_PROXY),--enable,--disable)-chilliproxy \
	$(if $(CONFIG_COOVACHILLI_REDIR),--enable,--disable)-chilliredir \
	$(if $(CONFIG_COOVACHILLI_MINIPORTAL),--enable,--disable)-miniportal \
	$(if $(CONFIG_COOVACHILLI_USERAGENT),--enable,--disable)-useragent \
	$(if $(CONFIG_COOVACHILLI_LARGELIMITS),--enable,--disable)-largelimits \
	$(if $(CONFIG_COOVACHILLI_JSONINTERFACE),--enable,--disable)-libjson \
	$(if $(CONFIG_COOVACHILLI_JSONINTERFACE),--enable,--disable)-json \
	$(if $(CONFIG_COOVACHILLI_UAMDOMAINFILE),--enable,--disable)-uamdomainfile \
	$(if $(CONFIG_IPV6),--with,--without)-ipv6 \
	$(if $(CONFIG_COOVACHILLI_WOLFSSL),--with,--without)-cyassl \
	$(if $(CONFIG_COOVACHILLI_OPENSSL),--with,--without)-openssl \
	$(if $(COOVA_NF),--with-nfcoova,--without-nfcoova) \
	)
endef

else
define Build/Configure
endef

define Build/Compile
	+$(KERNEL_MAKE) M="$(PKG_BUILD_DIR)/src/linux" modules
endef
endif

define Package/coova-chilli/conffiles
/etc/config/chilli
endef

define Package/coova-chilli/install
	$(INSTALL_DIR) $(1)/etc
	$(INSTALL_CONF) $(PKG_INSTALL_DIR)/etc/chilli.conf $(1)/etc/
	$(INSTALL_DIR) $(1)/etc/chilli
	$(CP) $(PKG_INSTALL_DIR)/etc/chilli/* $(1)/etc/chilli/
	$(INSTALL_DIR) $(1)/usr/sbin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/sbin/chilli* $(1)/usr/sbin/
	$(INSTALL_DIR) $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/lib*.so.* $(1)/usr/lib/
	$(if $(COOVA_NF), \
		$(INSTALL_DIR) $(1)/usr/lib/iptables; \
		$(INSTALL_BIN) $(PKG_BUILD_DIR)/src/linux/libxt_coova.so $(1)/usr/lib/iptables/ \
	)
	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) files/chilli.init $(1)/etc/init.d/chilli
	$(INSTALL_DIR) $(1)/etc/config
	$(INSTALL_DATA) files/chilli.config $(1)/etc/config/chilli
endef

$(eval $(call BuildPackage,coova-chilli))
$(eval $(call KernelPackage,ipt-coova))
