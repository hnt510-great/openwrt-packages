#
# Copyright (C) 2014-2016 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=attr
PKG_VERSION:=2.6.0
ifeq ($(NATIVE_BUILD),1)
PKG_RELEASE:=$(or $(NATIVE_PKG_RELEASE),6)
else
PKG_RELEASE:=1
endif

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=@SAVANNAH/attr
PKG_HASH:=6c8a2148a7b85043b68492bce43316b0e2e214fc4e628c7ede078e76e216330b

PKG_MAINTAINER:=Maxim Storchak <m.storchak@gmail.com>
PKG_CPE_ID:=cpe:/a:attr_project:attr

PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/package.mk

define Package/attr/Default
  TITLE:=Extended attributes (xattr) manipulation
  URL:=https://savannah.nongnu.org/projects/attr
  SUBMENU:=Filesystem
endef

define Package/attr/Default/description
  Extended attributes support
endef

define Package/attr
$(call Package/attr/Default)
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE+=utils
  LICENSE:=GPL-2.0-or-later
  LICENSE_FILES:=doc/COPYING
  DEPENDS:=+libattr
endef

define Package/libattr
$(call Package/attr/Default)
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE+=library
  LICENSE:=LGPL-2.1-or-later
  LICENSE_FILES:=doc/COPYING.LGPL
endef

ifeq ($(NATIVE_BUILD),1)
define Package/libattr-dev
$(call Package/attr/Default)
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE+=development files
  LICENSE:=LGPL-2.1-or-later
  LICENSE_FILES:=doc/COPYING.LGPL
  DEPENDS:=+libattr
  EXTRA_DEPENDS:=libattr (=$(PKG_VERSION)-r$(PKG_RELEASE))
endef

NATIVE_CONFIGURE_ARGS += \
	--enable-shared \
	--disable-static \
	--disable-nls
endif

define Package/libattr/description
$(call Package/attr/Default/description)
 This package provides libattr
endef

define Package/attr/description
$(call Package/attr/Default/description)
 This package provides xattr manipulation utilities
 - attr
 - getfattr
 - setfattr
endef

CONFIGURE_ARGS += --enable-static --enable-shared

define Package/attr/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/* $(1)/usr/bin/
endef

define Package/libattr/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(INSTALL_DIR) $(1)/etc
	$(CP) $(PKG_INSTALL_DIR)/etc $(1)/
ifeq ($(NATIVE_BUILD),1)
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libattr.so.* $(1)/usr/lib/
else
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/*.so* $(1)/usr/lib/
endif
endef

ifeq ($(NATIVE_BUILD),1)
define Package/libattr/conffiles
/etc/xattr.conf
endef

define Package/libattr-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/include/* $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libattr.so $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libattr.pc $(1)/usr/lib/pkgconfig/
endef
else
define Package/attr/conffiles
/etc/xattr.conf
endef
endif

define Build/InstallDev
	$(INSTALL_DIR) $(1)/usr/include
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/{include,lib} $(1)/usr/
endef

$(eval $(call BuildPackage,attr))
$(eval $(call BuildPackage,libattr))
ifeq ($(NATIVE_BUILD),1)
$(eval $(call BuildPackage,libattr-dev))
endif
