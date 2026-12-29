#
# Copyright (C) 2017 Banglang Huang
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/kernel.mk

PKG_NAME:=libpfring
PKG_VERSION:=9.4.0
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/ntop/PF_RING/tar.gz/$(PKG_VERSION)?
PKG_HASH:=e408ef790ce79ed766e2c3248f0737d6600c9cb6f72b520164bb30c7fe62718e
PKG_BUILD_DIR:=$(BUILD_DIR)/PF_RING-$(PKG_VERSION)

PKG_BUILD_PARALLEL:=1
ifeq ($(NATIVE_USERSPACE_BUILD),1)
  PKG_INSTALL:=1
  NATIVE_DEV_DEPENDS += libpcap-dev libnl-dev
endif

include $(INCLUDE_DIR)/package.mk

define Package/libpfring
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=Library for PR_RING (package process framework)
  URL:=https://github.com/ntop/pf_ring
  DEPENDS:=+kmod-pf-ring +libpcap +libpthread +libnl-core +libnl-genl
  LICENSE:=LGPL-2.1-or-later
  LICENSE_FILES:=LICENSE
endef

define Package/libpfring/description
  PF_RING is a high speed packet capture library that turns a commodity PC into an efficient and cheap
  network measurement box suitable for both packet and active traffic analysis and manipulation.
  Moreover, PF_RING opens totally new markets as it enables the creation of efficient application such as
  traffic balancers or packet filters in a matter of lines of codes.
endef

define KernelPackage/pf-ring
  SUBMENU:=Network Support
  TITLE:=PF_RING Kernel driver
  FILES:=$(PKG_BUILD_DIR)/kernel/pf_ring.ko
  AUTOLOAD:=$(call AutoLoad,90,pf_ring,1)
  LICENSE:=GPL-2.0-or-later
endef

define KernelPackage/pf-ring/description
  Kernel module for libpf-ring package
endef

ifeq ($(NATIVE_USERSPACE_BUILD),1)
  NATIVE_MAKE_FLAGS += -C userland/lib
  NATIVE_MAKE_INSTALL_FLAGS += $(NATIVE_MAKE_FLAGS)

  define Build/Configure
	$(NATIVE_PKG_RUN) --chdir /work/src/userland -- ./configure $(NATIVE_CONFIGURE_ARGS)
  endef
else
  define Build/Configure
  endef

  define Build/Compile
	+$(KERNEL_MAKE) M="$(PKG_BUILD_DIR)/kernel" CFLAGS_MODULE="-I/work/module/kernel" modules
  endef
endif

define Package/libpfring/install
	$(INSTALL_DIR) $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libpfring*.so.* $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libpfring))
$(eval $(call KernelPackage,pf-ring))

define Package/libpfring-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libpfring
  DEPENDS:=+libpfring +libpcap-dev +libnl-dev
endef

define Package/libpfring-dev/install
	$(INSTALL_DIR) $(1)/usr/include/linux $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/include/* $(1)/usr/include/
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/kernel/linux/pf_ring.h $(1)/usr/include/linux/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libpfring*.so $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libpfring.a $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libpfring-dev))
