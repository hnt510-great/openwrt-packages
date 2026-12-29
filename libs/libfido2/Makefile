#
# Copyright (C) 2020 Linos Giannopoulos
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=libfido2
PKG_VERSION:=1.14.0
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/Yubico/libfido2/tar.gz/$(PKG_VERSION)?
PKG_HASH:=3601792e320032d428002c4cce8499a4c7b803319051a25a0c9f1f138ffee45a

PKG_MAINTAINER:=Linos Giannopoulos <linosgian00+openwrt@gmail.com>
PKG_LICENSE:=BSD-2-Clause
PKG_LICENSE_FILES:=COPYING

PKG_FORTIFY_SOURCE:=0
CMAKE_INSTALL:=1

NATIVE_DEV_DEPENDS += libcbor-dev libopenssl-dev systemd-dev zlib-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

define Package/libfido2
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=FIDO2 Library
  URL:=https://github.com/Yubico/libfido2
  ABI_VERSION:=1
  DEPENDS += +libcbor +libopenssl +libudev-systemd +zlib
endef

define Package/libfido2/description
 libfido2 provides library functionality and command-line tools to communicate with a FIDO device over USB, and to verify attestation and assertion signatures.

 libfido2 supports the FIDO U2F (CTAP 1) and FIDO 2.0 (CTAP 2) protocols.
endef

CMAKE_OPTIONS += \
	-DBUILD_EXAMPLES=OFF \
	-DBUILD_MANPAGES=OFF \
	-DBUILD_STATIC_LIBS=OFF \
	-DBUILD_TOOLS=OFF

define Package/libfido2/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libfido2.so.* $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libfido2))

define Package/libfido2-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libfido2
  DEPENDS:=+libfido2 +libcbor-dev +libopenssl-dev +systemd-dev +zlib-dev
endef

define Package/libfido2-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/fido.h $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/include/fido $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libfido2.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libfido2.pc $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,libfido2-dev))
