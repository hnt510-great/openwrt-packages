include $(TOPDIR)/rules.mk

PKG_NAME:=perl-module-build
PKG_VERSION:=0.4234
PKG_RELEASE:=1

METACPAN_NAME:=Module-Build
METACPAN_AUTHOR:=LEONT
PKG_HASH:=66aeac6127418be5e471ead3744648c766bd01482825c5b66652675f2bc86a8f
PKG_LICENSE:=GPL-1.0-or-later Artistic-1.0-Perl
PKG_LICENSE_FILES:=LICENSE

PERL_BACKEND:=Module::Build
include ../metacpan.mk
include $(INCLUDE_DIR)/package.mk
include ../perlmod.mk

define Package/perl-module-build
  SUBMENU:=Perl
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=Build and install Perl modules
  URL:=https://metacpan.org/dist/Module-Build
  DEPENDS:=+perl
endef

define Build/Configure
	$(call perlmod/Configure)
endef

define Build/Compile
	$(call perlmod/Compile)
endef

define Package/perl-module-build/install
	$(call perlmod/Install/NoStrip,$(1),Module)
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/config_data $(1)/usr/bin/
endef

$(eval $(call BuildPackage,perl-module-build))
