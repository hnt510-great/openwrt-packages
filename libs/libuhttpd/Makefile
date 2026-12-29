#
# Copyright (C) 2018 Jianhui Zhao
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=libuhttpd
PKG_VERSION:=3.14.2
PKG_RELEASE:=2

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL=https://github.com/zhaojh329/libuhttpd/releases/download/v$(PKG_VERSION)
PKG_HASH:=ce2abbc599a922c4bac12f1cdf3e9c9740f387f819a54ca01e9fed60905baa40

PKG_MAINTAINER:=Jianhui Zhao <zhaojh329@gmail.com>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

CMAKE_INSTALL:=1

NATIVE_DEV_DEPENDS += libev-dev
NATIVE_DEV_DEPENDS/openssl += libopenssl-dev
NATIVE_DEV_DEPENDS/wolfssl += libwolfssl-dev
NATIVE_DEV_DEPENDS/mbedtls += libmbedtls-dev zlib-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

define Package/libuhttpd/Default
  SECTION:=libs
  CATEGORY:=Libraries
  SUBMENU:=Networking
  TITLE:=A lightweight HTTP server library based on libev
  URL:=https://github.com/zhaojh329/libuhttpd
  DEPENDS:=+libev $(2)
  VARIANT:=$(1)
  PROVIDES:=libuhttpd
  CONFLICTS:=$(3)
endef

Package/libuhttpd-openssl=$(call Package/libuhttpd/Default,openssl,+PACKAGE_libuhttpd-openssl:libopenssl,libuhttpd-mbedtls libuhttpd-wolfssl libuhttpd-nossl)
Package/libuhttpd-wolfssl=$(call Package/libuhttpd/Default,wolfssl,+PACKAGE_libuhttpd-wolfssl:libwolfssl,libuhttpd-nossl)
Package/libuhttpd-mbedtls=$(call Package/libuhttpd/Default,mbedtls,+PACKAGE_libuhttpd-mbedtls:libmbedtls +PACKAGE_libuhttpd-mbedtls:zlib,libuhttpd-wolfssl libuhttpd-nossl)
Package/libuhttpd-nossl=$(call Package/libuhttpd/Default,nossl)

CMAKE_OPTIONS += -DBUILD_EXAMPLE=OFF
NATIVE_EXTRA_CFLAGS += -Wno-error=deprecated-declarations

ifeq ($(BUILD_VARIANT),openssl)
  CMAKE_OPTIONS += -DUSE_OPENSSL=ON
else ifeq ($(BUILD_VARIANT),wolfssl)
  CMAKE_OPTIONS += -DUSE_WOLFSSL=ON
else ifeq ($(BUILD_VARIANT),mbedtls)
  CMAKE_OPTIONS += -DUSE_MBEDTLS=ON
else
  CMAKE_OPTIONS += -DSSL_SUPPORT=OFF
endif

define Package/libuhttpd-$(BUILD_VARIANT)/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libuhttpd.so.* $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libuhttpd-openssl))
$(eval $(call BuildPackage,libuhttpd-mbedtls))
$(eval $(call BuildPackage,libuhttpd-wolfssl))
$(eval $(call BuildPackage,libuhttpd-nossl))

define Package/libuhttpd-openssl-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Development files for libuhttpd (openssl)
  VARIANT:=openssl
  DEPENDS:=+libuhttpd-openssl +libev-dev +libopenssl-dev
  CONFLICTS:=libuhttpd-mbedtls-dev libuhttpd-wolfssl-dev libuhttpd-nossl-dev
endef

define Package/libuhttpd-mbedtls-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Development files for libuhttpd (mbedtls)
  VARIANT:=mbedtls
  DEPENDS:=+libuhttpd-mbedtls +libev-dev +libmbedtls-dev +zlib-dev
  CONFLICTS:=libuhttpd-openssl-dev libuhttpd-wolfssl-dev libuhttpd-nossl-dev
endef

define Package/libuhttpd-wolfssl-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Development files for libuhttpd (wolfssl)
  VARIANT:=wolfssl
  DEPENDS:=+libuhttpd-wolfssl +libev-dev +libwolfssl-dev
  CONFLICTS:=libuhttpd-openssl-dev libuhttpd-mbedtls-dev libuhttpd-nossl-dev
endef

define Package/libuhttpd-nossl-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Development files for libuhttpd (nossl)
  VARIANT:=nossl
  DEPENDS:=+libuhttpd-nossl +libev-dev
  CONFLICTS:=libuhttpd-openssl-dev libuhttpd-mbedtls-dev libuhttpd-wolfssl-dev
endef

define Package/libuhttpd/install-dev
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/uhttpd $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libuhttpd.so $(1)/usr/lib/
endef

Package/libuhttpd-openssl-dev/install = $(Package/libuhttpd/install-dev)
Package/libuhttpd-mbedtls-dev/install = $(Package/libuhttpd/install-dev)
Package/libuhttpd-wolfssl-dev/install = $(Package/libuhttpd/install-dev)
Package/libuhttpd-nossl-dev/install = $(Package/libuhttpd/install-dev)

$(eval $(call BuildPackage,libuhttpd-openssl-dev))
$(eval $(call BuildPackage,libuhttpd-mbedtls-dev))
$(eval $(call BuildPackage,libuhttpd-wolfssl-dev))
$(eval $(call BuildPackage,libuhttpd-nossl-dev))
