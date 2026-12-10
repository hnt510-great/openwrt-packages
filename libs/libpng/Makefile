#
# Copyright (C) 2006-2015 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=libpng
PKG_VERSION:=1.6.50
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=@SF/libpng
PKG_HASH:=4df396518620a7aa3651443e87d1b2862e4e88cad135a8b93423e01706232307

PKG_MAINTAINER:=Jo-Philipp Wich <jo@mein.io>
PKG_LICENSE:=Libpng GPL-2.0-or-later BSD-3-Clause
PKG_LICENSE_FILES:=LICENSE contrib/gregbook/COPYING contrib/gregbook/LICENSE
PKG_CPE_ID:=cpe:/a:libpng:libpng

NATIVE_DEV_DEPENDS:=zlib-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

define Package/libpng
  SECTION:=libs
  CATEGORY:=Libraries
  DEPENDS:=+zlib
  TITLE:=A PNG format files handling library
  URL:=https://www.libpng.org/pub/png/libpng.html
endef

CMAKE_OPTIONS += \
	-DCMAKE_POSITION_INDEPENDENT_CODE=ON \
	-DPNG_TOOLS=OFF \
	-DPNG_TESTS=OFF \
	-DPNG_FRAMEWORK=OFF \
	-DPNG_HARDWARE_OPTIMIZATIONS=ON \
	-DPNG_ARM_NEON=$(if $(or $(findstring aarch64,$(CONFIG_ARCH)),$(findstring neon,$(CONFIG_CPU_TYPE))),on,off) \
	-DPNG_LOONGARCH_LSX=off \
	-DPNG_MIPS_MMI=off \
	-DPNG_MIPS_MSA=off \
	-DPNG_POWERPC_VSX=off \
	-Dld-version-script=OFF

define Package/libpng/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libpng16.so.* $(1)/usr/lib/
endef

define Package/libpng-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libpng
  DEPENDS:=+libpng +zlib-dev
endef

define Package/libpng-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/include/,*) $(1)/usr/include/
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/,libpng.so libpng16.so) $(1)/usr/lib/
	$(INSTALL_DATA) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/,*.pc) $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,libpng))
$(eval $(call BuildPackage,libpng-dev))
