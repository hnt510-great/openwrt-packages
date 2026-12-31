#
# Copyright (C) 2007-2017 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=pciutils
PKG_VERSION:=3.14.0
PKG_RELEASE:=3

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=@KERNEL/software/utils/pciutils
PKG_HASH:=e7713409882813991d2269d125e40dad1f54a019a52b78b3962941c1d4a6f86f

PKG_MAINTAINER:=Lucian Cristian <lucian.cristian@gmail.com>
PKG_LICENSE:=GPL-2.0
PKG_LICENSE_FILES:=COPYING
PKG_INSTALL:=1

include $(INCLUDE_DIR)/package.mk

define Package/pciutils
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=Linux PCI Utilities
  URL:=https://mj.ucw.cz/sw/pciutils/
  DEPENDS:=+libkmod +libpci +pciids
  ALTERNATIVES:=200:/usr/bin/lspci:/usr/libexec/lspci-pciutils
endef

define Package/pciutils/description
 contains collection of programs for inspecting and manipulating configuration
 of PCI devices
endef

define Package/libpci
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=Linux PCI Libraries
  DEPENDS:=+libkmod
  URL:=https://mj.ucw.cz/sw/pciutils/
endef

NATIVE_DEV_DEPENDS:=libkmod-dev
NATIVE_MAKE_FLAGS+=PREFIX=/usr IDSDIR=/usr/share/hwdata STRIP= HWDB=no ZLIB=no SHARED=yes
NATIVE_MAKE_INSTALL_FLAGS+=$(NATIVE_MAKE_FLAGS)

define Build/Install
	$(call Build/Install/Default,install install-lib)
endef

define Package/pciutils/install
	$(INSTALL_DIR) $(1)/usr/sbin $(1)/usr/libexec
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/lspci $(1)/usr/libexec/lspci-pciutils
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/sbin/setpci $(1)/usr/sbin/
endef

define Package/libpci/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libpci.so.* $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libpci))
$(eval $(call BuildPackage,pciutils))

define Package/libpci-dev
  $(call Package/libpci)
  TITLE+= development files
  ABI_VERSION:=
  DEPENDS:=+libpci
endef

define Package/libpci-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/include/pci $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libpci.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libpci.pc $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,libpci-dev))
