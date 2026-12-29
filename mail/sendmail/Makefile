#
# Copyright (C) 2017 Val Kulkov <val.kulkov@gmail.com>
#
# This is free software, licensed under the GNU General Public License v3.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=sendmail
PKG_VERSION:=8.18.2
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME).$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://ftp.sendmail.org
PKG_HASH:=1a085faa8ace52cffde2f5e9bc611bdb5f81481caaabf46f0437b719ca089d2f
PKG_MAINTAINER:=W. Michael Petullo <mike@flyn.org>

PKG_LICENSE:=Sendmail
PKG_LICENSE_FILES:=LICENSE
PKG_CPE_ID:=cpe:/a:sendmail:sendmail

PKG_INSTALL:=1
NATIVE_DEV_DEPENDS += libopenssl-dev

include $(INCLUDE_DIR)/package.mk

# This recipe exports the Mail Filter API only.
define Package/libmilter-sendmail
  SECTION:=libs
  CATEGORY:=Libraries
  DEPENDS:=+libpthread
  TITLE:=The sendmail Mail Filter API (Milter) library
  URL:=http://sendmail.org/
endef

define Package/libmilter-sendmail/description
  The sendmail Mail Filter API (Milter) is designed to allow third-party
programs access to mail messages as they are being processed in order to
filter meta-information and content.
endef

define Build/Prepare
	$(Build/Prepare/Default)
	$(CP) files/lm_getver.c $(PKG_BUILD_DIR)/libmilter/
	$(CP) files/site.config.m4 $(PKG_BUILD_DIR)/devtools/Site/
	$(CP) files/sharedlibrary.m4 $(PKG_BUILD_DIR)/devtools/M4/UNIX/
endef

define Build/Compile
	$(call Build/Compile/Default,-C libmilter all)
endef

define Build/Install
	$(call Build/Install/Default,-C libmilter install)
endef

define Package/libmilter-sendmail/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libmilter.so.* $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libmilter-sendmail))

define Package/libmilter-sendmail-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libmilter-sendmail
  DEPENDS:=+libmilter-sendmail
endef

define Package/libmilter-sendmail-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/libmilter $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libmilter.so $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libmilter-sendmail-dev))
