#
# Copyright (C) 2015 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=perl-parse-yapp
PKG_VERSION:=1.21
PKG_RELEASE:=1

PKG_SOURCE_URL:=https://www.cpan.org/authors/id/W/WB/WBRASWELL/
PKG_SOURCE:=Parse-Yapp-$(PKG_VERSION).tar.gz
PKG_HASH:=3810e998308fba2e0f4f26043035032b027ce51ce5c8a52a8b8e340ca65f13e5

PKG_LICENSE:=GPL-1.0-or-later Artistic-1.0-Perl

PKG_BUILD_DIR:=$(BUILD_DIR)/perl/Parse-Yapp-$(PKG_VERSION)
PKG_INSTALL:=1
NATIVE_DEV_DEPENDS:=perl-dev
NATIVE_TOOL_DEPENDS:=perl

include $(INCLUDE_DIR)/package.mk

define Package/perl-parse-yapp
  SUBMENU:=Perl
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=Yet Another Parser Parser For Perl
  URL:=https://metacpan.org/dist/Parse-Yapp/
  DEPENDS:=+perl
endef

define Build/Configure
	$(NATIVE_PKG_RUN) -- /usr/bin/perl Makefile.PL INSTALLDIRS=vendor
endef

define Package/perl-parse-yapp/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/lib/perl5
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/yapp $(1)/usr/bin/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/perl5/vendor_perl $(1)/usr/lib/perl5/
	find $(1)/usr/lib/perl5 -name .packlist -delete
endef

$(eval $(call BuildPackage,perl-parse-yapp))
