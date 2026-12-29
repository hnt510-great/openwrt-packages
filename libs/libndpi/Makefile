#
# Copyright (C) 2017 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=libndpi
PKG_VERSION:=5.0
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/ntop/nDPI/tar.gz/$(PKG_VERSION)?
PKG_HASH:=8b0d3dc0c8a6a68578e09a18c922021ef6458d4aca1c7a20ce04efc267aa9ea5
PKG_BUILD_DIR:=$(BUILD_DIR)/nDPI-$(PKG_VERSION)

PKG_MAINTAINER:=Banglang Huang <banglang.huang@foxmail.com>, Toni Uhlig <matzeton@googlemail.com>
PKG_LICENSE:=LGPL-3.0-or-later
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:ntop:ndpi

PKG_FIXUP:=autoreconf
PKG_REMOVE_FILES:=autogen.sh
PKG_INSTALL:=1
PKG_CONFIG_DEPENDS:=CONFIG_LIBNDPI_NDPIREADER CONFIG_LIBNDPI_GCRYPT CONFIG_LIBNDPI_PCRE CONFIG_LIBNDPI_MAXMINDDB
PKG_BUILD_PARALLEL:=1

NATIVE_DEV_DEPENDS += LIBNDPI_NDPIREADER:libpcap-dev LIBNDPI_GCRYPT:libgcrypt-dev \
	LIBNDPI_GCRYPT:libgpg-error-dev LIBNDPI_PCRE:libpcre2-dev LIBNDPI_MAXMINDDB:libmaxminddb-dev

include $(INCLUDE_DIR)/package.mk

ifeq ($(CONFIG_LIBNDPI_NDPIREADER),)
NATIVE_CONFIGURE_ARGS += --with-only-libndpi
endif

ifneq ($(CONFIG_LIBNDPI_GCRYPT),)
NATIVE_CONFIGURE_ARGS += --with-local-libgcrypt
endif

ifneq ($(CONFIG_LIBNDPI_PCRE),)
NATIVE_CONFIGURE_ARGS += --with-pcre2
endif

ifneq ($(CONFIG_LIBNDPI_MAXMINDDB),)
NATIVE_CONFIGURE_ARGS += --with-maxminddb
endif

define Package/libndpi
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=Library for deep-packet inspection
  URL:=https://github.com/ntop/nDPI
  DEPENDS:=+LIBNDPI_GCRYPT:libgcrypt +LIBNDPI_PCRE:libpcre2 +LIBNDPI_MAXMINDDB:libmaxminddb +LIBNDPI_NDPIREADER:libpcap
endef

define Package/libndpi/description
  nDPI is an open source LGPLv3 library for deep-packet inspection.
  Based on OpenDPI it includes ntop extensions.
endef

define Package/libndpi/config
config LIBNDPI_NDPIREADER
	bool "Enable ndpiReader"
	depends on PACKAGE_libndpi
	default n
	help
	  This option builds and installs ndpiReader,
	  an example application that show some nDPI features.

config LIBNDPI_GCRYPT
	bool "Use system libgcrypt"
	depends on PACKAGE_libndpi
	default n
	help
	  This option enables the use of libgcrypt to decrypt QUIC client hello's.
	  If disabled, nDPI will use a builtin lightweight libgcrypt version to
	  decrypt QUIC client hello's.
	  Disabled by default.

config LIBNDPI_PCRE
	bool "pcre support"
	depends on PACKAGE_libndpi
	default n
	help
	  This option enables the use of regular expressions.
	  Used by nDPI to detect RCE injection.
	  Disabled by default.

config LIBNDPI_MAXMINDDB
	bool "Maxmind GeoIP support"
	depends on PACKAGE_libndpi
	default n
	help
	  This options enables geographical information processing
	  and serialization based on IP addresses.
	  Disabled by default.
endef

define Package/libndpi/install
	$(INSTALL_DIR) $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libndpi.so.* \
		$(1)/usr/lib/
ifneq ($(CONFIG_LIBNDPI_NDPIREADER),)
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/share
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/ndpiReader $(1)/usr/bin/
	$(CP) $(PKG_INSTALL_DIR)/usr/share/ndpi $(1)/usr/share/
endif
endef

$(eval $(call BuildPackage,libndpi))

define Package/libndpi-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libndpi
  DEPENDS:=+libndpi +LIBNDPI_GCRYPT:libgcrypt-dev +LIBNDPI_PCRE:libpcre2-dev +LIBNDPI_MAXMINDDB:libmaxminddb-dev
endef

define Package/libndpi-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/ndpi $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libndpi.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libndpi.pc $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,libndpi-dev))
