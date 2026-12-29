#
# Copyright (C) 2007-2019 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=glib2
PKG_VERSION:=2.90.3
PKG_RELEASE:=1

PKG_SOURCE:=glib-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=@GNOME/glib/$(basename $(PKG_VERSION))
PKG_HASH:=03210c169b2e5f122fd7e12070c7423f4fbf9139cecdeb9c6a11ef4d46773574

PKG_MAINTAINER:=Peter Wagner <tripolar@gmx.at>
PKG_LICENSE:=LGPL-2.1-or-later
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:gnome:glib

PKG_BUILD_DIR:=$(BUILD_DIR)/glib-$(PKG_VERSION)
PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/meson.mk

NATIVE_DEV_DEPENDS:=libpcre2-dev libffi-dev libattr-dev zlib-dev util-linux-dev
NATIVE_TOOL_DEPENDS:=meson ninja python3

define Package/glib2/default
  SECTION:=libs
  CATEGORY:=Libraries
  URL:=https://www.gtk.org/
endef

define Package/glib2
$(call Package/glib2/default)
  TITLE:=Full GLib 2.0 library
  DEPENDS:=+libpcre2 +libffi +libattr +zlib +libmount
endef

define Package/glib2/description
  The GLib library of C routines.
endef

define Package/glib2-utils
$(call Package/glib2/default)
  TITLE:=GLib runtime settings and cache utilities
  DEPENDS:=+glib2
endef

define Package/glib2-utils/description
  GLib runtime schema compiler, GIO module cache tool, and gsettings utility.
endef

define Package/gdbus
  $(call Package/glib2/default)
  TITLE:=GDBus command-line utility
  DEPENDS:=+glib2
endef

define Package/gio
  $(call Package/glib2/default)
  TITLE:=GIO command-line utility
  DEPENDS:=+glib2
endef

define Package/glib2-dev
$(call Package/glib2/default)
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=GLib 2.0 development files and code generators
  DEPENDS:=+glib2 +libpcre2-dev +libffi-dev +libattr-dev +zlib-dev +util-linux-dev
endef

define Package/glib2-dev/description
  Headers, pkg-config metadata, unversioned shared library symlinks, and
  native code generation tools for GLib 2.0.
endef

MESON_ARGS += \
	-Ddefault_library=shared \
	-Dxattr=true \
	-Dlibmount=enabled \
	-Dselinux=disabled \
	-Dintrospection=disabled \
	-Dtests=false \
	-Dglib_debug=disabled \
	-Dglib_assert=false \
	-Dlibelf=disabled \
	-Druntime_dir=/run \
	-Dnls=disabled \
	-Db_lto=true

define Package/glib2/install
	$(INSTALL_DIR) $(1)/usr/lib $(1)/usr/libexec
	$(CP) \
		$(PKG_INSTALL_DIR)/usr/lib/libglib-2.0.so.* \
		$(PKG_INSTALL_DIR)/usr/lib/libgmodule-2.0.so.* \
		$(PKG_INSTALL_DIR)/usr/lib/libgthread-2.0.so.* \
		$(PKG_INSTALL_DIR)/usr/lib/libgobject-2.0.so.* \
		$(PKG_INSTALL_DIR)/usr/lib/libgio-2.0.so.* \
		$(1)/usr/lib/
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/libexec/gio-launch-desktop $(1)/usr/libexec/
endef

define Package/glib2-utils/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/libexec $(1)/etc/uci-defaults
	$(INSTALL_BIN) \
		$(PKG_INSTALL_DIR)/usr/bin/glib-compile-schemas \
		$(PKG_INSTALL_DIR)/usr/bin/gio-querymodules \
		$(PKG_INSTALL_DIR)/usr/bin/gsettings \
		$(1)/usr/bin/
	$(INSTALL_BIN) ./files/glib2-cache-update $(1)/usr/libexec/
	$(INSTALL_BIN) ./files/glib2-cache-update $(1)/etc/uci-defaults/95-glib2-cache
endef

define Package/gdbus/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/gdbus $(1)/usr/bin/
endef

define Package/gio/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/gio $(1)/usr/bin/
endef

define Package/glib2-dev/install
	$(INSTALL_DIR) \
		$(1)/usr/bin \
		$(1)/usr/include \
		$(1)/usr/lib \
		$(1)/usr/lib/pkgconfig \
		$(1)/usr/share/aclocal \
		$(1)/usr/share/glib-2.0
	$(INSTALL_BIN) \
		$(PKG_INSTALL_DIR)/usr/bin/gdbus-codegen \
		$(PKG_INSTALL_DIR)/usr/bin/gobject-query \
		$(PKG_INSTALL_DIR)/usr/bin/gresource \
		$(PKG_INSTALL_DIR)/usr/bin/glib-genmarshal \
		$(PKG_INSTALL_DIR)/usr/bin/glib-mkenums \
		$(PKG_INSTALL_DIR)/usr/bin/glib-compile-resources \
		$(1)/usr/bin/
	$(CP) \
		$(PKG_INSTALL_DIR)/usr/include/glib-2.0 \
		$(PKG_INSTALL_DIR)/usr/include/gio-unix-2.0 \
		$(1)/usr/include/
	rm -r $(1)/usr/include/glib-2.0/girepository
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/glib-2.0 $(1)/usr/lib/
	$(CP) \
		$(PKG_INSTALL_DIR)/usr/lib/libglib-2.0.so \
		$(PKG_INSTALL_DIR)/usr/lib/libgmodule-2.0.so \
		$(PKG_INSTALL_DIR)/usr/lib/libgthread-2.0.so \
		$(PKG_INSTALL_DIR)/usr/lib/libgobject-2.0.so \
		$(PKG_INSTALL_DIR)/usr/lib/libgio-2.0.so \
		$(1)/usr/lib/
	$(INSTALL_DATA) $$(filter-out %/girepository-2.0.pc,$$(wildcard $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/*.pc)) $(1)/usr/lib/pkgconfig/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/share/aclocal/*.m4 $(1)/usr/share/aclocal/
	$(CP) $(PKG_INSTALL_DIR)/usr/share/glib-2.0/codegen $(1)/usr/share/glib-2.0/
endef

define Package/libgirepository2
$(call Package/glib2/default)
  TITLE:=GLib typelib repository runtime
  DEPENDS:=+glib2
endef

define Package/libgirepository2-dev
$(call Package/glib2/default)
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=GLib typelib repository development files
  DEPENDS:=+libgirepository2 +glib2-dev
endef

define Package/libgirepository2/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libgirepository-2.0.so.* $(1)/usr/lib/
endef

define Package/libgirepository2-dev/install
	$(INSTALL_DIR) $(1)/usr/include/glib-2.0 $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/include/glib-2.0/girepository $(1)/usr/include/glib-2.0/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libgirepository-2.0.so $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/girepository-2.0.pc $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,glib2))
$(eval $(call BuildPackage,glib2-utils))
$(eval $(call BuildPackage,gdbus))
$(eval $(call BuildPackage,gio))
$(eval $(call BuildPackage,glib2-dev))
$(eval $(call BuildPackage,libgirepository2))
$(eval $(call BuildPackage,libgirepository2-dev))
