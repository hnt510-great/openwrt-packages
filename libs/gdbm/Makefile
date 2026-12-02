#
# Copyright (C) 2006-2014 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=gdbm
PKG_VERSION:=1.25
ifeq ($(NATIVE_BUILD),1)
PKG_RELEASE:=$(or $(NATIVE_PKG_RELEASE),7)
else
PKG_RELEASE:=1
endif

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=@GNU/gdbm
PKG_HASH:=d02db3c5926ed877f8817b81cd1f92f53ef74ca8c6db543fbba0271b34f393ec

PKG_MAINTAINER:=Marcel Denia <naoir@gmx.net>
PKG_LICENSE:=GPL-3.0-or-later
PKG_LICENSE_FILES:=COPYING

PKG_INSTALL:=1
ifeq ($(NATIVE_BUILD),1)
PKG_BUILD_PARALLEL:=1
PKG_BUILD_DEPENDS:=readline ncurses
else
PKG_BUILD_PARALLEL:=0
endif

include $(INCLUDE_DIR)/package.mk

define Package/libgdbm
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=GNU database manager
  URL:=https://www.gnu.org/software/gdbm/
endef

define Package/libgdbm/description
  GNU database manager library
  GNU dbm is a set of database routines that use extendible hashing and
  works similar to the standard UNIX dbm routines.
endef

CONFIGURE_ARGS += \
	--enable-libgdbm-compat \
	--enable-shared \
	--without-readline

ifeq ($(NATIVE_BUILD),1)
define Package/gdbm
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=GNU database manager utilities
  URL:=https://www.gnu.org/software/gdbm/
  DEPENDS:=+libgdbm +libreadline +libncurses
endef

define Package/libgdbm-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for GNU database manager
  URL:=https://www.gnu.org/software/gdbm/
  DEPENDS:=+libgdbm
  EXTRA_DEPENDS:=libgdbm (=$(PKG_VERSION)-r$(PKG_RELEASE))
endef

NATIVE_DEV_DEPENDS:=libreadline-dev libncurses-dev
NATIVE_EXTRA_CPPFLAGS += -DGDBM_OMIT_BUILD_TIMESTAMP
NATIVE_CONFIGURE_ARGS += \
	--enable-shared \
	--disable-static \
	--enable-libgdbm-compat \
	--with-readline \
	--disable-nls

define Package/gdbm/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/gdbm* $(1)/usr/bin/
endef

define Package/libgdbm-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/include/*.h $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libgdbm.so $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libgdbm_compat.so $(1)/usr/lib/
endef
else
define Build/Compile
	+$(MAKE) $(PKG_JOBS) -C $(PKG_BUILD_DIR) \
		BINOWN=`id -u` \
		BINGRP=`id -g` \
		DESTDIR="$(PKG_INSTALL_DIR)" \
		SUBDIRS=src \
		all install
endef
endif

define Build/InstallDev
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/{gdbm,ndbm}.h $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libgdbm.so* $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libgdbm_compat.so* $(1)/usr/lib/
endef

define Package/libgdbm/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libgdbm.so.* $(1)/usr/lib/
ifeq ($(NATIVE_BUILD),1)
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libgdbm_compat.so.* $(1)/usr/lib/
else
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libgdbm_compat.so* $(1)/usr/lib/
endif
endef

$(eval $(call BuildPackage,libgdbm))
ifeq ($(NATIVE_BUILD),1)
$(eval $(call BuildPackage,libgdbm-dev))
$(eval $(call BuildPackage,gdbm))
endif
