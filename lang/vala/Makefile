#
# Copyright (C) 2006-2017 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=vala
PKG_VERSION:=0.56.19
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=@GNOME/vala/$(basename $(PKG_VERSION))
PKG_HASH:=5ad7cbbfcc0de61b403d6797c9ef60455bfbebd8e162aec33b5b0b097adfb9d5

PKG_MAINTAINER:=W. Michael Petullo <mike@flyn.org>
PKG_LICENSE:=LGPL-2.1-or-later
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:gnome:vala

PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1
NATIVE_DEV_DEPENDS:=glib2-dev gobject-introspection-dev
NATIVE_TOOL_DEPENDS:=flex bison

include $(INCLUDE_DIR)/package.mk

define Package/vala
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=Vala compiler and VAPI tools
  URL:=https://wiki.gnome.org/Projects/Vala
  DEPENDS:=+glib2
endef

VALA_API_VERSION:=$(basename $(PKG_VERSION))

NATIVE_CONFIGURE_ARGS += --disable-coverage --disable-valadoc --without-cgraph

define Package/vala/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/lib/vala-$(VALA_API_VERSION) $(1)/usr/share
	$(CP) $(PKG_INSTALL_DIR)/usr/bin/. $(1)/usr/bin/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libvala-*.so.* $(1)/usr/lib/
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/lib/vala-$(VALA_API_VERSION)/libvalaccodegen.so \
		$(1)/usr/lib/vala-$(VALA_API_VERSION)/
	$(CP) $(PKG_INSTALL_DIR)/usr/share/vala* $(1)/usr/share/
endef

$(eval $(call BuildPackage,vala))
