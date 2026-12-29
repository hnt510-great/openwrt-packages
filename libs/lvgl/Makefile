include $(TOPDIR)/rules.mk

PKG_NAME:=lvgl
PKG_VERSION:=9.3.0
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/lvgl/lvgl/tar.gz/v$(PKG_VERSION)?
PKG_HASH:=4933becfd3603b29158a5d04138139582836ef2bc17beb6c39dccda9cb0d32e7

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENCE.txt
PKG_MAINTAINER:=John Crispin <john@phrozen.org>

PKG_BUILD_FLAGS:=gc-sections

NATIVE_DEV_DEPENDS += libdrm-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

define Build/Prepare
	$(call Build/Prepare/Default)
	$(INSTALL_DATA) ./files/lv_conf.h $(PKG_BUILD_DIR)/lv_conf.h
endef

NATIVE_EXTRA_CFLAGS += -I/usr/include/libdrm

CMAKE_OPTIONS += \
	-DBUILD_SHARED_LIBS=OFF \
	-DCMAKE_POSITION_INDEPENDENT_CODE=ON \
	-DLV_BUILD_CONF_DIR=/work/src \
	-DCONFIG_LV_BUILD_DEMOS=OFF \
	-DCONFIG_LV_BUILD_EXAMPLES=OFF \
	-DCONFIG_LV_USE_THORVG_INTERNAL=OFF \
	-DCONFIG_LV_USE_PRIVATE_API=ON

define Package/lvgl-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Light and Versatile Graphics Library
  URL:=https://lvgl.io/
  DEPENDS:=+libdrm-dev
endef

define Package/lvgl-dev/description
  LVGL built for a Linux DRM display, as a static library staged for other
  packages to link. Carries the widgets, the DRM backend and the evdev input.
  The configuration is files/lv_conf.h, which is installed beside the headers
  so that every user compiles against the same one.
endef

define Package/lvgl-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib $(1)/usr/share/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/include/lvgl $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/liblvgl.a $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/share/pkgconfig/lvgl.pc $(1)/usr/share/pkgconfig/
endef

$(eval $(call BuildPackage,lvgl-dev))
