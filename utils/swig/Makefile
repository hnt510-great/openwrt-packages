#
# Copyright (C) 2006-2013 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#
include $(TOPDIR)/rules.mk

PKG_NAME:=swig
PKG_VERSION:=4.5.1
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=@SF/$(PKG_NAME)
PKG_HASH:=7fec50b27deddab5455a9633780b6341eddfb96215a7619e93a76eb27178f653

PKG_MAINTAINER:=John Crispin <blogic@openwrt.org>, Hirokazu MORIKAWA <morikw2@gmail.com>
PKG_LICENSE:=GPL-3.0-or-later
PKG_LICENSE_FILES:=LICENSE

PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1
NATIVE_DEV_DEPENDS:=libpcre2-dev

HOST_BUILD_PARALLEL:=1
HOST_BUILD_DEPENDS:=pcre2/host

include $(INCLUDE_DIR)/host-build.mk
include $(INCLUDE_DIR)/package.mk

define Package/swig
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=swig binding generator
  URL:=https://swig.org/
  DEPENDS:=+libpcre2 +libstdcpp
endef

HOST_CONFIGURE_ARGS += \
	--with-pcre

NATIVE_CONFIGURE_ARGS += --without-alllang

define Package/swig/description
  tool that generates bindings for various languages
endef

define Package/swig/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/share
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/swig $(1)/usr/bin/
	$(CP) $(PKG_INSTALL_DIR)/usr/share/swig $(1)/usr/share/
endef

$(eval $(call HostBuild))
$(eval $(call BuildPackage,swig))
