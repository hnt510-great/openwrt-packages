include $(TOPDIR)/rules.mk

PKG_NAME:=perl-time-moment
PKG_VERSION:=0.44
PKG_RELEASE:=1

PKG_SOURCE_NAME:=Time-Moment
PKG_SOURCE:=$(PKG_SOURCE_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://cpan.metacpan.org/authors/id/C/CH/CHANSEN
PKG_HASH:=64acfa042f634fcef8dadf55e7f42ba4eaab8aaeb7d5212eb89815a31f78f6fd
PKG_BUILD_DIR:=$(BUILD_DIR)/perl/$(PKG_SOURCE_NAME)-$(PKG_VERSION)

PKG_MAINTAINER:=Timothy Ace <openwrt@timothyace.com>
PKG_LICENSE:=GPL-1.0-or-later Artistic-1.0-Perl

include $(INCLUDE_DIR)/package.mk
include ../perlmod.mk

NATIVE_DEV_DEPENDS+=perl-dev

define Package/perl-time-moment
  SUBMENU:=Perl
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=Time::Moment Represents a date and time of day with an offset from UTC
  URL:=https://github.com/chansen/p5-time-moment
  DEPENDS:=perl
endef

define Build/Configure
        $(call perlmod/Configure,,)
endef

define Build/Compile
        $(call perlmod/Compile,,)
endef

define Package/perl-time-moment/install
        $(call perlmod/Install,$(1),Time auto/Time)
endef

$(eval $(call BuildPackage,perl-time-moment))
