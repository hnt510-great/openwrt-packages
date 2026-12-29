#
# Copyright (C) 2014-2015 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=libwebsockets
PKG_VERSION:=5.1.0
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_SUBDIR:=$(PKG_NAME)-$(PKG_VERSION)
PKG_SOURCE_URL:=https://codeload.github.com/warmcat/libwebsockets/tar.gz/v$(PKG_VERSION)?
PKG_HASH:=9acbba00aaa9e6178ae09c6f920d95449b527c1417e81d2cdd4103bc6d64d13f

PKG_SOURCE_VERSION:=v$(PKG_VERSION)

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE


# GCC 15 workaround for discarded-qualifiers warning
NATIVE_EXTRA_CFLAGS += -Wno-error=discarded-qualifiers

CMAKE_INSTALL:=1
CMAKE_BINARY_SUBDIR:=build

NATIVE_DEV_DEPENDS += zlib-dev libcap-dev libubox-dev
NATIVE_DEV_DEPENDS/openssl += libopenssl-dev
NATIVE_DEV_DEPENDS/mbedtls += libmbedtls-dev
NATIVE_DEV_DEPENDS/full += libopenssl-dev libuv-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

CMAKE_OPTIONS += -DLWS_IPV6=$(if $(CONFIG_IPV6),ON,OFF)
CMAKE_OPTIONS += -DDISABLE_WERROR=ON
CMAKE_OPTIONS += -DCMAKE_BUILD_TYPE=Release
CMAKE_OPTIONS += -DLWS_WITH_EXTERNAL_POLL=ON
CMAKE_OPTIONS += -DLWS_WITH_ULOOP=ON

# Disable HTTP/3 and QUIC for all TLS variants.
CMAKE_OPTIONS += -DLWS_ROLE_QUIC=OFF
CMAKE_OPTIONS += -DLWS_WITH_HTTP3=OFF

# turn off all test apps
CMAKE_OPTIONS += -DLWS_WITHOUT_TESTAPPS=ON
CMAKE_OPTIONS += -DLWS_WITHOUT_TEST_SERVER=ON
CMAKE_OPTIONS += -DLWS_WITHOUT_TEST_SERVER_EXTPOLL=ON
CMAKE_OPTIONS += -DLWS_WITHOUT_TEST_PING=ON
CMAKE_OPTIONS += -DLWS_WITHOUT_TEST_CLIENT=ON

define Package/libwebsockets/Default
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=libwebsockets
  # Unversioned libwebsockets-evlib_{uloop,uv}.so plugins prevent parallel ABI co-installation.
  DEPENDS:=+zlib +libcap +libubox
  URL:=https://libwebsockets.org
  MAINTAINER:=Karl Palsson <karlp@etactica.com>
endef

define Package/libwebsockets-openssl
  $(call Package/libwebsockets/Default)
  TITLE += (OpenSSL)
  DEPENDS += +libopenssl
  VARIANT:=openssl
  CONFLICTS:=libwebsockets-full
endef

define Package/libwebsockets-mbedtls
  $(call Package/libwebsockets/Default)
  TITLE += (mbedTLS)
  DEPENDS += +libmbedtls
  VARIANT:=mbedtls
  PROVIDES:=libwebsockets
  CONFLICTS:=libwebsockets-openssl libwebsockets-full
endef

define Package/libwebsockets-full
  $(call Package/libwebsockets/Default)
  TITLE += (Full - OpenSSL, libuv, plugins, CGI)
  DEPENDS += +libopenssl +libuv
  VARIANT:=full
  PROVIDES:=libwebsockets libwebsockets-openssl
endef

ifeq ($(BUILD_VARIANT),openssl)
    CMAKE_OPTIONS += -DLWS_OPENSSL_CLIENT_CERTS=/etc/ssl/certs
    CMAKE_OPTIONS += -DLWS_WITH_SSL=ON
endif

ifeq ($(BUILD_VARIANT),mbedtls)
    CMAKE_OPTIONS += -DLWS_WITH_MBEDTLS=1
endif

ifeq ($(BUILD_VARIANT),full)
    CMAKE_OPTIONS += -DLWS_OPENSSL_CLIENT_CERTS=/etc/ssl/certs
    CMAKE_OPTIONS += -DLWS_WITH_SSL=ON
    CMAKE_OPTIONS += -DLWS_WITH_LIBUV=ON
    CMAKE_OPTIONS += -DLWS_WITH_PLUGINS=ON
    CMAKE_OPTIONS += -DLWS_WITH_SERVER_STATUS=ON
    CMAKE_OPTIONS += -DLWS_WITH_ACCESS_LOG=ON
    CMAKE_OPTIONS += -DLWS_WITH_CGI=ON
    CMAKE_OPTIONS += -DLWS_UNIX_SOCK=ON
endif

define Package/libwebsockets/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libwebsockets.so.* $(1)/usr/lib/
endef

Package/libwebsockets-mbedtls/install = $(Package/libwebsockets/install)
Package/libwebsockets-openssl/install = $(Package/libwebsockets/install)

define Package/libwebsockets-full/install
	$(call Package/libwebsockets/install,$(1))
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libwebsockets-evlib_{uv,uloop}.so* $(1)/usr/lib
endef

define Package/libwebsockets-full-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Libwebsockets development files
  DEPENDS:=+libwebsockets-full +libopenssl-dev +libuv-dev +libubox-dev +zlib-dev +libcap-dev
  VARIANT:=full
  CONFLICTS:=libwebsockets-openssl-dev libwebsockets-mbedtls-dev
endef

define Package/libwebsockets-full-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/include/* $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib/cmake
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/cmake/libwebsockets $(1)/usr/lib/cmake/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libwebsockets.{so,a} $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libwebsockets*.pc $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,libwebsockets-full-dev))
$(eval $(call BuildPackage,libwebsockets-openssl))
$(eval $(call BuildPackage,libwebsockets-mbedtls))
$(eval $(call BuildPackage,libwebsockets-full))

define Package/libwebsockets-mbedtls-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Libwebsockets development files (mbedtls)
  DEPENDS:=+libwebsockets-mbedtls +libmbedtls-dev +libubox-dev +zlib-dev +libcap-dev
  VARIANT:=mbedtls
  CONFLICTS:=libwebsockets-openssl-dev libwebsockets-full-dev
endef

Package/libwebsockets-mbedtls-dev/install = $(Package/libwebsockets-full-dev/install)

$(eval $(call BuildPackage,libwebsockets-mbedtls-dev))

define Package/libwebsockets-openssl-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Libwebsockets development files (openssl)
  DEPENDS:=+libwebsockets-openssl +libopenssl-dev +libubox-dev +zlib-dev +libcap-dev
  VARIANT:=openssl
  CONFLICTS:=libwebsockets-full-dev libwebsockets-mbedtls-dev
endef

Package/libwebsockets-openssl-dev/install = $(Package/libwebsockets-full-dev/install)

$(eval $(call BuildPackage,libwebsockets-openssl-dev))
