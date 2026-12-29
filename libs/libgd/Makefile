#
# Copyright (C) 2006-2015 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=libgd
PKG_VERSION:=2.3.3
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=https://github.com/$(PKG_NAME)/$(PKG_NAME)/releases/download/gd-$(PKG_VERSION)/
PKG_HASH:=3fe822ece20796060af63b7c60acb151e5844204d289da0ce08f8fdf131e5a61

PKG_MAINTAINER:=
PKG_LICENSE:=GD
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:libgd:libgd

PKG_BUILD_FLAGS:=lto

NATIVE_DEV_DEPENDS += libjpeg-turbo-dev libpng-dev libwebp-dev zlib-dev
NATIVE_DEV_DEPENDS/default += LIBGD_TIFF:libtiff-dev LIBGD_FREETYPE:libfreetype-dev
NATIVE_DEV_DEPENDS/full += libtiff-dev libfreetype-dev
PKG_CONFIG_DEPENDS += CONFIG_LIBGD_TIFF CONFIG_LIBGD_FREETYPE

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

define Package/libgd/default
  SECTION:=libs
  CATEGORY:=Libraries
  DEPENDS:=+libjpeg +libpng +libwebp +zlib
  TITLE:=The GD graphics library
  URL:=https://libgd.github.io/
endef

define Package/libgd
  $(call Package/libgd/default)
  MENU:=1
  DEPENDS+=+LIBGD_TIFF:libtiff +LIBGD_FREETYPE:libfreetype
  VARIANT:=default
  CONFLICTS:=libgd-full
endef

define Package/libgd-full
  $(call Package/libgd/default)
  DEPENDS+=+libtiff +libfreetype
  TITLE+=(full)
  VARIANT:=full
  PROVIDES:=libgd
endef

define Package/libgd/description/default
  GD is an open source code library for the dynamic creation of images by
  programmers. GD creates PNG, JPEG and GIF images, among other formats.
endef

Package/libgd/description=$(Package/libgd/description/default)

define Package/libgd-full/description
  $(call Package/libgd/description/default)
  .
  This variant of the libgd package is compiled will all features enabled.
endef

define Package/libgd/config
	if PACKAGE_libgd
		config LIBGD_TIFF
			bool "TIFF image support"
			default n
			help
				Enable TIFF image support through libtiff
	endif
	if PACKAGE_libgd
		config LIBGD_FREETYPE
			bool "Freetype 2.x library support"
			default n
			help
				Enable Freetype 2.x font engine support through libfreetype
	endif
endef

NATIVE_EXTRA_CFLAGS += $(FPIC) -ffunction-sections -fdata-sections

CMAKE_OPTIONS += \
	-DENABLE_FONTCONFIG=OFF \
	-DENABLE_ICONV=OFF \
	-DENABLE_JPEG=ON \
	-DENABLE_LIQ=OFF \
	-DENABLE_PNG=ON \
	-DENABLE_TIFF=$(if $(filter full,$(BUILD_VARIANT))$(CONFIG_LIBGD_TIFF),ON,OFF) \
	-DENABLE_WEBP=ON \
	-DENABLE_XPM=OFF \
	-DENABLE_FREETYPE=$(if $(filter full,$(BUILD_VARIANT))$(CONFIG_LIBGD_FREETYPE),ON,OFF)

define Package/libgd/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libgd.so.* $(1)/usr/lib/
endef

Package/libgd-full/install=$(Package/libgd/install)

$(eval $(call BuildPackage,libgd))
$(eval $(call BuildPackage,libgd-full))

define Package/libgd-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Development files for libgd (default)
  VARIANT:=default
  DEPENDS:=+libgd +libjpeg-turbo-dev +libpng-dev +libwebp-dev +zlib-dev +LIBGD_TIFF:libtiff-dev +LIBGD_FREETYPE:libfreetype-dev
  CONFLICTS:=libgd-full-dev
endef

define Package/libgd-full-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Development files for libgd (full)
  VARIANT:=full
  DEPENDS:=+libgd-full +libjpeg-turbo-dev +libpng-dev +libwebp-dev +zlib-dev +libtiff-dev +libfreetype-dev
  CONFLICTS:=libgd-dev
endef

define Package/libgd/install-dev
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/*.h $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libgd.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/gdlib.pc $(1)/usr/lib/pkgconfig/
endef

Package/libgd-dev/install = $(Package/libgd/install-dev)
Package/libgd-full-dev/install = $(Package/libgd/install-dev)

$(eval $(call BuildPackage,libgd-dev))
$(eval $(call BuildPackage,libgd-full-dev))
