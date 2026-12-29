#
# Copyright (C) 2015 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=perl-inline-c
PKG_VERSION:=0.81
PKG_RELEASE:=1

PKG_SOURCE:=Inline-C-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://www.cpan.org/authors/id/T/TI/TINITA
PKG_HASH:=f185258d9050d7f79b4f00f12625cc469c2f700ff62d3e831cb18d80d2c87aac

PKG_MAINTAINER:=Marcel Denia <naoir@gmx.net>
PKG_LICENSE:=GPL-1.0-or-later Artistic-1.0-Perl
PKG_LICENSE_FILES:=LICENSE

PKG_BUILD_DIR:=$(BUILD_DIR)/perl/Inline-C-$(PKG_VERSION)
NATIVE_TOOL_DEPENDS:=perl-inline perl-parse-recdescent perl-file-sharedir-install

include $(INCLUDE_DIR)/package.mk
include ../perlmod.mk

NATIVE_DEV_DEPENDS+=perl-dev

define Package/perl-inline-c
  SUBMENU:=Perl
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=C Language Support for Inline
  URL:=https://search.cpan.org/dist/Inline-C/
  DEPENDS:=perl +perl-inline +perl-parse-recdescent
endef

define Build/Configure
        $(call perlmod/Configure,,)
endef

define Build/Compile
        $(call perlmod/Compile,,)
endef

define Package/perl-inline-c/install
        $(call perlmod/Install,$(1),Inline auto/Inline)
endef

$(eval $(call BuildPackage,perl-inline-c))
