#
# Copyright (C) 2010-2017 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=usbip
PKG_RELEASE:=15
PKG_LICENSE:=GPL-2.0-only

# tools/usb/usbip/configure.ac reports usbip-utils 2.0 in this kernel.
PKG_VERSION:=2.0
include $(TOPDIR)/target/linux/generic/kernel-7.4
USBIP_LINUX:=7.4$(strip $(LINUX_VERSION-7.4))
PKG_FILE_DEPENDS:=$(TOPDIR)/target/linux/generic/kernel-7.4
PKG_SOURCE:=linux-$(USBIP_LINUX).tar.xz
PKG_SOURCE_URL:=@KERNEL/linux/kernel/v7.x
PKG_HASH:=$(LINUX_KERNEL_HASH-$(USBIP_LINUX))
PKG_UNPACK=$(TAR) -C $(PKG_BUILD_DIR) -xJf $(DL_DIR)/$(PKG_SOURCE) \
	--strip-components=4 linux-$(USBIP_LINUX)/tools/usb/usbip

PKG_MAINTAINER:=Nuno Goncalves <nunojpg@gmail.com>

PATCH_DIR:=./patches-$(PKG_VERSION)

PKG_FIXUP:=autoreconf
PKG_INSTALL:=1
PKG_ASLR_PIE:=0

NATIVE_DEV_DEPENDS:=libwrap-dev systemd-dev linux-uapi-headers

PKG_CONFIG_DEPENDS += CONFIG_NATIVE_AMD64_KERNEL

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/nls.mk

define Package/usbip/Common
  TITLE:=USB-over-IP
  URL:=https://usbip.sourceforge.net/
  DEPENDS:=@USB_SUPPORT
endef

define Package/usbip/Default
  $(call Package/usbip/Common)
  SECTION:=net
  CATEGORY:=Network
endef

define Package/usbip
  $(call Package/usbip/Default)
  TITLE+= (common)
  DEPENDS+= +libwrap +kmod-usbip +libudev-systemd +usbids
endef

define Package/usbip-client
  $(call Package/usbip/Default)
  TITLE+= (client)
  DEPENDS+= usbip +kmod-usbip-client
endef

define Package/usbip-server
  $(call Package/usbip/Default)
  TITLE+= (server)
  DEPENDS+= usbip +kmod-usbip-server
endef

define Package/usbip-server/conffiles
/etc/config/usbipd
endef

NATIVE_CONFIGURE_ARGS+= --disable-silent-rules

define Package/usbip/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libusbip.so.* $(1)/usr/lib/
endef

define Package/usbip-client/install
	$(INSTALL_DIR) $(1)/usr/sbin
	$(CP) $(PKG_INSTALL_DIR)/usr/sbin/usbip $(1)/usr/sbin/
	$(if $(CONFIG_NATIVE_AMD64_KERNEL), \
		$(INSTALL_DIR) $(1)/usr/lib/modules-load.d; \
		echo 'vhci-hcd' > $(1)/usr/lib/modules-load.d/usbip-client.conf)
endef

define Package/usbip-server/install
	$(INSTALL_DIR) $(1)/usr/sbin $(1)/etc/init.d $(1)/etc/config
	$(CP) $(PKG_INSTALL_DIR)/usr/sbin/usbipd $(1)/usr/sbin/
	$(INSTALL_BIN) ./files/usbipd.init $(1)/etc/init.d/usbipd
	$(INSTALL_DATA) ./files/usbipd.conf $(1)/etc/config/usbipd
	$(if $(CONFIG_NATIVE_AMD64_KERNEL), \
		$(INSTALL_DIR) $(1)/usr/lib/modules-load.d; \
		echo 'usbip-host' > $(1)/usr/lib/modules-load.d/usbip-server.conf)
endef

$(eval $(call BuildPackage,usbip))
$(eval $(call BuildPackage,usbip-client))
$(eval $(call BuildPackage,usbip-server))
