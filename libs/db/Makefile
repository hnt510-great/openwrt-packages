#
# Copyright (C) 2009-2015 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=db
PKG_VERSION:=5.3.28
PKG_RELEASE:=2

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://download.oracle.com/berkeley-db/
PKG_HASH:=e0a992d740709892e81f9d93f06daf305cf73fb81b545afe72478043172c3628

PKG_MAINTAINER:=Marcel Denia <naoir@gmx.net>
PKG_LICENSE:=Sleepycat
PKG_LICENSE_FILES:=LICENSE

PKG_INSTALL:=1
PKG_CONFIG_DEPENDS += CONFIG_PACKAGE_libdb47xx
PKG_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/package.mk

define Package/libdb47
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=Berkeley DB library
  URL:=https://www.oracle.com/database/technologies/related/berkeleydb.html
  PROVIDES:=libdb47-full
  ABI_VERSION:=5
endef

define Package/libdb47/description
  Berkeley DB library.
endef

define Package/libdb47xx
  SECTION:=libs
  CATEGORY:=Libraries
  DEPENDS:=+libdb47 +libstdcpp
  TITLE:=Berkeley DB library for C++
  URL:=https://www.oracle.com/database/technologies/related/berkeleydb.html
  PROVIDES:=libdb47xx-full
  ABI_VERSION:=5
endef

define Package/libdb47xx/description
  Berkeley DB library C++ wrapper.
endef

NATIVE_MAKE_FLAGS += -C build_unix
NATIVE_MAKE_INSTALL_FLAGS += -C build_unix

NATIVE_CONFIGURE_ARGS += \
	--enable-shared \
	--enable-static \
	--disable-java \
	--with-mutex=POSIX/pthreads/library \
	--disable-tcl \
	--enable-compat185 \
	--disable-debug \
	$(if $(CONFIG_PACKAGE_libdb47xx),--enable-cxx,--disable-cxx)

NATIVE_EXTRA_CFLAGS += $(FPIC) -std=gnu17

# dist/s_config combines Berkeley DB's own macros and substitutes its release.
define Build/Configure
	$(NATIVE_PKG_RUN) --chdir /work/src/dist -- /usr/bin/bash -e ./s_config
	$(NATIVE_PKG_RUN) --chdir /work/src/build_unix -- ../dist/configure $(NATIVE_CONFIGURE_ARGS)
endef

define Package/libdb47/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libdb-*.so $(1)/usr/lib/
endef

define Package/libdb47xx/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libdb_cxx-*.so $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libdb47))
$(eval $(call BuildPackage,libdb47xx))

define Package/libdb47-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libdb47
  DEPENDS:=+libdb47
endef

define Package/libdb47-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/db.h $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/include/db_185.h $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libdb.so $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libdb-*.a $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libdb47-dev))

define Package/libdb47xx-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libdb47xx
  DEPENDS:=+libdb47xx +libdb47-dev
endef

define Package/libdb47xx-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/db_cxx.h $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libdb_cxx.so $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libdb_cxx-*.a $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libdb47xx-dev))
