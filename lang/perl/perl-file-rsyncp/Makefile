# Copyright (C) 2018 OpenWrt

include $(TOPDIR)/rules.mk

PKG_NAME:=perl-file-rsyncp
PKG_VERSION:=0.76
PKG_RELEASE:=1

PKG_SOURCE:=File-RsyncP-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://www.cpan.org/authors/id/C/CB/CBARRATT/
PKG_HASH:=1b23d3d4c08b9dd3eadfc6a3f38dfd21b72669f0052e7ad18e53350ef47c9e16
PKG_BUILD_DIR:=$(BUILD_DIR)/perl/File-RsyncP-$(PKG_VERSION)

PKG_MAINTAINER:=Carsten Wolff <carsten@wolffcarsten.de>
PKG_LICENSE:=GPL-2.0-or-later
PKG_LICENSE_FILES:=LICENSE README

include $(INCLUDE_DIR)/package.mk
include ../perlmod.mk

NATIVE_DEV_DEPENDS+=perl-dev

define Package/perl-file-rsyncp
  SUBMENU:=Perl
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=Perl Rsync client
  URL:=https://metacpan.org/dist/File-RsyncP/
  DEPENDS:=perl
endef

define Build/Configure
	$(call perlmod/Configure,,)
	$(call perlmod/Configure,,,$(PKG_BUILD_DIR)/Digest)
	$(call perlmod/Configure,,,$(PKG_BUILD_DIR)/FileList)
	$(NATIVE_PKG_RUN) --chdir /work/src/FileList -- ./configure $(NATIVE_CONFIGURE_ARGS)
endef

define Build/Compile
	$(NATIVE_PKG_RUN) -- /usr/bin/make -C /work/src/Digest
	$(NATIVE_PKG_RUN) -- /usr/bin/make -C /work/src/FileList
	$(NATIVE_PKG_RUN) -- /usr/bin/make -C /work/src
endef

define Package/perl-file-rsyncp/install
	$(INSTALL_DIR) $(strip $(1))$(PERL_SITELIB)/File/RsyncP
	$(INSTALL_DIR) $(strip $(1))$(PERL_SITELIB)/auto/File/RsyncP/Digest
	$(INSTALL_DIR) $(strip $(1))$(PERL_SITELIB)/auto/File/RsyncP/FileList
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/lib/File/RsyncP.pm $(strip $(1))$(PERL_SITELIB)/File
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/lib/File/RsyncP/FileIO.pm $(strip $(1))$(PERL_SITELIB)/File/RsyncP
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/Digest/Digest.pm $(strip $(1))$(PERL_SITELIB)/File/RsyncP
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/FileList/FileList.pm $(strip $(1))$(PERL_SITELIB)/File/RsyncP
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/Digest/blib/lib/auto/File/RsyncP/Digest/autosplit.ix $(strip $(1))$(PERL_SITELIB)/auto/File/RsyncP/Digest
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/Digest/blib/arch/auto/File/RsyncP/Digest/Digest.so $(strip $(1))$(PERL_SITELIB)/auto/File/RsyncP/Digest
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/FileList/blib/lib/auto/File/RsyncP/FileList/autosplit.ix $(strip $(1))$(PERL_SITELIB)/auto/File/RsyncP/FileList
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/FileList/blib/arch/auto/File/RsyncP/FileList/FileList.so $(strip $(1))$(PERL_SITELIB)/auto/File/RsyncP/FileList
endef

$(eval $(call BuildPackage,perl-file-rsyncp))
