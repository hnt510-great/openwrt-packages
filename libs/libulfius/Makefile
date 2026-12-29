#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=libulfius
PKG_VERSION:=2.7.15
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/babelouest/ulfius/tar.gz/v$(PKG_VERSION)?
PKG_HASH:=19cf789b2af1919b69f77c7701237bfc318a9781ec657b68fd4b6ffa9d53f111

PKG_MAINTAINER:=Toni Uhlig <matzeton@googlemail.com>
PKG_LICENSE:=LGPL-2.1-or-later
PKG_LICENSE_FILES:=LICENSE
PKG_CPE_ID:=cpe:/a:ulfius_project:ulfius

PKG_BUILD_DIR:=$(BUILD_DIR)/$(PKG_NAME)-$(PKG_VERSION)-$(BUILD_VARIANT)/ulfius-$(PKG_VERSION)
CMAKE_INSTALL:=1

NATIVE_DEV_DEPENDS += liborcania-dev libcurl-dev
NATIVE_DEV_DEPENDS/gnutls += libmicrohttpd-ssl-dev libgnutls-dev zlib-dev
NATIVE_DEV_DEPENDS/nossl += libmicrohttpd-no-ssl-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

define Package/libulfius/default
  SECTION:=libs
  CATEGORY:=Libraries
  SUBMENU:=Networking
  TITLE:=Web Framework to build REST APIs, Webservices or any HTTP endpoint in C language.
  URL:=https://github.com/babelouest/ulfius
endef

define Package/libulfius-nossl
$(call Package/libulfius/default)
  VARIANT:=nossl
  DEFAULT_VARIANT:=1
  DEPENDS:=+libmicrohttpd-no-ssl +libcurl +liborcania
  PROVIDES:=libulfius
endef

define Package/libulfius-gnutls
$(call Package/libulfius/default)
  TITLE+= with SSL support
  VARIANT:=gnutls
  DEPENDS:=+libmicrohttpd-ssl +libcurl +liborcania +libgnutls +zlib
  PROVIDES:=libulfius
endef

CMAKE_OPTIONS += \
	-D_GNU_SOURCE=ON \
	-DBUILD_WEBSOCKET=OFF \
	-DWITH_CURL=ON \
	-DWITH_JANSSON=OFF \
	-DWITH_YDER=OFF \
	-DCMAKE_BUILD_TYPE=Release

ifeq ($(BUILD_VARIANT),gnutls)
	CMAKE_OPTIONS += -DWITH_GNUTLS=ON
else
	CMAKE_OPTIONS += -DWITH_GNUTLS=OFF
endif

define Package/libulfius/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libulfius.so.* $(1)/usr/lib/
endef

Package/libulfius-nossl/install = $(Package/libulfius/install)
Package/libulfius-gnutls/install = $(Package/libulfius/install)

$(eval $(call BuildPackage,libulfius-gnutls))
$(eval $(call BuildPackage,libulfius-nossl))

define Package/libulfius-nossl-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Development files for libulfius (nossl)
  VARIANT:=nossl
  DEFAULT_VARIANT:=1
  DEPENDS:=+libulfius-nossl +libmicrohttpd-no-ssl-dev +liborcania-dev +libcurl-dev
  CONFLICTS:=libulfius-gnutls-dev
endef

define Package/libulfius-gnutls-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Development files for libulfius (gnutls)
  VARIANT:=gnutls
  DEPENDS:=+libulfius-gnutls +libmicrohttpd-ssl-dev +liborcania-dev +libcurl-dev +libgnutls-dev +zlib-dev
  CONFLICTS:=libulfius-nossl-dev
endef

define Package/libulfius/install-dev
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/*.h $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libulfius.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libulfius.pc $(1)/usr/lib/pkgconfig/
	$(INSTALL_DIR) $(1)/usr/lib/cmake
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/cmake/Ulfius $(1)/usr/lib/cmake/
endef

Package/libulfius-nossl-dev/install = $(Package/libulfius/install-dev)
Package/libulfius-gnutls-dev/install = $(Package/libulfius/install-dev)

$(eval $(call BuildPackage,libulfius-nossl-dev))
$(eval $(call BuildPackage,libulfius-gnutls-dev))
