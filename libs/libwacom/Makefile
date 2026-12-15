# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=libwacom
PKG_VERSION:=2.20.1
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=https://github.com/linuxwacom/$(PKG_NAME)/releases/download/$(PKG_NAME)-$(PKG_VERSION)/
PKG_HASH:=1749b71f2df795ed4823ff42bb1c46bc98a67d82db6450030736e5a404d75c47

PKG_MAINTAINER:=Daniel Golle <daniel@makrotopia.org>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=COPYING

NATIVE_DEV_DEPENDS:=glib2-dev libgudev-dev libevdev-dev systemd-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/nls.mk
include $(INCLUDE_DIR)/meson.mk

define Package/libwacom
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=a tablet description library
  URL:=https://github.com/linuxwacom/libwacom
  DEPENDS:=+glib2 +libevdev +libgudev
endef

define Package/libwacom/description
libwacom is a library to identify graphics tablets and their model-specific
features. It provides easy access to information such as "is this a built-in
on-screen tablet", "what is the size of this model", etc.

The name libwacom is historical - it was originally developed for Wacom devices
only but now supports any graphics tablet from any vendor.
endef

MESON_ARGS += \
	-Ddocumentation=disabled \
	-Dtests=disabled

define Package/libwacom/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(CP) $(PKG_INSTALL_DIR)/usr/bin/* $(1)/usr/bin
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/{udev,*.so.*} $(1)/usr/lib
	$(INSTALL_DIR) $(1)/usr/share/libwacom
	$(CP) $(PKG_INSTALL_DIR)/usr/share/libwacom/* $(1)/usr/share/libwacom
endef

define Package/libwacom-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libwacom
  DEPENDS:=+libwacom +libgudev-dev +glib2-dev +libevdev-dev
endef

define Package/libwacom-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/include/,libwacom-1.0) $(1)/usr/include/
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/,libwacom.so) $(1)/usr/lib/
	$(INSTALL_DATA) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/,libwacom.pc) $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,libwacom))
$(eval $(call BuildPackage,libwacom-dev))
