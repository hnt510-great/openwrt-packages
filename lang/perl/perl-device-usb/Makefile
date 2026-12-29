#
# Copyright (C) 2015 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=perl-device-usb
PKG_VERSION:=0.38
PKG_RELEASE:=1

PKG_SOURCE_URL:=https://www.cpan.org/authors/id/G/GW/GWADEJ/
PKG_SOURCE:=Device-USB-$(PKG_VERSION).tar.gz
PKG_HASH:=f0c36379db4913406dc9bd546a6cfd4da20d58f7c2cc085893a2fe67a43465dc

PKG_MAINTAINER:=Marcel Denia <naoir@gmx.net>
PKG_LICENSE:=GPL-1.0-or-later Artistic-1.0-Perl

PKG_BUILD_DIR:=$(BUILD_DIR)/perl/Device-USB-$(PKG_VERSION)
NATIVE_TOOL_DEPENDS:=perl-inline-c

include $(INCLUDE_DIR)/package.mk
include ../perlmod.mk

NATIVE_DEV_DEPENDS+=perl-dev libusb-compat-dev

define Package/perl-device-usb
  SUBMENU:=Perl
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=libusb library wrapper
  URL:=https://search.cpan.org/dist/Device-USB/
  DEPENDS:=perl +libusb-compat +perl-inline +perl-inline-c
endef

# Inline::C uses the signed Perl and libusb headers and can compile directly.
NATIVE_EXTRA_ENV+=LIBUSB_LIBDIR=/usr/lib LIBUSB_INCDIR=/usr/include
define Build/Configure
	$(call perlmod/Configure,,)
endef

define Build/Compile
	$(call perlmod/Compile,,)
endef

define Package/perl-device-usb/install
        $(call perlmod/Install,$(1),Device auto/Device)
endef

$(eval $(call BuildPackage,perl-device-usb))
