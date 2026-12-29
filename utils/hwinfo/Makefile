include $(TOPDIR)/rules.mk

PKG_NAME:=hwinfo
PKG_VERSION:=21.71
PKG_RELEASE:=4

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/openSUSE/hwinfo/tar.gz/$(PKG_VERSION)?
PKG_HASH:=c4c573eb15cbc10103f5044b485d7e4ff941500ed559743a1c98e6a6deb0ebda

PKG_LICENSE:=GPL-2.0-or-later
PKG_LICENSE_FILES:=COPYING
PKG_MAINTAINER:=Alberto Bursi <bobafetthotmail@gmail.com>


NATIVE_DEV_DEPENDS:=util-linux-dev
NATIVE_TOOL_DEPENDS:=perl flex

include $(INCLUDE_DIR)/package.mk

define Build/Compile
	$(call Build/Compile/Default,-C src/isdn/cdb)
	$(call Build/Compile/Default,-C src/ids)
	$(call Build/Compile/Default)
endef

define Package/hwinfo
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=probe the hardware present in the system
  URL:=https://github.com/openSUSE/hwinfo
  DEPENDS:= +libuuid
endef

define Package/hwinfo/description
 hwinfo/libhd are used to probe for the hardware present in the system.
 It can be used to generate a system overview log which can be later 
 used for support.
 This project provides a hardware probing library libhd.so and a 
 command line tool hwinfo using it. A major project using this library
 is YaST, the SUSE installation tool.
endef


define Package/hwinfo/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(CP) $(PKG_BUILD_DIR)/hwinfo $(1)/usr/bin/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_BUILD_DIR)/src/libhd.so* $(1)/usr/lib/
endef

$(eval $(call BuildPackage,hwinfo))
