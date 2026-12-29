include $(TOPDIR)/rules.mk

PKG_NAME:=perl-netaddr-ip
PKG_VERSION:=4.079
PKG_RELEASE:=1

PKG_SOURCE_NAME:=NetAddr-IP
PKG_SOURCE_URL:=https://www.cpan.org/authors/id/M/MI/MIKER/
PKG_SOURCE:=$(PKG_SOURCE_NAME)-$(PKG_VERSION).tar.gz
PKG_HASH:=ec5a82dfb7028bcd28bb3d569f95d87dd4166cc19867f2184ed3a59f6d6ca0e7

PKG_LICENSE:=GPL-2.0-or-later Artistic-1.0-Perl
PKG_LICENSE_FILES:=Copying
PKG_MAINTAINER:=Daniel Golle <daniel@makrotopia.org>

PKG_BUILD_DIR:=$(BUILD_DIR)/perl/NetAddr-IP-$(PKG_VERSION)

NATIVE_DEV_DEPENDS:=perl-dev

include $(INCLUDE_DIR)/package.mk
include ../perlmod.mk

define Package/perl-netaddr-ip
  SUBMENU:=Perl
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=NetAddr::IP - Manages IPv4 and IPv6 addresses and subnets
  URL:=https://metacpan.org/dist/NetAddr-IP/
  DEPENDS:=perl
endef

define Build/Configure
	$(call perlmod/Configure,,)
endef

define Build/Compile
	$(call perlmod/Compile,,)
endef

define Package/perl-netaddr-ip/install
	$(call perlmod/Install,$(1),NetAddr auto/NetAddr)
endef

$(eval $(call BuildPackage,perl-netaddr-ip))
