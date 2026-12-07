#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=json-glib
PKG_VERSION:=1.10.8
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=@GNOME/json-glib/$(basename $(PKG_VERSION))
PKG_HASH:=55c5c141a564245b8f8fbe7698663c87a45a7333c2a2c56f06f811ab73b212dd

PKG_LICENSE:=LGPL-2.1-or-later
PKG_LICENSE_FILES:=COPYING
PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>

OPENWRT_VERBOSE:=c

NATIVE_DEV_DEPENDS:=glib2-gir-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/meson.mk
define Package/json-glib
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=JSON GLib Library
  URL:=https://wiki.gnome.org/Projects/JsonGlib
  DEPENDS:=+glib2-gir
  ABI_VERSION:=0
endef

define Package/json-glib/description
JSON-GLib is a library providing serialization and deserialization
support for the JavaScript Object Notation (JSON) format described by
RFC 4627.
endef

MESON_ARGS += \
	-Dgtk_doc=disabled \
	-Dintrospection=enabled \
	-Dtests=false

define Build/Prepare
	$(call Build/Prepare/Default)
ifeq ($(QUILT),)
	$(SED) '/error=format=2/d' $(PKG_BUILD_DIR)/meson.build
endif
endef

define Package/json-glib/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libjson-glib-1.0.so.$(ABI_VERSION)* \
						$(1)/usr/lib
	$(INSTALL_DIR) $(1)/usr/lib/girepository-1.0
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/girepository-1.0/Json-1.0.typelib $(1)/usr/lib/girepository-1.0/
endef

define Package/json-glib-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for json-glib
  DEPENDS:=+json-glib +glib2-dev
endef

define Package/json-glib-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig $(1)/usr/share/gir-1.0
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/include/,json-glib-1.0) $(1)/usr/include/
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/,libjson-glib-1.0.so) $(1)/usr/lib/
	$(INSTALL_DATA) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/,json-glib-1.0.pc) $(1)/usr/lib/pkgconfig/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/share/gir-1.0/Json-1.0.gir $(1)/usr/share/gir-1.0/
endef

$(eval $(call BuildPackage,json-glib))
$(eval $(call BuildPackage,json-glib-dev))
