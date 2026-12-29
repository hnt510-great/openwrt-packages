#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=grilo
PKG_VERSION:=0.3.19
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=@GNOME/grilo/$(basename $(PKG_VERSION))
PKG_HASH:=0869c81d19ab139c667d79567c14ddcb6cb5cbfc0108d04cade287eb29536706

PKG_MAINTAINER:=W. Michael Petullo <mike@flyn.org>
PKG_LICENSE:=LGPL-2.1-or-later
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:gnome:grilo


PKG_CONFIG_DEPENDS:=CONFIG_PACKAGE_lcdgrilo
NATIVE_DEV_DEPENDS:=glib2-dev libsoup3-dev libxml2-dev PACKAGE_lcdgrilo:glib2-gir-dev
NATIVE_TOOL_DEPENDS:=gettext-tools PACKAGE_lcdgrilo:vala

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/nls.mk
include $(INCLUDE_DIR)/meson.mk

define Package/grilo
  SECTION:=multimedia
  CATEGORY:=Multimedia
  TITLE:=grilo
  URL:=https://wiki.gnome.org/Projects/Grilo
  DEPENDS:=+glib2 +libsoup3 +libxml2
endef

define Package/grilo/description
  Grilo is a framework that provides access to different sources of
  multimedia content, using a pluggable system.
endef

MESON_ARGS += \
	-Denable-grl-net=true \
	-Denable-grl-pls=false \
	-Denable-gtk-doc=false \
	-Denable-introspection=$(if $(CONFIG_PACKAGE_lcdgrilo),true,false) \
	-Denable-test-ui=false \
	-Denable-vala=$(if $(CONFIG_PACKAGE_lcdgrilo),true,false)

define Package/grilo-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=grilo development files
  DEPENDS:=+grilo +glib2-dev +libsoup3-dev +libxml2-dev
endef

define Package/grilo-dev/install
	$(INSTALL_DIR) $(1)/usr/include/
	$(CP) \
		$(PKG_INSTALL_DIR)/usr/include/grilo-0.3/ \
		$(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib/
	$(CP) \
		$(PKG_INSTALL_DIR)/usr/lib/*.so \
		$(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig/
	$(INSTALL_DATA) \
		$(PKG_INSTALL_DIR)/usr/lib/pkgconfig/*.pc \
		$(1)/usr/lib/pkgconfig/
ifneq ($(CONFIG_PACKAGE_lcdgrilo),)
	$(INSTALL_DIR) $(1)/usr/share/vala
	$(CP) $(PKG_INSTALL_DIR)/usr/share/vala/vapi $(1)/usr/share/vala/
	$(CP) $(PKG_INSTALL_DIR)/usr/share/gir-1.0 $(1)/usr/share/
endif
endef

define Package/grilo/install
	$(INSTALL_DIR) $(1)/usr/lib/
	$(CP) \
		$(PKG_INSTALL_DIR)/usr/lib/*.so.* \
		$(1)/usr/lib/
endef

$(eval $(call BuildPackage,grilo))
$(eval $(call BuildPackage,grilo-dev))
