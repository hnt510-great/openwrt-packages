#
# Copyright (C) 2016-2017 Dan Luedtke <mail@danrl.com>
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.

include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/kernel.mk

PKG_NAME:=jool
PKG_VERSION:=4.1.15
PKG_RELEASE:=3

PKG_LICENSE:=GPL-2.0-only
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:jool:jool

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://github.com/NICMx/Jool.git
PKG_SOURCE_VERSION:=01ffe8a6fa33e1c2ad79a3fdbc4300cbb0c32c38
PKG_MIRROR_HASH:=c29cd2434d97be166500cd6fedfd497116b51556961a5e8f2e06c54d000924cc

PKG_BUILD_PARALLEL:=1
PKG_FLAGS:=nonshared

ifeq ($(NATIVE_USERSPACE_BUILD),1)
  PKG_BUILD_DIR:=$(BUILD_DIR)/$(PKG_NAME)-$(PKG_VERSION)
  PKG_FIXUP:=autoreconf
  PKG_AUTOMAKE_PATHS:=src/usr
  NATIVE_DEV_DEPENDS:=libnl-dev
else
  PKG_BUILD_DIR=$(KERNEL_BUILD_DIR)/$(PKG_SOURCE_SUBDIR)
endif

PKG_CONFIG_DEPENDS += CONFIG_NATIVE_AMD64_KERNEL

PKG_EXTMOD_SUBDIRS:=src/mod/common src/mod/nat64 src/mod/siit
include $(INCLUDE_DIR)/package.mk

ifeq ($(NATIVE_USERSPACE_BUILD),1)
NATIVE_MAKE_FLAGS += -C src/usr

define Build/Configure
	$(NATIVE_PKG_RUN) --script 'cd src/usr && exec ./configure $(NATIVE_CONFIGURE_ARGS) --with-xtables=no'
endef
else
define Build/Compile
	+$(KERNEL_MAKE) M="$(PKG_BUILD_DIR)/src/mod/common" CFLAGS_MODULE="$(NOXTABLES)" modules
	+$(KERNEL_MAKE) M="$(PKG_BUILD_DIR)/src/mod/nat64" \
		KBUILD_EXTRA_SYMBOLS="$(PKG_BUILD_DIR)/src/mod/common/Module.symvers" CFLAGS_MODULE="$(NOXTABLES)" modules
	+$(KERNEL_MAKE) M="$(PKG_BUILD_DIR)/src/mod/siit" \
		KBUILD_EXTRA_SYMBOLS="$(PKG_BUILD_DIR)/src/mod/common/Module.symvers" CFLAGS_MODULE="$(NOXTABLES)" modules
endef
endif

define Package/jool/Default
  SECTION:=net
  CATEGORY:=Network
  URL:=https://nicmx.github.io/Jool/
endef

define Package/jool/Default/description
  Jool is an Open Source SIIT and NAT64 for Linux.
endef


define KernelPackage/jool-netfilter
	SECTION:=kernel
	CATEGORY:=Kernel modules
	SUBMENU:=Network Support
	TITLE:=Jool kernel module
	DEPENDS:= \
		@IPV6 \
		+kmod-crypto-md5 \
		+kmod-nf-conntrack
	FILES:= \
		$(PKG_BUILD_DIR)/src/mod/common/jool_common.$(LINUX_KMOD_SUFFIX) \
		$(PKG_BUILD_DIR)/src/mod/nat64/jool.$(LINUX_KMOD_SUFFIX) \
		$(PKG_BUILD_DIR)/src/mod/siit/jool_siit.$(LINUX_KMOD_SUFFIX)
	AUTOLOAD:=$(call AutoLoad,48,$(JOOL_AUTOLOAD))
endef

define KernelPackage/jool-netfilter/description
  $(call Package/jool/Default/description)

  This package provides the kernel module for Jool with netfilter API Only.
endef


define Package/jool-tools-netfilter
  $(call Package/jool/Default)
  TITLE:=Jool userspace control programs
  DEPENDS:=+libnl-core +libnl-genl +kmod-jool-netfilter +ethtool
endef

define Package/jool-tools-netfilter/description
  $(call Package/jool/Default/description)

  This package provides the userspace control programs for Jool.
endef

JOOL_AUTOLOAD:= \
	jool \
	jool_siit

NOXTABLES:=-DXTABLES_DISABLED

define Package/jool-tools-netfilter/conffiles
/etc/config/jool
/etc/jool/jool-nat64.conf.json
/etc/jool/jool-siit.conf.json
endef

define Package/jool-tools-netfilter/install
	$(if $(CONFIG_NATIVE_AMD64_KERNEL),\
		$(INSTALL_DIR) $(1)/usr/lib/modules-load.d; \
		printf '%s\n' $(JOOL_AUTOLOAD) > $(1)/usr/lib/modules-load.d/jool.conf)
	$(INSTALL_DIR) $(1)/usr/bin/
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/src/usr/nat64/jool		$(1)/usr/bin/
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/src/usr/joold/joold		$(1)/usr/bin/
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/src/usr/siit/jool_siit	$(1)/usr/bin/

	$(INSTALL_DIR) $(1)/etc/config
	$(INSTALL_CONF) ./files/jool.config $(1)/etc/config/jool

	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./files/jool.init $(1)/etc/init.d/jool

	$(INSTALL_DIR) $(1)/etc/hotplug.d/net
	$(INSTALL_BIN) ./files/jool-disable-fraglist-gro.sh $(1)/etc/hotplug.d/net/90-jool-disable-fraglist-gro.sh

	$(INSTALL_DIR) $(1)/etc/jool
	$(INSTALL_CONF) ./files/jool-nat64.conf.json $(1)/etc/jool/jool-nat64.conf.json
	$(INSTALL_CONF) ./files/jool-siit.conf.json $(1)/etc/jool/jool-siit.conf.json
	$(INSTALL_DATA) ./files/readme.md $(1)/etc/jool/readme.md
endef

$(eval $(call KernelPackage,jool-netfilter))
$(eval $(call BuildPackage,jool-tools-netfilter))
