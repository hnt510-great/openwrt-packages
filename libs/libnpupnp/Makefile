include $(TOPDIR)/rules.mk

PKG_NAME:=libnpupnp
PKG_VERSION:=6.3.3
PKG_RELEASE:=1

PKG_SOURCE:=npupnp-libnpupnp-v$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://framagit.org/medoc92/npupnp/-/archive/libnpupnp-v$(PKG_VERSION)
PKG_HASH:=65550310dec5752c5a029c9b16982d728a53af40973ef7d0929360cdae94618e
PKG_BUILD_DIR:=$(BUILD_DIR)/npupnp-libnpupnp-v$(PKG_VERSION)

PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>
PKG_LICENSE:=LGPL-2.1-or-later
PKG_LICENSE_FILES:=COPYING

NATIVE_DEV_DEPENDS += libexpat-dev libcurl-dev PACKAGE_libmicrohttpd-ssl:libmicrohttpd-ssl-dev !PACKAGE_libmicrohttpd-ssl:libmicrohttpd-no-ssl-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/meson.mk

define Package/libnpupnp
  SECTION:=libs
  CATEGORY:=Libraries
  DEPENDS:=+libstdcpp +libexpat +libcurl +libmicrohttpd
  TITLE:=A C++ base UPnP library
  URL:=https://framagit.org/medoc92/npupnp
endef

define Package/libnpupnp/description
npupnp (new pupnp or not pupnp ?) is an UPnP library derived from the
venerable pupnp (https://github.com/pupnp/pupnp), based on its 1.6.x
branch (around 1.6.25).
endef

MESON_ARGS += \
	-Db_lto=true

define Package/libnpupnp/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libnpupnp.so.* $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libnpupnp))

define Package/libnpupnp-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libnpupnp
  DEPENDS:=+libnpupnp +libexpat-dev +libcurl-dev
endef

define Package/libnpupnp-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/npupnp $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libnpupnp.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libnpupnp.pc $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,libnpupnp-dev))
