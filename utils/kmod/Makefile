#
# Copyright (C) 2015 Jeff Waugh
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=kmod
PKG_VERSION:=34.3
ifeq ($(NATIVE_BUILD),1)
  PKG_RELEASE:=3
else
  PKG_RELEASE:=1
endif

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=@KERNEL/linux/utils/kernel/kmod
PKG_HASH:=985554de49c21a58abd68c6cda2251384e1e5bb08b3b14c7f02b51f4c90c2958

PKG_MAINTAINER:=Jeff Waugh <jdub@bethesignal.org>
PKG_LICENSE:=LGPL-2.1-or-later
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:kernel:kmod

PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/meson.mk

define Package/kmod/Default
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=Linux kernel module handling
  URL:=https://www.kernel.org/pub/linux/utils/kernel/kmod/
ifeq ($(NATIVE_BUILD),1)
  DEPENDS:=+zlib +liblzma +libzstd
else
  DEPENDS:=+zlib
endif
endef


define Package/kmod
$(call Package/kmod/Default)
  TITLE+= (tools)
  ALTERNATIVES:=\
    200:/sbin/depmod:/sbin/kmod \
    200:/sbin/insmod:/sbin/kmod \
    200:/sbin/lsmod:/sbin/kmod \
    200:/sbin/modinfo:/sbin/kmod \
    200:/sbin/modprobe:/sbin/kmod \
    200:/sbin/rmmod:/sbin/kmod
endef

define Package/kmod/description
Linux kernel module handling
 kmod is a set of tools to handle common tasks with Linux kernel modules like
 insert, remove, list, check properties, resolve dependencies and aliases.
endef

define Package/kmod/install
	$(INSTALL_DIR) $(1)/sbin
	$(CP) $(PKG_INSTALL_DIR)/usr/bin/kmod $(1)/sbin
endef


define Package/libkmod
$(call Package/kmod/Default)
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE+= (library)
endef

ifeq ($(NATIVE_BUILD),1)
NATIVE_DEV_DEPENDS:=zlib-dev liblzma-dev libzstd-dev

MESON_ARGS += \
	-Dmanpages=false \
	-Dopenssl=disabled \
	-Dzlib=enabled \
	-Dxz=enabled \
	-Dzstd=enabled

define Package/libkmod-dev
$(call Package/kmod/Default)
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE+= (development files)
  DEPENDS:=+libkmod +zlib-dev +liblzma-dev +libzstd-dev
endef

define Package/libkmod-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/include/* $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libkmod.so $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libkmod.pc $(1)/usr/lib/pkgconfig/
endef
else
MESON_ARGS += \
	-Dmanpages=false \
	-Dopenssl=disabled \
	-Dxz=disabled \
	-Dzstd=disabled
endif

define Package/libkmod/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libkmod.so.* $(1)/usr/lib/
endef


define Build/InstallDev
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include $(1)/usr/

	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libkmod.so* $(1)/usr/lib/

	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libkmod.pc $(1)/usr/lib/pkgconfig/
	$(SED) 's,/usr/include,$$$${prefix}/include,g' $(1)/usr/lib/pkgconfig/libkmod.pc
	$(SED) 's,/usr/lib,$$$${exec_prefix}/lib,g' $(1)/usr/lib/pkgconfig/libkmod.pc
endef


$(eval $(call BuildPackage,kmod))
$(eval $(call BuildPackage,libkmod))
ifeq ($(NATIVE_BUILD),1)
$(eval $(call BuildPackage,libkmod-dev))
endif
