#
# Copyright (C) 2019 Lucian Cristian
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#
include $(TOPDIR)/rules.mk

PKG_NAME:=nspr
PKG_VERSION:=4.39
PKG_RELEASE:=1
PKG_MAINTAINER:=Lucian Cristian <lucian.cristian@gmail.com>
PKG_LICENSE:=MPL-2.0
PKG_CPE_ID:=cpe:/a:mozilla:netscape_portable_runtime

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:= \
    https://download.cdn.mozilla.net/pub/$(PKG_NAME)/releases/v$(PKG_VERSION)/src/ \
    https://archive.mozilla.org/pub/$(PKG_NAME)/releases/v$(PKG_VERSION)/src/
PKG_HASH:=bbd02ee87a55676063a63e5bc819e0227de2666b47307b2a0134414cdf42368e

PKG_BUILD_PARALLEL:=1
PKG_INSTALL:=1
PKG_FIXUP:=autoreconf
PKG_BUILD_FLAGS:=lto

include $(INCLUDE_DIR)/package.mk

CONFIGURE_PATH = ./nspr
PKG_AUTOMAKE_PATHS = $(PKG_BUILD_DIR)/nspr

NATIVE_CONFIGURE_ARGS += --disable-debug --with-pthreads --enable-ipv6 --enable-64bit

define Build/Configure
	$(NATIVE_PKG_RUN) --chdir /work/src/nspr -- ./configure $(NATIVE_CONFIGURE_ARGS)
endef

define Build/Compile
	$(call Build/Compile/Default,-C nspr)
endef

define Build/Install
	$(call Build/Install/Default,-C nspr install)
endef

define Package/nspr
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=Netscape Portable Runtime (NSPR)
  URL:=https://developer.mozilla.org/en-US/docs/Mozilla/Projects/NSPR
  DEPENDS:=+libpthread
endef

define Package/nspr/description
  Netscape Portable Runtime (NSPR) provides a platform-neutral API for system
  level and libc-like functions. The API is used in the Mozilla clients, many
  of Red Hat's and Oracle's server applications, and other software offerings.
endef

define Package/nspr-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for NSPR
  DEPENDS:=+nspr
endef

define Package/nspr-dev/install
	$(INSTALL_DIR) \
	    $(1)/usr/include \
	    $(1)/usr/lib/ \
	    $(1)/usr/lib/pkgconfig/ \
	    $(1)/usr/share/aclocal/

	$(CP) $(PKG_INSTALL_DIR)/usr/include/nspr $(1)/usr/include/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/* $(1)/usr/lib/pkgconfig/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/share/aclocal/* $(1)/usr/share/aclocal/
endef

define Package/nspr/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/*.so $(1)/usr/lib/
endef

$(eval $(call BuildPackage,nspr))
$(eval $(call BuildPackage,nspr-dev))
