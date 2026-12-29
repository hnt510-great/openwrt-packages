#
# This is free software, licensed under the GNU General Public License v2.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=nlohmannjson
PKG_VERSION:=3.11.2
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).zip
PKG_SOURCE_URL:=https://codeload.github.com/nlohmann/json/zip/v$(PKG_VERSION)?
PKG_HASH:=95651d7d1fcf2e5c3163c3d37df6d6b3e9e5027299e6bd050d157322ceda9ac9
PKG_BUILD_DIR:=$(BUILD_DIR)/json-$(PKG_VERSION)

PKG_MAINTAINER:=Leonid Esman <leonid.esman@gmail.com>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE.MIT
PKG_CPE_ID:=cpe:/a:json-for-modern-cpp_project:json-for-modern-cpp

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

CMAKE_OPTIONS += -DJSON_BuildTests=OFF -DJSON_Install=ON

define Package/nlohmannjson-dev
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=JSON for Modern C++
  URL:=https://nlohmann.github.io/json/
endef

define Package/nlohmannjson-dev/description
  Niels Lohmann's JSON headers-only library for modern C++
endef

define Package/nlohmannjson-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/share/cmake $(1)/usr/share/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/include/nlohmann $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/share/cmake/nlohmann_json $(1)/usr/share/cmake/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/share/pkgconfig/nlohmann_json.pc $(1)/usr/share/pkgconfig/
endef

$(eval $(call BuildPackage,nlohmannjson-dev))
