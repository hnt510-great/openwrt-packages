#
# Copyright (C) 2006-2018 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

include perlver.mk

PKG_NAME:=perl
PKG_VERSION:=$(PERL_VERSION)
PKG_RELEASE:=$(if $(NATIVE_BOOTSTRAP_PERL),0,2)

PKG_SOURCE_URL:=https://www.cpan.org/src/5.0
PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_HASH:=3b855066b92491cb40e86affb1ca57d1a388aa43e51b91c7806a32c2f65f96c3

PKG_LICENSE:=GPL-1.0-or-later Artistic-1.0-Perl
PKG_LICENSE_FILES:=Copying Artistic README
PKG_MAINTAINER:=Marcel Denia <naoir@gmx.net>, Philip Prindeville <philipp@redfish-solutions.com>
PKG_CPE_ID:=cpe:/a:perl:perl

# Build settings
PKG_BUILD_DIR:=$(BUILD_DIR)/perl/$(PKG_NAME)-$(PKG_VERSION)
PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1
PKG_PREPARE_CONTENT_HASH:=1
# CPAN modules have their own recipes and are not interpreter sources.
PKG_PREPARE_EXCLUDE:=$(patsubst %/Makefile,%/*,$(wildcard $(CURDIR)/$(PKG_NAME)-*/Makefile))

include $(INCLUDE_DIR)/package.mk
include perlmod.mk

define Package/perl
  SUBMENU:=Perl
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=The Perl interpreter
  URL:=https://www.perl.org/
  DEPENDS:=@!arc $(if $(NATIVE_BOOTSTRAP_PERL),,+USE_GLIBC:libcrypt-compat +libgdbm)
endef

define Package/perl-dev
  SUBMENU:=Perl
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=The Perl interpreter (development headers)
  URL:=https://www.perl.org/
  DEPENDS:=+perl +libcrypt-compat-dev +libgdbm-dev
endef

define Package/perl/description
  Perl is a stable, cross platform programming language.
  It is used for mission critical projects in the public and private sectors
  and is widely used to program web applications of all needs.
endef

define Package/perl/config
	source "$(SOURCE)/Config.in"
endef

NATIVE_DEV_DEPENDS:=$(if $(NATIVE_BOOTSTRAP_PERL),,libcrypt-compat-dev libgdbm-dev)
NATIVE_PERL_NOEXTENSIONS:=DB_File NDBM_File ODBM_File $(if $(NATIVE_BOOTSTRAP_PERL),GDBM_File)

# Perl's distclean removes config.over on incremental reconfiguration.
define Build/Configure
	$(CP) ./files/native-config.over $(PKG_BUILD_DIR)/config.over
	$(NATIVE_PKG_RUN) --script ' \
		./Configure -des \
			-Dprefix=/usr \
			-Dvendorprefix=/usr \
			-Dprivlib=/usr/lib/perl5/$(PKG_VERSION) \
			-Darchlib=/usr/lib/perl5/$(PKG_VERSION) \
			-Duseshrplib \
			-Dusethreads \
			-Dman1dir=none \
			-Dman3dir=none \
			-Dcc=gcc \
			-Doptimize="$$$${CFLAGS:-}" \
			-Dccflags="$$$${CFLAGS:-}" \
			-Dldflags="$$$${LDFLAGS:-}" \
			-Dlddlflags="-shared $$$${LDFLAGS:-}" \
			-Dnoextensions="$(NATIVE_PERL_NOEXTENSIONS)" \
			$(if $(filter m1-host-tools,$(NATIVE_BOOTSTRAP_STAGE)),-Dlibs="-lpthread -ldl -lm -lc" -Dlibpth=/bootstrap/sysroot/usr/lib) \
			$(if $(NATIVE_BOOTSTRAP_PERL),-Ud_crypt) \
	'
endef

define Build/Compile
	$(call Build/Compile/Default,)
endef

define Build/Install
	$(call Build/Install/Default,install)
endef

define Package/perl/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/lib/perl5/$(PKG_VERSION)
	$(CP) $(PKG_INSTALL_DIR)/usr/bin/* $(1)/usr/bin/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/perl5/$(PKG_VERSION)/* $(1)/usr/lib/perl5/$(PKG_VERSION)/
	chmod -R u+w $(1)/usr/lib/perl5/$(PKG_VERSION)
	rm -f $(1)/usr/lib/perl5/$(PKG_VERSION)/CORE/*.h
endef

define Package/perl-dev/install
	$(INSTALL_DIR) $(1)/usr/lib/perl5/$(PKG_VERSION)/CORE
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/perl5/$(PKG_VERSION)/CORE/*.h $(1)/usr/lib/perl5/$(PKG_VERSION)/CORE/
endef

$(eval $(call BuildPackage,perl))
$(eval $(call BuildPackage,perl-dev))
