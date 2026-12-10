#
# Copyright (C) 2007-2014 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=file
PKG_VERSION:=5.45
PKG_RELEASE:=$(or $(NATIVE_PKG_RELEASE),1)
PKG_BUILD_DEPENDS:=bzip2 xz

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=http://download.openpkg.org/components/cache/file/ \
	http://ftp.astron.com/pub/file/
PKG_HASH:=fc97f51029bb0e2c9f4e3bffefdaf678f0e039ee872b9de5c002a6d09c784d82

PKG_MAINTAINER:=Marko Ratkaj <markoratkaj@gmail.com>
PKG_LICENSE:=BSD-2-Clause
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:file_project:file

PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/package.mk

define Package/file/Default
  TITLE:=File type determination
  URL:=https://darwinsys.com/file/
endef

define Package/file
$(call Package/file/Default)
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE+= utility
  DEPENDS:=+libmagic
endef

define Package/libmagic
$(call Package/file/Default)
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE+= library
DEPENDS:=+zlib +liblzma +libbz2 +libzstd
endef

define Package/libmagic-dev
$(call Package/file/Default)
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE+= development files
  DEPENDS:=+libmagic
  EXTRA_DEPENDS:=libmagic (=$(PKG_VERSION)-r$(PKG_RELEASE))
endef

NATIVE_DEV_DEPENDS:=zlib-dev libbz2-dev liblzma-dev libzstd-dev
NATIVE_CONFIGURE_ARGS += \
	--enable-shared \
	--disable-static \
	--enable-zlib \
	--enable-bzlib \
	--enable-xzlib \
	--enable-zstdlib \
	--disable-libseccomp \
	--disable-lzlib

define Package/libmagic-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/include/magic.h $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libmagic.so $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libmagic.pc $(1)/usr/lib/pkgconfig/
endef

TARGET_CFLAGS += $(FPIC)
TARGET_LDFLAGS += -Wl,--gc-sections,--as-needed

CONFIGURE_ARGS += \
	--enable-static \
	--enable-bzlib \
	--enable-xzlib \
	--enable-zlib \
	--disable-libseccomp \
	--disable-lzlib \
	--disable-warnings \
	--disable-zstdlib \
	--without-pic

define Package/file/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/file $(1)/usr/bin/
endef

define Package/libmagic/install
	$(INSTALL_DIR) $(1)/usr/lib $(1)/usr/share/misc
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libmagic.so.* $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/share/misc/magic.mgc $(1)/usr/share/misc/
endef

$(eval $(call BuildPackage,file))
$(eval $(call BuildPackage,libmagic))
$(eval $(call BuildPackage,libmagic-dev))
