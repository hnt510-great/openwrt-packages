include $(TOPDIR)/rules.mk

PKG_NAME:=perl-extutils-cchecker
PKG_VERSION:=0.12
PKG_RELEASE:=1

METACPAN_NAME:=ExtUtils-CChecker
METACPAN_AUTHOR:=PEVANS
PKG_HASH:=8b87d145337dec1ee754d30871d0b105c180ad4c92c7dc0c7fadd76cec8c57d3
PKG_LICENSE:=GPL-1.0-or-later Artistic-1.0-Perl
PKG_LICENSE_FILES:=LICENSE

PERL_BACKEND:=Module::Build
include ../metacpan.mk
include $(INCLUDE_DIR)/package.mk
include ../perlmod.mk

define Package/perl-extutils-cchecker
  SUBMENU:=Perl
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=Check for C headers, functions and libraries
  URL:=https://metacpan.org/dist/ExtUtils-CChecker
  DEPENDS:=+perl
endef

define Build/Configure
	$(call perlmod/Configure)
endef

define Build/Compile
	$(call perlmod/Compile)
endef

define Package/perl-extutils-cchecker/install
	$(call perlmod/Install/NoStrip,$(1),ExtUtils)
endef

$(eval $(call BuildPackage,perl-extutils-cchecker))
