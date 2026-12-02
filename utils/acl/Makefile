#
# Copyright (C) 2014-2016 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=acl
PKG_VERSION:=2.4.0
ifeq ($(NATIVE_BUILD),1)
PKG_RELEASE:=$(or $(NATIVE_PKG_RELEASE),6)
else
PKG_RELEASE:=1
endif

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=@SAVANNAH/acl
PKG_HASH:=e661131456d2708a01c614a0f400e11d7d1bfaeb6f3e74b75bb980b72f0161a3

PKG_MAINTAINER:=Maxim Storchak <m.storchak@gmail.com>
PKG_LICENSE:=LGPL-2.1 GPL-2.0
PKG_LICENSE_FILES:=doc/COPYING doc/COPYING.LGPL
PKG_CPE_ID:=cpe:/a:acl_project:acl

PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1
PKG_BUILD_DEPENDS:=attr

include $(INCLUDE_DIR)/package.mk

define Package/acl/Default
  TITLE:=Access control list (ACL) manipulation
  URL:=https://savannah.nongnu.org/projects/acl
  SUBMENU:=Filesystem
endef

define Package/acl/Default/description
  Access control list support
endef

define Package/acl
$(call Package/acl/Default)
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE+=utils
  DEPENDS:=+libacl
endef

define Package/libacl
$(call Package/acl/Default)
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE+=library
endef

ifeq ($(NATIVE_BUILD),1)
define Package/libacl-dev
$(call Package/acl/Default)
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE+=development files
  DEPENDS:=+libacl +libattr-dev
  EXTRA_DEPENDS:=libacl (=$(PKG_VERSION)-r$(PKG_RELEASE))
endef

NATIVE_DEV_DEPENDS:=libattr-dev
NATIVE_CONFIGURE_ARGS += \
	--enable-shared \
	--disable-static \
	--disable-nls
endif

define Package/libacl/description
$(call Package/acl/Default/description)
 This package provides libacl
endef

define Package/acl/description
$(call Package/acl/Default/description)
 This package provides ACL manipulation utilities
 - chacl
 - getfacl
 - setfacl
endef

CONFIGURE_ARGS += --enable-static --enable-shared

define Package/acl/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/* $(1)/usr/bin/
endef

define Package/libacl/install
	$(INSTALL_DIR) $(1)/usr/lib
ifeq ($(NATIVE_BUILD),1)
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libacl.so.* $(1)/usr/lib/
else
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/*.so* $(1)/usr/lib/
endif
endef

ifeq ($(NATIVE_BUILD),1)
define Package/libacl-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/include/* $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libacl.so $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libacl.pc $(1)/usr/lib/pkgconfig/
endef
endif

define Build/InstallDev
	mkdir -p $(1)/usr/include
	mkdir -p $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/{include,lib} $(1)/usr/
endef

$(eval $(call BuildPackage,acl))
$(eval $(call BuildPackage,libacl))
ifeq ($(NATIVE_BUILD),1)
$(eval $(call BuildPackage,libacl-dev))
endif
