#
# Copyright (C) 2021 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=openpgm
PKG_VERSION:=5.3.128
PKG_RELEASE:=1

PKG_SOURCE_URL_FILE:=release-5-3-128
PKG_SOURCE:=$(PKG_NAME)-$(PKG_SOURCE_URL_FILE).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/steve-o/openpgm/tar.gz
PKG_HASH:=8d707ef8dda45f4a7bc91016d7f2fed6a418637185d76c7ab30b306499c6d393
PKG_BUILD_DIR:=$(BUILD_DIR)/$(PKG_NAME)-$(PKG_SOURCE_URL_FILE)

PKG_FIXUP:=autoreconf
PKG_INSTALL:=1
PKG_AUTOMAKE_PATHS:=openpgm/pgm

PKG_MAINTAINER:=Ye Holmes <yeholmes@outlook.com>
PKG_LICENSE:=LGPL-2.1-or-later
PKG_LICENSE_FILES:=$(MAKE_PATH)/LICENSE

include $(INCLUDE_DIR)/package.mk

define Package/openpgm
  TITLE:=OpenPGM, an implementation of the PGM protocol
  URL:=https://github.com/steve-o/openpgm
  SECTION:=libs
  CATEGORY:=Libraries
endef

define Package/openpgm/description
  OpenPGM is a library implementing the PGM reliable multicast
  network protocol.
endef

NATIVE_CONFIGURE_ARGS += --disable-static --enable-shared
NATIVE_MAKE_FLAGS += -C openpgm/pgm
NATIVE_MAKE_INSTALL_FLAGS += -C openpgm/pgm

define Build/Configure
	$(NATIVE_PKG_RUN) --chdir /work/src/openpgm/pgm -- ./configure $(NATIVE_CONFIGURE_ARGS)
endef

define Package/openpgm/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libpgm*.so.* $(1)/usr/lib/
endef

$(eval $(call BuildPackage,openpgm))

define Package/openpgm-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for openpgm
  DEPENDS:=+openpgm
endef

define Package/openpgm-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/pgm-* $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libpgm.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/openpgm-*.pc $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,openpgm-dev))
