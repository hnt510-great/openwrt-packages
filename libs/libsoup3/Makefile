#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=libsoup3
PKG_VERSION:=3.8.2
PKG_RELEASE:=1

PKG_SOURCE:=libsoup-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=@GNOME/libsoup/$(basename $(PKG_VERSION))
PKG_HASH:=9e15633566bf262f052a7cd5b873538df83477b966ac5c7ca9705b2d0bad9570
PKG_BUILD_DIR:=$(BUILD_DIR)/libsoup-$(PKG_VERSION)

PKG_MAINTAINER:=W. Michael Petullo <mike@flyn.org>
PKG_LICENSE:=LGPL-2.1-or-later
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:gnome:libsoup


NATIVE_DEV_DEPENDS:=glib2-dev libsqlite3-dev libpsl-dev libidn2-dev libnghttp2-dev LIBSOUP3_ZSTD:libzstd-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/nls.mk
include $(INCLUDE_DIR)/meson.mk
PKG_CONFIG_DEPENDS+=CONFIG_PACKAGE_gtk4 CONFIG_PACKAGE_gnome-calculator CONFIG_PACKAGE_lcdgrilo
LIBSOUP3_GIR = $(or $(CONFIG_PACKAGE_gtk4),$(CONFIG_PACKAGE_gnome-calculator),$(CONFIG_PACKAGE_lcdgrilo))
NATIVE_DEV_DEPENDS+=PACKAGE_gtk4:glib2-gir-dev PACKAGE_gnome-calculator:glib2-gir-dev PACKAGE_lcdgrilo:glib2-gir-dev
NATIVE_TOOL_DEPENDS+=PACKAGE_gnome-calculator:vala

define Package/libsoup3
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=libsoup3
  URL:=https://wiki.gnome.org/Projects/libsoup
  DEPENDS:=+glib2 +libsqlite3 +libpsl +libnghttp2 +LIBSOUP3_ZSTD:libzstd
endef

define Package/libsoup3/config
  config LIBSOUP3_ZSTD
	bool "zstd Content-Encoding support"
	depends on PACKAGE_libsoup3
	default n
	help
	  Enable transparent decoding of zstd-compressed HTTP responses.
	  This pulls in libzstd. Leave disabled to keep the footprint small.
endef

MESON_ARGS += \
	-Dgssapi=disabled \
	-Dntlm=disabled \
	-Dbrotli=disabled \
	-Dzstd=$(if $(CONFIG_LIBSOUP3_ZSTD),enabled,disabled) \
	-Dtls_check=false \
	-Dintrospection=$(if $(LIBSOUP3_GIR),enabled,disabled) \
	-Dvapi=$(if $(CONFIG_PACKAGE_gnome-calculator),enabled,disabled) \
	-Dtests=false \
	-Dinstalled_tests=false \
	-Dsysprof=disabled

define package/libsoup3/description
Libsoup is an HTTP library implementation in C
endef

define Package/libsoup3-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libsoup3
  DEPENDS:=+libsoup3 +glib2-dev +libsqlite3-dev +libpsl-dev +libidn2-dev +libnghttp2-dev +LIBSOUP3_ZSTD:libzstd-dev
endef

define Package/libsoup3-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/include/,libsoup-3.0) $(1)/usr/include/
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/,libsoup-3.0.so) $(1)/usr/lib/
	$(INSTALL_DATA) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/,libsoup-3.0.pc) $(1)/usr/lib/pkgconfig/
ifneq ($(LIBSOUP3_GIR),)
	$(INSTALL_DIR) $(1)/usr/share/gir-1.0
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/share/gir-1.0/Soup-3.0.gir $(1)/usr/share/gir-1.0/
endif
ifneq ($(CONFIG_PACKAGE_gnome-calculator),)
	$(INSTALL_DIR) $(1)/usr/share/vala
	$(CP) $(PKG_INSTALL_DIR)/usr/share/vala/vapi $(1)/usr/share/vala/
endif
endef

define Package/libsoup3/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) \
		$(PKG_INSTALL_DIR)/usr/lib/libsoup-3.0.so.* \
		$(1)/usr/lib/
ifneq ($(LIBSOUP3_GIR),)
	$(INSTALL_DIR) $(1)/usr/lib/girepository-1.0
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/girepository-1.0/. $(1)/usr/lib/girepository-1.0/
endif
endef

$(eval $(call BuildPackage,libsoup3))
$(eval $(call BuildPackage,libsoup3-dev))
