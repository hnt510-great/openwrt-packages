# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=libhdhomerun
PKG_VERSION:=20261107
PKG_RELEASE:=1

# Same upstream release as Tvheadend's optional HDHomeRun client.
PKG_SOURCE:=$(PKG_NAME)_$(PKG_VERSION).tgz
PKG_SOURCE_URL:=https://download.silicondust.com/hdhomerun/
PKG_HASH:=a273f2267b32e8931a7b733d37a28367fa65ee5ce875036d0acd5b2948edc07d
PKG_UNPACK = $(TAR) -C $(PKG_BUILD_DIR) --strip-components=1 -xzf $(DL_DIR)/$(PKG_SOURCE)

PKG_LICENSE:=LGPL-2.1-or-later
PKG_LICENSE_FILES:=LICENSE

include $(INCLUDE_DIR)/package.mk

define Package/libhdhomerun
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=Silicondust HDHomeRun tuner library
  URL:=https://www.silicondust.com/
  DEPENDS:=+libpthread +librt
endef

define Package/libhdhomerun-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=HDHomeRun tuner development headers
  DEPENDS:=+libhdhomerun
endef

define Build/Compile
	$(call Build/Compile/Default,libhdhomerun.so)
endef

# Upstream uses the unversioned name as the SONAME and link name.
define Package/libhdhomerun/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/libhdhomerun.so $(1)/usr/lib/
endef

define Package/libhdhomerun-dev/install
	$(INSTALL_DIR) $(1)/usr/include/libhdhomerun
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/hdhomerun*.h $(1)/usr/include/libhdhomerun/
endef

$(eval $(call BuildPackage,libhdhomerun))
$(eval $(call BuildPackage,libhdhomerun-dev))
