include $(TOPDIR)/rules.mk

PKG_NAME:=libtorrent-rasterbar
PKG_VERSION:=2.0.16
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://github.com/arvidn/libtorrent/releases/download/v$(PKG_VERSION)/
PKG_HASH:=8463b8d786141c3923dbf54ab34e5c3312af9913b591239cb0e30f66ead34b9b

PKG_MAINTAINER:=David Yang <mmyangfl@gmail.com>
PKG_LICENSE:=BSD-3-Clause
PKG_LICENSE_FILES:=COPYING

PKG_CONFIG_DEPENDS:=CONFIG_PACKAGE_python3-libtorrent

CMAKE_INSTALL:=1
CMAKE_OPTIONS += -DBUILD_SHARED_LIBS=ON
PYTHON3_PKG_BUILD:=0

NATIVE_TOOL_DEPENDS += PACKAGE_python3-libtorrent:python3-setuptools PACKAGE_python3-libtorrent:python3
NATIVE_DEV_DEPENDS += PACKAGE_python3-libtorrent:python3-dev

NATIVE_DEV_DEPENDS += boost-dev libopenssl-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk
include ../../lang/python/python3-package.mk

define Package/libtorrent-rasterbar/Default
  TITLE:=Rasterbar BitTorrent library
  URL:=https://libtorrent.org/
endef

define Package/libtorrent-rasterbar
  $(call Package/libtorrent-rasterbar/Default)
  SECTION:=libs
  CATEGORY:=Libraries
  DEPENDS:=+libopenssl +libatomic +libstdcpp
endef

define Package/python3-libtorrent
  $(call Package/libtorrent-rasterbar/Default)
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE+= (Python 3)
  DEPENDS:=+libtorrent-rasterbar +boost +boost-python3 +python3
endef

define Package/libtorrent-rasterbar/description
  Rasterbar libtorrent is a C++ library that aims to be a good alternative to
  all the other bittorrent implementations around.
endef

define Package/python3-libtorrent/description
  $(call Package/libtorrent-rasterbar/description)
  This package contains Python 3 bindings for the libtorrent-rasterbar library.
endef

ifneq ($(CONFIG_PACKAGE_python3-libtorrent),)
CMAKE_OPTIONS += \
	-DPython3_EXECUTABLE=/usr/bin/python3 \
	-Dpython-bindings=ON \
	-Dpython-egg-info=ON
endif

define Package/libtorrent-rasterbar/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libtorrent-rasterbar.so.* $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libtorrent-rasterbar))
$(eval $(call Py3Package,python3-libtorrent))
$(eval $(call BuildPackage,python3-libtorrent))

define Package/libtorrent-rasterbar-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libtorrent-rasterbar
  DEPENDS:=+libtorrent-rasterbar +boost-dev +libopenssl-dev
endef

define Package/libtorrent-rasterbar-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/libtorrent $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libtorrent-rasterbar.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libtorrent-rasterbar.pc $(1)/usr/lib/pkgconfig/
	$(INSTALL_DIR) $(1)/usr/lib/cmake
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/cmake/LibtorrentRasterbar $(1)/usr/lib/cmake/
	$(INSTALL_DIR) $(1)/usr/share/cmake/Modules
	$(CP) $(PKG_INSTALL_DIR)/usr/share/cmake/Modules/FindLibtorrentRasterbar.cmake $(1)/usr/share/cmake/Modules/
endef

$(eval $(call BuildPackage,libtorrent-rasterbar-dev))
