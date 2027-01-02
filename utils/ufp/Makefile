include $(TOPDIR)/rules.mk

PKG_NAME:=ufp
PKG_RELEASE:=3

PKG_LICENSE:=GPL-2.0-only
PKG_MAINTAINER:=Felix Fietkau <nbd@nbd.name>

PKG_SOURCE_URL=https://git.openwrt.org/project/ufp.git
PKG_MIRROR_HASH:=eb813ee728106a383291506559f9bb0ba3293775867a81c0b11e214b638db16a
PKG_SOURCE_PROTO:=git
PKG_SOURCE_DATE:=2025-09-23
PKG_SOURCE_VERSION:=7d9f3beeac9fe7f4bbc339ea1f41cc485e5d6b97

NATIVE_DEV_DEPENDS:=libubox-dev libucode-dev
NATIVE_TOOL_DEPENDS:=ucode ucode-mod-fs ucode-mod-struct

CMAKE_SOURCE_SUBDIR:=src

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

define Package/ufp
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=Device fingerprinting daemon
  DEPENDS:= \
  	    +ucode \
  	    +ucode-mod-fs \
  	    +ucode-mod-struct \
  	    +ucode-mod-rtnl \
  	    +libubox \
  	    +udhcpsnoop \
  	    +unetmsg
endef

define Package/ufp-neigh
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=Device fingerprinting daemon (OUI plugin)
  DEPENDS:=+ufp
endef

define Package/ufp/conffiles
/etc/config/ufp
endef

# convert-devices imports the uht module just built by this source.
define Build/Install
	$(call Build/Install/Default)
	$(NATIVE_PKG_RUN) --script 'set -e; \
		ucode -L /work/destdir/usr/lib/ucode scripts/convert-devices.uc /work/destdir/devices.bin data/*.json; \
		ucode -L /work/destdir/usr/lib/ucode scripts/convert-devices.uc /work/destdir/oui.bin modules/oui.json'
endef

define Package/ufp/install
	$(INSTALL_DIR) $(1)/usr/lib/ucode $(1)/usr/share/ufp $(1)/usr/sbin/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/ucode/uht.so $(1)/usr/lib/ucode/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/devices.bin $(1)/usr/share/ufp/
	$(INSTALL_BIN) $(CMAKE_BINARY_DIR)/ufpd $(1)/usr/sbin
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/plugins/* $(1)/usr/share/ufp
	$(CP) ./files/* $(1)/
endef

define Package/ufp-neigh/install
	$(INSTALL_DIR) $(1)/usr/share/ufp/db/
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/modules/plugin_neigh.uc $(1)/usr/share/ufp
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/oui.bin $(1)/usr/share/ufp/db/
endef

$(eval $(call BuildPackage,ufp))
$(eval $(call BuildPackage,ufp-neigh))
