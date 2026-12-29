#
# Copyright (C) 2014 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=libnetfilter_log
PKG_VERSION:=1.0.2
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.bz2
PKG_SOURCE_URL:=https://netfilter.org/pub/libnetfilter_log/
PKG_HASH:=e3f408575614d849e4726b45e90c7ebb0e6744b04859555a9ce6ec40744ffeea
PKG_MAINTAINER:=Yousong Zhou <yszhou4tech@gmail.com>

PKG_FIXUP:=autoreconf
PKG_LICENSE:=GPL-2.0-or-later

PKG_INSTALL:=1

NATIVE_DEV_DEPENDS += libmnl-dev libnfnetlink-dev

include $(INCLUDE_DIR)/package.mk

define Package/libnetfilter-log
  SECTION:=libs
  CATEGORY:=Libraries
  DEPENDS:=+libnfnetlink +kmod-nfnetlink-log +libmnl
  TITLE:=API to receive to-be-logged packets from the kernel nfnetlink_log subsystem
  URL:=https://netfilter.org/projects/libnetfilter_log/
  ABI_VERSION:=1
endef

define Package/libnetfilter-log/description
 libnetfilter_log is a userspace library providing interface to packets that
 have been logged by the kernel packet filter. It is is part of a system that
 deprecates the old syslog/dmesg based packet logging. This library has been
 previously known as libnfnetlink_log.
endef

NATIVE_EXTRA_CFLAGS += $(FPIC)

NATIVE_CONFIGURE_ARGS += \
	--enable-static \
	--enable-shared \
	--without-ipulog \

define Package/libnetfilter-log/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) \
		$(PKG_INSTALL_DIR)/usr/lib/libnetfilter_log.so.* \
		$(1)/usr/lib/
endef

$(eval $(call BuildPackage,libnetfilter-log))

define Package/libnetfilter-log-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libnetfilter-log
  DEPENDS:=+libnetfilter-log +libmnl-dev +libnfnetlink-dev
endef

define Package/libnetfilter-log-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/libnetfilter_log $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libnetfilter_log.{so,a} $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libnetfilter_log.pc $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,libnetfilter-log-dev))
