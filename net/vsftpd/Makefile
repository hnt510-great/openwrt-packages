#
# Copyright (C) 2006-2015 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=vsftpd
PKG_VERSION:=3.0.5
PKG_RELEASE:=10

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://security.appspot.com/downloads/
PKG_HASH:=26b602ae454b0ba6d99ef44a09b6b9e0dfa7f67228106736df1f278c70bc91d3

PKG_MAINTAINER:=Cezary Jackiewicz <cezary@eko.one.pl>
PKG_LICENSE:=GPL-2.0-only
PKG_LICENSE_FILES:=COPYING COPYRIGHT LICENSE
PKG_CPE_ID:=cpe:/a:vsftpd_project:vsftpd

NATIVE_DEV_DEPENDS:=libcrypt-compat-dev
NATIVE_DEV_DEPENDS/tls:=libopenssl-dev

include $(INCLUDE_DIR)/package.mk

define Package/vsftpd/Default
  SUBMENU:=File Transfer
  SECTION:=net
  CATEGORY:=Network
  TITLE:=Fast and secure FTP server
  URL:=https://security.appspot.com/vsftpd.html
  DEPENDS+=+USE_GLIBC:libcrypt-compat
endef


define Package/vsftpd
$(call Package/vsftpd/Default)
  VARIANT:=notls
  TITLE+= (no TLS)
endef

define Package/vsftpd-tls
$(call Package/vsftpd/Default)
  VARIANT:=tls
  CONFLICTS:=vsftpd
  TITLE+= (TLS)
  DEPENDS+=+libopenssl
endef

define Package/vsftpd/conffiles
/etc/vsftpd.conf
/etc/vsftpd
/etc/config/vsftpd
endef

Package/vsftpd-tls/conffiles=$(Package/vsftpd/conffiles)

NATIVE_EXTRA_CFLAGS+=-D_GNU_SOURCE -include fcntl.h
NATIVE_MAKE_FLAGS:=LIBS="-lcrypt $(if $(filter tls,$(BUILD_VARIANT)),-lssl -lcrypto)"

define Build/Compile
	$(if $(filter tls,$(BUILD_VARIANT)),$(SED) 's/#undef VSF_BUILD_SSL/#define VSF_BUILD_SSL/' $(PKG_BUILD_DIR)/builddefs.h)
	$(NATIVE_PKG_RUN) --script 'exec make -j$(NATIVE_PKG_JOBS) CFLAGS="$$$$CFLAGS" $(NATIVE_MAKE_FLAGS) vsftpd'
endef

define Package/vsftpd/install
	$(INSTALL_DIR) $(1)/usr/sbin
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/$(PKG_NAME) $(1)/usr/sbin/
	$(INSTALL_DIR) $(1)/etc
	$(INSTALL_CONF) ./files/$(PKG_NAME).conf $(1)/etc/$(PKG_NAME).conf
	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./files/$(PKG_NAME).init $(1)/etc/init.d/$(PKG_NAME)
	$(INSTALL_DIR) $(1)/etc/config
	$(INSTALL_CONF) ./files/$(PKG_NAME).uci $(1)/etc/config/$(PKG_NAME)
	$(INSTALL_DIR) $(1)/etc/vsftpd
endef

Package/vsftpd-tls/install=$(Package/vsftpd/install)

$(eval $(call BuildPackage,vsftpd))
$(eval $(call BuildPackage,vsftpd-tls))
