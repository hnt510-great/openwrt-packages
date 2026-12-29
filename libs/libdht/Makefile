include $(TOPDIR)/rules.mk

PKG_NAME:=libdht
PKG_RELEASE:=1

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://github.com/jech/dht
PKG_SOURCE_DATE:=2026-11-29
PKG_SOURCE_VERSION:=2a7fcbe65eac402c81176fc4feba671e29e6e1d6
PKG_MIRROR_HASH:=b7585223d38328fbd26af474fad326af22c31802c7b03372a8b75589edca7d70

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENCE

PKG_MAINTAINER:=Daniel Golle <daniel@makrotopia.org>

NATIVE_DEV_DEPENDS += libcrypt-compat-dev

include $(INCLUDE_DIR)/package.mk

# Upstream ships a plain Makefile that builds only a test binary, so the
# shared object is built here -- and given a soname, since a bare libdht.so
# leaves no way to express an ABI break. jech/dht offers no ABI guarantee of
# its own, so this is a packaged ABI epoch: bump PKG_ABI_VERSION if the
# exported surface changes.
PKG_ABI_VERSION:=0

define Package/libdht
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=Kademlia Distributed Hash Table (DHT) library
  DEPENDS:= +USE_GLIBC:libcrypt-compat
  ABI_VERSION:=$(PKG_ABI_VERSION)
endef

define Package/libdht/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_BUILD_DIR)/libdht.so.$(PKG_ABI_VERSION) $(1)/usr/lib/
endef

NATIVE_EXTRA_CFLAGS += $(FPIC) -Wall

define Build/Compile
	$(NATIVE_PKG_RUN) --script '\
		$$$$CC $$$${CPPFLAGS:-} $$$$CFLAGS -c -o dht.o dht.c; \
		$$$$CC $$$$LDFLAGS -shared -Wl,-soname,libdht.so.$(PKG_ABI_VERSION) \
			-o libdht.so.$(PKG_ABI_VERSION) dht.o -lcrypt; \
		ln -sf libdht.so.$(PKG_ABI_VERSION) libdht.so'
endef

$(eval $(call BuildPackage,libdht))

define Package/libdht-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libdht
  DEPENDS:=+libdht
endef

define Package/libdht-dev/install
	$(INSTALL_DIR) $(1)/usr/include/dht $(1)/usr/lib
	$(CP) $(PKG_BUILD_DIR)/dht.h $(1)/usr/include/dht
	$(CP) $(PKG_BUILD_DIR)/libdht.so $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libdht-dev))
