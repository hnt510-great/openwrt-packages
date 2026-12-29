#
# Copyright (C) 2021 TDT AG <development@tdt.de>
#
# This is free software, licensed under the GNU General Public License v2.
# See https://www.gnu.org/licenses/gpl-2.0.txt for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=libatasmart
PKG_RELEASE:=1

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://git.0pointer.net/libatasmart.git
PKG_SOURCE_DATE:=2012-05-21
PKG_SOURCE_VERSION:=de6258940960443038b4c1651dfda3620075e870
PKG_MIRROR_HASH:=666884b9fe8b6648a596be42d55c41b29a4095e2d70ced5aba67b06241c728e1

PKG_MAINTAINER:=Florian Eckert <fe@dev.tdt.de>
PKG_LICENSE:=LGPL-2.1
PKG_LICENSE_FILES:=LGPL

PKG_FIXUP:=autoreconf
PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1
NATIVE_DEV_DEPENDS += systemd-dev

include $(INCLUDE_DIR)/package.mk

define Package/libatasmart
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=S.M.A.R.T. Reading and Parsing Library
  URL:=https://git.0pointer.net/libatasmart.git
  DEPENDS:= +libudev-systemd
endef

define Package/libatasmart/description
  This library is supposed to be lean and small and thus
  supports only a subset of the S.M.A.R.T. functionality.
  However, I claim that it implements the relevant part of it.
  If you need full control over all S.M.A.R.T. functionality of
  your hardware please refer to smartmontools.
endef

define Package/libatasmart/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libatasmart.so.* \
		$(1)/usr/lib
endef

$(eval $(call BuildPackage,libatasmart))

define Package/libatasmart-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libatasmart
  DEPENDS:=+libatasmart
endef

define Package/libatasmart-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/atasmart.h $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libatasmart.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libatasmart.pc $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,libatasmart-dev))
