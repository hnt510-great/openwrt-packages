#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=vips
PKG_VERSION:=8.18.2
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=https://github.com/libvips/libvips/releases/download/v$(PKG_VERSION)
PKG_HASH:=a30d4aede16f1c2899c1a2241870f8a7409feafa38484bcdcdac113d6d6f8ff5

PKG_MAINTAINER:=W. Michael Petullo <mike@flyn.org>
PKG_LICENSE:=LGPL-2.1-or-later
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:libvips:libvips

NATIVE_DEV_DEPENDS += glib2-dev libexif-dev libexpat-dev libjpeg-turbo-dev libpng-dev \
	libcgif-dev libimagequant-dev libxml2-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/nls.mk
include $(INCLUDE_DIR)/meson.mk

define Package/vips
  $(call Package/vips/Default)
  SECTION:=multimedia
  CATEGORY:=Multimedia
  TITLE:=An image manipulation library
  URL:=https://libvips.github.io/libvips/
  DEPENDS:=+glib2 +libexif +libexpat +libjpeg +libpng +libcgif +libimagequant +libxml2
endef

MESON_ARGS += \
	-Ddocs=false \
	-Dcpp-docs=false \
	-Dintrospection=disabled \
	-Danalyze=false \
	-Dcfitsio=disabled \
	-Dfftw=disabled \
	-Darchive=disabled \
	-Dimagequant=enabled \
	-Dlcms=disabled \
	-Dwebp=disabled \
	-Dmagick=disabled \
	-Dmagick-package=disabled \
	-Dmatio=disabled \
	-Dnifti=disabled \
	-Dopenexr=disabled \
	-Dopenslide=disabled \
	-Dorc=disabled \
	-Dpangocairo=disabled \
	-Dpdfium=disabled \
	-Dpoppler=disabled \
	-Dppm=false \
	-Dradiance=false \
	-Drsvg=disabled \
	-Dtiff=disabled \
	-Dzlib=disabled \
	-Dcgif=enabled \
	-Djpeg=enabled \
	-Dexif=enabled \
	-Dpng=enabled

NATIVE_EXTRA_CXXFLAGS += -fno-rtti

define Package/vips/install
	$(INSTALL_DIR) $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libvips.so.* $(1)/usr/lib/
endef

$(eval $(call BuildPackage,vips))

define Package/vips-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for vips
  DEPENDS:=+vips +glib2-dev +libexif-dev +libexpat-dev +libjpeg-turbo-dev +libpng-dev +libcgif-dev +libimagequant-dev +libxml2-dev
endef

define Package/vips-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/vips $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libvips.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/vips.pc $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,vips-dev))
