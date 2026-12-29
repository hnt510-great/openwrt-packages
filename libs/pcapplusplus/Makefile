#
# Copyright (C) 2021 Michal Hrusecky <michal.hrusecky@turris.com>
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=pcapplusplus
PKG_VERSION:=24.09
PKG_RELEASE:=1

PKG_SOURCE:=PcapPlusPlus-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/seladb/PcapPlusPlus/tar.gz/refs/tags/v$(PKG_VERSION)?
PKG_HASH:=b14998ecf5718c2bfb6f709060e53f7ef67639b98bf2222a3cd23d820d70acdc
PKG_BUILD_DIR:=$(BUILD_DIR)/PcapPlusPlus-$(PKG_VERSION)

PKG_LICENSE:=Unlicense
PKG_LICENSE_FILES:=LICENSE

NATIVE_DEV_DEPENDS += libpcap-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

CMAKE_OPTIONS += \
	-DBUILD_SHARED_LIBS=ON \
	-DPCAPPP_BUILD_REPRODUCIBLE=ON \
	-DPCAPPP_BUILD_EXAMPLES=OFF \
	-DPCAPPP_BUILD_TESTS=OFF \
	-DPCAPPP_INSTALL=ON

define Package/pcapplusplus
  SECTION:=net
  CATEGORY:=Network
  URL:=https://pcapplusplus.github.io/
  TITLE:=Library for getting information about the passing traffic
  DEPENDS:=+libpcap +libstdcpp
endef

define Package/pcapplusplus/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/lib{Common,Packet,Pcap}++.so.* $(1)/usr/lib/
endef

$(eval $(call BuildPackage,pcapplusplus))

define Package/pcapplusplus-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for pcapplusplus
  DEPENDS:=+pcapplusplus +libpcap-dev
endef

define Package/pcapplusplus-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/pcapplusplus $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/lib{Common,Packet,Pcap}++.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/cmake
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/cmake/pcapplusplus $(1)/usr/lib/cmake/
endef

$(eval $(call BuildPackage,pcapplusplus-dev))
