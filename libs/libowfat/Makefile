# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=libowfat
PKG_VERSION:=0.34
PKG_RELEASE:=2

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=https://www.fefe.de/libowfat
PKG_HASH:=d4330d373ac9581b397bc24a22ad1f7f5d58a7fe36d9d239fe352ceffc5d304b
PKG_MAINTAINER:=Daniel Golle <daniel@makrotopia.org>
PKG_LICENSE:=GPL-2.0
PKG_LICENSE_FILES:=COPYING

PKG_CONFIG_DEPENDS += CONFIG_DEBUG

include $(INCLUDE_DIR)/package.mk

define Package/libowfat-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=reimplemented libdjb under GPL
  URL:=https://www.fefe.de/libowfat/
endef

define Build/Configure
endef

# The buffer API uses unprototyped callbacks for both I/O functions and
# functions with a cookie argument. C23 treats them as taking no arguments.
NATIVE_EXTRA_CFLAGS += $(FPIC) -std=gnu17
# Build the distributed Makefile. Its ent generator runs in the same root
# as the archive build. socket_remote4.o also needs the scope probe result.
NATIVE_MAKE_FLAGS += -f Makefile DEBUG=$(if $(CONFIG_DEBUG),1,) OS=Linux

define Build/Compile
	$(call Build/Compile/Default,havescope.h)
	$(call Build/Compile/Default,libowfat.a)
endef

define Package/libowfat-dev/install
	mkdir -p $(1)/usr/include/libowfat
	$(CP) $(PKG_BUILD_DIR)/*.h $(1)/usr/include/libowfat
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_BUILD_DIR)/libowfat.a $(1)/usr/lib
endef

$(eval $(call BuildPackage,libowfat-dev))
