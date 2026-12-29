#
# Copyright (C) 2007-2012 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=cifs-utils
PKG_VERSION:=7.9
PKG_RELEASE:=2

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.bz2
PKG_SOURCE_URL:=https://download.samba.org/pub/linux-cifs/cifs-utils/
PKG_HASH:=9f3750f402520b15c2c8eb52fd485df6ea77e5e66fe5e39ce8ac4386c32c0296

PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>
PKG_LICENSE:=GPL-3.0-or-later
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:samba:cifs-utils

PKG_FIXUP:=autoreconf
PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1
PKG_BUILD_FLAGS:=lto

NATIVE_DEV_DEPENDS:=libtalloc-dev

include $(INCLUDE_DIR)/package.mk

define Package/cifsmount
  SECTION:=net
  CATEGORY:=Network
  SUBMENU:=Filesystem
  DEPENDS:=+kmod-fs-cifs +libtalloc
  TITLE:=CIFS mount
  URL:=https://wiki.samba.org/index.php/LinuxCIFS_utils
endef

define Package/smbinfo
  SECTION:=net
  CATEGORY:=Network
  DEPENDS:=+kmod-fs-cifs +libtalloc +python3
  TITLE:=SMB info
  URL:=https://wiki.samba.org/index.php/LinuxCIFS_utils
endef

NATIVE_CONFIGURE_ARGS += \
	--disable-cifsupcall \
	--disable-cifscreds \
	--disable-cifsidmap \
	--disable-cifsacl \
	--disable-pam \
	--disable-pie \
	--disable-relro \
	--disable-systemd \
	--disable-man \
	--without-libcap

NATIVE_EXTRA_CFLAGS += -fPIC -ffunction-sections
NATIVE_EXTRA_LDFLAGS += -Wl,--gc-sections,--as-needed

define Package/cifs-utils-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=cifs-utils development files
endef

define Package/cifs-utils-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/include/cifsidmap.h $(1)/usr/include/
endef

define Package/cifsmount/install
	$(INSTALL_DIR) $(1)/sbin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/sbin/mount.cifs $(1)/sbin/
	$(LN) mount.cifs $(1)/sbin/mount.smb3
endef

define Package/smbinfo/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/smbinfo $(1)/usr/bin/
endef

$(eval $(call BuildPackage,cifsmount))
$(eval $(call BuildPackage,smbinfo))
$(eval $(call BuildPackage,cifs-utils-dev))
