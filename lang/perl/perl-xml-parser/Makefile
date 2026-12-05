#
# Copyright (C) 2015 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=perl-xml-parser
PKG_VERSION:=2.46
PKG_RELEASE:=1

PKG_SOURCE_URL:=https://www.cpan.org/authors/id/T/TO/TODDR/
PKG_SOURCE:=XML-Parser-$(PKG_VERSION).tar.gz
PKG_HASH:=d331332491c51cccfb4cb94ffc44f9cd73378e618498d4a37df9e043661c515d

PKG_MAINTAINER:=Marcel Denia <naoir@gmx.net>
PKG_LICENSE:=GPL-1.0-or-later Artistic-1.0-Perl

PKG_BUILD_DIR:=$(BUILD_DIR)/perl/XML-Parser-$(PKG_VERSION)
PKG_BUILD_PARALLEL:=1
PKG_INSTALL:=1
NATIVE_DEV_DEPENDS:=perl-dev libexpat-dev
NATIVE_TOOL_DEPENDS:=perl

include $(INCLUDE_DIR)/package.mk

define Package/perl-xml-parser
  SUBMENU:=Perl
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=Perl XML Parser
  URL:=https://metacpan.org/dist/XML-Parser/
  DEPENDS:=+perl +libexpat
endef

define Build/Configure
	$(SED) 's!%%EXPAT_LIBPATH%%!/usr/lib!g; s!%%EXPAT_INCPATH%%!/usr/include!g' $(PKG_BUILD_DIR)/Expat/Makefile.PL
	$(NATIVE_PKG_RUN) -- /usr/bin/perl Makefile.PL EXPATLIBPATH=/usr/lib EXPATINCPATH=/usr/include INSTALLDIRS=vendor
endef

define Package/perl-xml-parser/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/perl5 $(1)/usr/lib/
	chmod -R u+w $(1)/usr/lib/perl5
	find $(1)/usr/lib/perl5 -name .packlist -delete
endef

$(eval $(call BuildPackage,perl-xml-parser))
