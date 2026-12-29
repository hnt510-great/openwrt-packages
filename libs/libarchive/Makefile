#
# Copyright (C) 2014 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=libarchive
PKG_VERSION:=3.8.12
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=https://www.libarchive.org/downloads
PKG_HASH:=eee4c0cd98fd69ca77fa1d8aaca8fc5ecbb93551f3f577ab4fa81cee86faa950

PKG_MAINTAINER:=Johannes Morgenroth <morgenroth@ibr.cs.tu-bs.de>
PKG_LICENSE:=BSD-2-Clause
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:libarchive:libarchive

NATIVE_DEV_DEPENDS:=zlib-dev liblzma-dev libbz2-dev libexpat-dev e2fsprogs-dev

NATIVE_DEV_DEPENDS/openssl += libopenssl-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

define Package/libarchive/Default
  SECTION:=libs
  CATEGORY:=Libraries
  DEPENDS:=+zlib +liblzma +libbz2 +libexpat
  TITLE:=Multi-format archive and compression library
  URL:=https://www.libarchive.org/
endef

define Package/libarchive
  $(call Package/libarchive/Default)
  VARIANT:=openssl
  DEFAULT_VARIANT:=1
  DEPENDS += +libopenssl
  CONFLICTS:=libarchive-noopenssl
endef

define Package/libarchive-noopenssl
  $(call Package/libarchive/Default)
  TITLE += (without OpenSSL dependency)
  VARIANT:=noopenssl
endef

define Package/bsdtar/Default
  SECTION:=utils
  CATEGORY:=Utilities
  SUBMENU:=Compression
  TITLE:=tar BSD variant
  URL:=https://www.libarchive.org/
endef

define Package/bsdtar
  $(call Package/bsdtar/Default)
  DEPENDS:= +libarchive
  VARIANT:=openssl
  CONFLICTS:=bsdtar-noopenssl
endef

define Package/bsdtar-noopenssl
  $(call Package/bsdtar/Default)
  TITLE += (without OpenSSL dependency)
  DEPENDS:= +libarchive-noopenssl
  VARIANT:=noopenssl
endef

define Package/bsdtar/description
  Reads a variety of formats including tar, pax, zip, xar, lha, ar,
  cab, mtree, rar, warc, 7z and ISO images. Writes tar, pax, zip,
  xar, ar, ISO, mtree and shar archives. Automatically handles
  archives compressed with gzip, bzip2, lzip, xz, lzma or compress.
endef

CMAKE_OPTIONS += \
	-DENABLE_LIBB2=OFF \
	-DENABLE_LZ4=OFF \
	\
	-DENABLE_ZSTD=OFF \
	-DENABLE_LIBXML2=OFF \
	-DENABLE_PCREPOSIX=OFF \
	-DENABLE_PCRE2POSIX=OFF \
	-DENABLE_LibGCC=OFF \
	-DENABLE_CNG=OFF \
	\
	-DENABLE_TAR_SHARED=ON \
	-DENABLE_CPIO=OFF \
	-DENABLE_CAT=OFF \
	-DENABLE_XATTR=OFF \
	-DENABLE_ACL=OFF \
	-DENABLE_ICONV=OFF \
	-DENABLE_TEST=OFF \
	-DCMAKE_INSTALL_LIBDIR=lib

ifeq ($(BUILD_VARIANT),noopenssl)
	CMAKE_OPTIONS += -DENABLE_OPENSSL=OFF
else
	CMAKE_OPTIONS += -DENABLE_OPENSSL=ON
endif

define Package/libarchive-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libarchive
  VARIANT:=openssl
  DEPENDS:=+libarchive +zlib-dev +liblzma-dev +libbz2-dev +libexpat-dev +libopenssl-dev
  CONFLICTS:=libarchive-noopenssl-dev
endef

define Package/libarchive-noopenssl-dev
  $(call Package/libarchive-dev)
  TITLE+= (without OpenSSL)
  VARIANT:=noopenssl
  DEPENDS:=+libarchive-noopenssl +zlib-dev +liblzma-dev +libbz2-dev +libexpat-dev
  CONFLICTS:=libarchive-dev
endef

define Package/libarchive-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/include/,archive*.h) $(1)/usr/include/
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/,libarchive.so) $(1)/usr/lib/
	$(INSTALL_DATA) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/,libarchive.pc) $(1)/usr/lib/pkgconfig/
endef

define Package/libarchive/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/*.so.* $(1)/usr/lib/
endef

define Package/bsdtar/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(CP) $(PKG_INSTALL_DIR)/usr/bin/bsdtar $(1)/usr/bin
endef

Package/libarchive-noopenssl-dev/install = $(Package/libarchive-dev/install)
Package/libarchive-noopenssl/install = $(Package/libarchive/install)
Package/bsdtar-noopenssl/install = $(Package/bsdtar/install)

$(eval $(call BuildPackage,libarchive))
$(eval $(call BuildPackage,libarchive-dev))
$(eval $(call BuildPackage,libarchive-noopenssl))
$(eval $(call BuildPackage,libarchive-noopenssl-dev))
$(eval $(call BuildPackage,bsdtar))
$(eval $(call BuildPackage,bsdtar-noopenssl))
