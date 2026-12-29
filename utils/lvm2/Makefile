#
# Copyright (C) 2009-2010 Stefan Monnier
# Copyright (C) 2011-2018 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v3+.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=LVM2
PKG_VERSION:=2.03.44
PKG_VERSION_DM:=1.02.218
PKG_RELEASE:=3

PKG_SOURCE:=$(PKG_NAME).$(PKG_VERSION).tgz
PKG_SOURCE_URL:=https://sourceware.org/pub/lvm2 \
                https://www.mirrorservice.org/sites/sourceware.org/pub/lvm2

PKG_HASH:=42f829927d2d459f5733fcdb38a5bf2455a8b84072193092450a9c69d6596eca
PKG_BUILD_DIR:=$(BUILD_DIR)/lvm2-$(BUILD_VARIANT)/$(PKG_NAME).$(PKG_VERSION)

PKG_MAINTAINER:=Daniel Golle <daniel@makrotopia.org>
PKG_LICENSE:=GPL-2.0 LGPL-2.1
PKG_LICENSE_FILES:=COPYING COPYING.lib
PKG_CPE_ID:=cpe:/a:heinz_mauelshagen:lvm2

PKG_BUILD_PARALLEL:=1

NATIVE_DEV_DEPENDS += libaio-dev util-linux-dev
NATIVE_DEV_DEPENDS/selinux += libselinux-dev
PKG_INSTALL:=1

include $(INCLUDE_DIR)/package.mk

define Package/libdevmapper/Default
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=The Linux Kernel Device Mapper userspace library
  URL:=https://sourceware.org/dm/
  VERSION:=$(PKG_VERSION_DM)
  DEPENDS:=+kmod-dm +libpthread +libuuid +librt +libblkid
endef


define Package/libdevmapper
  $(call Package/libdevmapper/Default)
  VARIANT := normal
  DEFAULT_VARIANT:=1
  CONFLICTS:=libdevmapper-selinux
endef

define Package/libdevmapper-selinux
  $(call Package/libdevmapper/Default)
  VARIANT := selinux
  DEPENDS += +libselinux
  PROVIDES := libdevmapper
endef

define Package/libdevmapper/description
 The device-mapper is a component of the 2.6 linux kernel that supports logical
 volume management. It is required by LVM2 and EVMS.
endef

define Package/libdevmapper-selinux/description
$(call Package/libdevmapper/description)
 This variant supports SELinux

endef

define Package/lvm2/default
  SECTION:=utils
  CATEGORY:=Utilities
  SUBMENU:=Disc
  TITLE:=The Linux Logical Volume Manager
  URL:=https://sourceware.org/lvm2/
  DEPENDS:=+libaio
endef

define Package/lvm2
  $(call Package/lvm2/default)
  VARIANT := normal
  DEPENDS += +libdevmapper
  DEFAULT_VARIANT:=1
  CONFLICTS:=lvm2-selinux
endef

define Package/lvm2-selinux
  $(call Package/lvm2/default)
  VARIANT := selinux
  DEPENDS += +libdevmapper-selinux
  PROVIDES := lvm2
endef

define Package/lvm2/description
 LVM2 refers to a new userspace toolset that provide logical volume management
 facilities on linux. It is reasonably backwards-compatible with the original
 LVM toolset.
endef

define Package/lvm2-selinux/description
$(call Package/lvm2/description)
 This variant supports SELinux

endef


NATIVE_CONFIGURE_ARGS += \
	--disable-o_direct \
	--with-default-pid-dir=/var/run \
	--with-default-dm-run-dir=/var/run \
	--with-default-run-dir=/var/run/lvm \
	--with-default-locking-dir=/var/lock/lvm \
	--without-libnvme \
	--without-liburing \
	--disable-readline \
	--disable-libedit \
	--$(if $(findstring selinux,$(BUILD_VARIANT)),en,dis)able-selinux

NATIVE_EXTRA_CFLAGS += $(FPIC)

define Package/libdevmapper/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libdevmapper.so.* $(1)/usr/lib
endef

Package/libdevmapper-selinux/install = $(Package/libdevmapper/install)

define Package/lvm2/install
	$(INSTALL_DIR) $(1)/sbin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/sbin/lvm $(1)/sbin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/sbin/dmsetup $(1)/sbin
	$(INSTALL_DIR) $(1)/etc/lvm
	$(SED) '/^[[:space:]]*\(#\|$$$$\)/d; /cache_dir/s@.*@	cache_dir = "/tmp/lvm/cache"@' $(PKG_INSTALL_DIR)/etc/lvm/lvm.conf
	$(INSTALL_CONF) $(PKG_INSTALL_DIR)/etc/lvm/lvm.conf $(1)/etc/lvm/
	$(INSTALL_CONF) $(PKG_INSTALL_DIR)/etc/lvm/lvmlocal.conf $(1)/etc/lvm/
	$(INSTALL_DIR) $(1)/etc/lvm/profile
	$(INSTALL_CONF) $(PKG_INSTALL_DIR)/etc/lvm/profile/* $(1)/etc/lvm/profile/
	$(INSTALL_DIR) $(1)/lib/preinit
	$(INSTALL_DATA) ./files/lvm2.preinit $(1)/lib/preinit/80_lvm2
	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./files/lvm2.init $(1)/etc/init.d/lvm2
	$(INSTALL_DIR) $(1)/etc/hotplug.d/block
	$(INSTALL_DATA) ./files/lvm2.hotplug $(1)/etc/hotplug.d/block/20-lvm2
	$(FIND) $(PKG_INSTALL_DIR)/usr/sbin/ -type l -print0 | xargs -0 -r $(CP) -a -t $(1)/sbin/
endef

Package/lvm2-selinux/install = $(Package/lvm2/install)

define Package/lvm2/conffiles
/etc/lvm/lvm.conf
endef

Package/lvm2-selinux/conffiles = $(Package/lvm2/conffiles)

$(eval $(call BuildPackage,libdevmapper))
$(eval $(call BuildPackage,libdevmapper-selinux))
$(eval $(call BuildPackage,lvm2))
$(eval $(call BuildPackage,lvm2-selinux))

define Package/libdevmapper-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Development files for libdevmapper (normal)
  VARIANT:=normal
  DEFAULT_VARIANT:=1
  DEPENDS:=+libdevmapper +util-linux-dev
  CONFLICTS:=libdevmapper-selinux-dev
endef

define Package/libdevmapper-selinux-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Development files for libdevmapper (selinux)
  VARIANT:=selinux
  DEPENDS:=+libdevmapper-selinux +util-linux-dev +libselinux-dev
  CONFLICTS:=libdevmapper-dev
endef

define Package/libdevmapper/install-dev
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/libdevmapper.h $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libdevmapper.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/devmapper.pc $(1)/usr/lib/pkgconfig/
endef

Package/libdevmapper-dev/install = $(Package/libdevmapper/install-dev)
Package/libdevmapper-selinux-dev/install = $(Package/libdevmapper/install-dev)

$(eval $(call BuildPackage,libdevmapper-dev))
$(eval $(call BuildPackage,libdevmapper-selinux-dev))
