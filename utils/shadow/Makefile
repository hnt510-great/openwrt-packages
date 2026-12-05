#
# Copyright (C) 2008-2015 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=shadow
PKG_VERSION:=4.20.2
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=https://github.com/shadow-maint/shadow/releases/download/$(PKG_VERSION)
PKG_HASH:=b89f432b75ae55a2d852b446d0365484795fdf533ab97d550e325fa15594a224

PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>
PKG_LICENSE:=BSD-3-Clause
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:debian:shadow

PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/package.mk

NATIVE_DEV_DEPENDS:=libcrypt-compat-dev

NATIVE_CONFIGURE_ARGS += \
	--without-audit \
	--without-libpam \
	--without-selinux \
	--without-acl \
	--without-attr \
	--without-tcb \
	--without-nscd \
	--without-sssd \
	--without-libbsd \
	--disable-logind \
	--enable-subordinate-ids \
	--disable-shared \
	--enable-static \
	--with-bcrypt

SHADOW_BIN_UTILS := \
	chage chpasswd gpasswd newgidmap newuidmap su

SHADOW_SBIN_UTILS := \
	groupadd groupdel groupmod grpck nologin pwck useradd userdel usermod

define Package/shadow
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=Shadow password and user management utilities
  URL:=https://github.com/shadow-maint/shadow
  DEPENDS:=+libcrypt-compat
  ALTERNATIVES:=300:/usr/bin/passwd:/usr/libexec/passwd-shadow
endef

define Package/shadow/description
  Standard shadow user, group, password, and subordinate ID management
  utilities configured for bcrypt password hashing.
endef

define Package/shadow/conffiles
/etc/login.defs
endef

define Package/shadow/install
	$(INSTALL_DIR) $(1)/etc $(1)/usr/bin $(1)/usr/libexec $(1)/usr/sbin
	$(INSTALL_CONF) $(PKG_INSTALL_DIR)/etc/login.defs $(1)/etc/
	$(SED) 's,SU_NAME,#SU_NAME,g' $(1)/etc/login.defs
	$(SED) 's,#ENCRYPT_METHOD SHA512,ENCRYPT_METHOD BCRYPT,g' $(1)/etc/login.defs
	$(CP) $(PKG_INSTALL_DIR)/usr/bin/passwd $(1)/usr/libexec/passwd-shadow
	chmod 4755 $(1)/usr/libexec/passwd-shadow
	for util in $(SHADOW_BIN_UTILS); do \
		if [ -x "$(PKG_INSTALL_DIR)/usr/bin/$$$$util" ]; then \
			$(CP) "$(PKG_INSTALL_DIR)/usr/bin/$$$$util" $(1)/usr/bin/; \
		elif [ -x "$(PKG_INSTALL_DIR)/bin/$$$$util" ]; then \
			$(CP) "$(PKG_INSTALL_DIR)/bin/$$$$util" $(1)/usr/bin/; \
		else \
			$(CP) "$(PKG_INSTALL_DIR)/usr/sbin/$$$$util" $(1)/usr/sbin/; \
		fi; \
	done
	for util in $(SHADOW_SBIN_UTILS); do \
		if [ -x "$(PKG_INSTALL_DIR)/usr/sbin/$$$$util" ]; then \
			$(CP) "$(PKG_INSTALL_DIR)/usr/sbin/$$$$util" $(1)/usr/sbin/; \
		elif [ -x "$(PKG_INSTALL_DIR)/sbin/$$$$util" ]; then \
			$(CP) "$(PKG_INSTALL_DIR)/sbin/$$$$util" $(1)/usr/sbin/; \
		else \
			$(CP) "$(PKG_INSTALL_DIR)/usr/bin/$$$$util" $(1)/usr/bin/; \
		fi; \
	done
	chmod 4755 $(1)/usr/bin/newuidmap $(1)/usr/bin/newgidmap
endef

$(eval $(call BuildPackage,shadow))
