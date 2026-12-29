#
# Copyright (C) 2010-2014 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=libmicrohttpd
PKG_VERSION:=1.0.10
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=@GNU/libmicrohttpd
PKG_HASH:=04bfe8ef75db7d629a33de767599765cecadc56274a39822d5d081030d577685

PKG_MAINTAINER:=Alexander Couzens <lynxis@fe80.eu>
PKG_LICENSE:=LGPL-2.1-or-later
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:gnu:libmicrohttpd

PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1

NATIVE_DEV_DEPENDS/ssl += libgnutls-dev

include $(INCLUDE_DIR)/package.mk

define Package/libmicrohttpd/default
  SECTION:=libs
  CATEGORY:=Libraries
  URL:=https://www.gnu.org/software/libmicrohttpd/
endef

define Package/libmicrohttpd-no-ssl
$(call Package/libmicrohttpd/default)
  TITLE:=GNU libmicrohttpd is an embedded HTTP server library
  VARIANT:=nossl
  DEFAULT_VARIANT:=1
  PROVIDES:=libmicrohttpd
endef

define Package/libmicrohttpd-ssl
$(call Package/libmicrohttpd/default)
  TITLE:=GNU libmicrohttpd is an embedded HTTP and HTTPS server library
  VARIANT:=ssl
  DEPENDS:=+libgnutls
  PROVIDES:=libmicrohttpd
endef

define Package/libmicrohttpd/description
  GNU libmicrohttpd is a small C library that is supposed to make it easy
  to run an HTTP server as part of another application.
endef

NATIVE_CONFIGURE_ARGS += \
	--disable-curl \
	--disable-rpath \
	--disable-doc \
	--disable-examples \
	--enable-epoll \
	--with-pic

ifeq ($(BUILD_VARIANT),ssl)
NATIVE_CONFIGURE_ARGS += \
	--enable-https \
	--with-gnutls \
	--enable-md5=tlslib \
	--enable-sha256=tlslib
else
NATIVE_CONFIGURE_ARGS += \
	--disable-https \
	--without-gnutls
endif

define Package/libmicrohttpd-no-ssl/install
	$(INSTALL_DIR) $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libmicrohttpd.so.* $(1)/usr/lib/
endef

define Package/libmicrohttpd-ssl/install
	$(INSTALL_DIR) $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libmicrohttpd.so.* $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libmicrohttpd-no-ssl))
$(eval $(call BuildPackage,libmicrohttpd-ssl))

define Package/libmicrohttpd-no-ssl-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Development files for libmicrohttpd (no-ssl)
  VARIANT:=nossl
  DEFAULT_VARIANT:=1
  DEPENDS:=+libmicrohttpd-no-ssl
  CONFLICTS:=libmicrohttpd-ssl-dev
endef

define Package/libmicrohttpd-ssl-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Development files for libmicrohttpd (ssl)
  VARIANT:=ssl
  DEPENDS:=+libmicrohttpd-ssl +libgnutls-dev
  CONFLICTS:=libmicrohttpd-no-ssl-dev
endef

define Package/libmicrohttpd/install-dev
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/microhttpd.h $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libmicrohttpd.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libmicrohttpd.pc $(1)/usr/lib/pkgconfig/
endef

Package/libmicrohttpd-no-ssl-dev/install = $(Package/libmicrohttpd/install-dev)
Package/libmicrohttpd-ssl-dev/install = $(Package/libmicrohttpd/install-dev)

$(eval $(call BuildPackage,libmicrohttpd-no-ssl-dev))
$(eval $(call BuildPackage,libmicrohttpd-ssl-dev))
