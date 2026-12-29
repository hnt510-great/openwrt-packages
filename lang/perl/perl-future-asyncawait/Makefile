include $(TOPDIR)/rules.mk

PKG_NAME:=perl-future-asyncawait
PKG_VERSION:=0.70
PKG_RELEASE:=2

PKG_SOURCE_NAME:=Future-AsyncAwait
PKG_SOURCE_URL:=https://cpan.metacpan.org/authors/id/P/PE/PEVANS
PKG_SOURCE:=$(PKG_SOURCE_NAME)-$(PKG_VERSION).tar.gz
PKG_HASH:=842899049c977fb2326a8096926441e57beca912bb2b4918d5ce090df4d4a6b7
PKG_BUILD_DIR:=$(BUILD_DIR)/perl/$(PKG_SOURCE_NAME)-$(PKG_VERSION)

PKG_MAINTAINER:=Jens Wagner <jens@wagner2013.de>
PKG_LICENSE:=GPL-1.0-or-later Artistic-1.0-Perl
PKG_LICENSE_FILES:=LICENSE

include $(INCLUDE_DIR)/package.mk
PERL_BACKEND:=Module::Build
include ../perlmod.mk

NATIVE_DEV_DEPENDS+=perl-dev perl-xs-parse-keyword-dev perl-xs-parse-sublike-dev
NATIVE_TOOL_DEPENDS+=perl-future

define Package/perl-future-asyncawait
  SUBMENU:=Perl
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=Deferred subroutine syntax for futures in Perl
  URL:=https://metacpan.org/pod/Future::AsyncAwait
  DEPENDS:=perl +perl-file-sharedir +perl-future +perl-xs-parse-keyword +perl-xs-parse-sublike
endef

define Package/perl-future-asyncawait/description
  This module provides syntax for deferring and resuming subroutines while
  waiting for Futures to complete.
  The new syntax takes the form of two new keywords, async and await.
endef

define Build/Configure
	$(call perlmod/Configure,,)
endef

define Build/Compile
	$(call perlmod/Compile,,)
endef

define Package/perl-future-asyncawait/install
	$(call perlmod/Install,$(1),Future Test auto/Future auto/share/module/Future-AsyncAwait)
endef

$(eval $(call BuildPackage,perl-future-asyncawait))
