#
# Copyright (C) 2006-2014 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=libpam
PKG_VERSION:=1.7.1
ifeq ($(NATIVE_BUILD),1)
  PKG_RELEASE:=12
else
  PKG_RELEASE:=7
endif

PKG_SOURCE:=Linux-PAM-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=https://github.com/linux-pam/linux-pam/releases/download/v$(PKG_VERSION)
PKG_HASH:=21dbcec6e01dd578f14789eac9024a18941e6f2702a05cf91b28c232eeb26ab0
PKG_BUILD_DIR:=$(BUILD_DIR)/Linux-PAM-$(PKG_VERSION)

PKG_MAINTAINER:=Nikos Mavrogiannopoulos <n.mavrogiannopoulos@gmail.com>
PKG_LICENSE:=BSD-3-Clause GPL-2.0-or-later
PKG_LICENSE_FILES:=COPYING Copyright libpamc/License
PKG_CPE_ID:=cpe:/a:linux-pam:linux-pam

ifneq ($(NATIVE_BUILD),1)
  PKG_FIXUP:=autoreconf
endif
PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/meson.mk

define Package/libpam
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=the Linux-PAM libraries and modules.
  URL:=https://github.com/linux-pam/linux-pam
  DEPENDS:= +USE_GLIBC:libcrypt-compat
endef

define Package/libpam/description
	The Linux-PAM Pluggable Authentication Modules.
endef

ifeq ($(NATIVE_BUILD),1)
NATIVE_DEV_DEPENDS:=libcrypt-compat-dev

define Package/libpam-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Linux-PAM development files
  URL:=https://github.com/linux-pam/linux-pam
  DEPENDS:=+libpam +libcrypt-compat-dev
endef

define Package/libpam-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/include/security $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libpam*.so $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/*.pc $(1)/usr/lib/pkgconfig/
endef
endif

# systemd depends on libpam; do not auto-detect logind from staging.
MESON_ARGS += \
	-Dpamlocking=true \
	-Daudit=disabled \
	-Ddocs=disabled \
	-Deconf=disabled \
	-Delogind=disabled \
	-Dlckpwdf=false \
	-Dlogind=disabled \
	-Dnis=disabled \
	-Dselinux=disabled \
	-Dmailspool=disabled \
	-Ddb=db \
	-Dxauth=disabled

define Build/InstallDev
	$(INSTALL_DIR) $(1)/usr/include
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/include/* $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/* $(1)/usr/lib/
endef

define Package/libpam/install
	$(INSTALL_DIR) $(1)/etc $(1)/etc/pam.d
	$(INSTALL_DIR) $(1)/usr/lib $(1)/usr/lib/security $(1)/usr/lib/security/pam_filter
	$(INSTALL_DIR) $(1)/usr/sbin
	$(CP) $(PKG_INSTALL_DIR)/etc/* $(1)/etc/
	$(CP) ./files/* $(1)/etc/
ifeq ($(NATIVE_BUILD),1)
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/*.so.* $(1)/usr/lib/
else
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/*.so* $(1)/usr/lib/
endif
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/security/*.so* $(1)/usr/lib/security/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/security/pam_filter/* $(1)/usr/lib/security/pam_filter/
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/sbin/* $(1)/usr/sbin/
	chmod 4755 $(1)/usr/sbin/unix_chkpwd
ifneq ($(NATIVE_BUILD),1)
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/*.pc $(1)/usr/lib/pkgconfig/
endif
endef

$(eval $(call BuildPackage,libpam))
ifeq ($(NATIVE_BUILD),1)
$(eval $(call BuildPackage,libpam-dev))
endif
