#
# Copyright (C) 2016 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#
# This Makefile for ZeroMQ
#

include $(TOPDIR)/rules.mk

PKG_NAME:=zeromq
PKG_VERSION:=4.3.5
PKG_RELEASE:=3

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://github.com/zeromq/libzmq/releases/download/v$(PKG_VERSION)
PKG_HASH:=6653ef5910f17954861fe72332e68b03ca6e4d9c7160eb3a8de5a5a913bfab43

PKG_MAINTAINER:=Dirk Chang <dirk@kooiot.com>
PKG_LICENSE:=GPL-3.0-or-later
PKG_LICENSE_FILES:=LICENCE.txt
PKG_CPE_ID:=cpe:/a:zeromq:libzmq

CMAKE_BINARY_SUBDIR:=openwrt-build

NATIVE_DEV_DEPENDS += util-linux-dev
NATIVE_DEV_DEPENDS/nc += LIBZMQ_NC_WITH_OPENPGM:openpgm-dev
NATIVE_DEV_DEPENDS/curve += libsodium-dev LIBZMQ_CURVE_WITH_OPENPGM:openpgm-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

define Package/libzmq/default
  TITLE:=ZeroMQ - Message Queue engine
  URL:=https://zeromq.org/
  SECTION:=libs
  CATEGORY:=Libraries
  DEPENDS:=+libuuid +libstdcpp
  PROVIDES:=libzmq
endef

define Package/libzmq/default-config
config LIBZMQ_$(2)_WITH_OPENPGM
	depends on PACKAGE_libzmq-$(1)
	bool "enable openpgm support for libzmq-$(1)"
	default n
endef

define Package/libzmq-nc
  $(call Package/libzmq/default)
  VARIANT:=nc
  DEFAULT_VARIANT:=1
  DEPENDS+=+LIBZMQ_NC_WITH_OPENPGM:openpgm
  CONFLICTS:=libzmq-curve
endef

define Package/libzmq-curve
  $(call Package/libzmq/default)
  VARIANT:=curve
  TITLE+= (CurveZMQ)
  DEPENDS+=+libsodium +LIBZMQ_CURVE_WITH_OPENPGM:openpgm
endef

define Package/libzmq-nc/description
 This package contains the ZeroMQ messaging engine shared library.
endef

define Package/libzmq-curve/description
 $(call Package/libzmq-nc/description)
 Includes CurveZMQ security by libsodium.
endef

define Package/libzmq-nc/config
	$(call Package/libzmq/default-config,nc,NC)
endef

define Package/libzmq-curve/config
	$(call Package/libzmq/default-config,curve,CURVE)
endef

CMAKE_OPTIONS += \
	-DA2X_EXECUTABLE=OFF \
	-DASCIIDOC_EXECUTABLE=OFF \
	-DBUILD_STATIC=OFF \
	-DENABLE_CURVE=ON \
	-DENABLE_EVENTFD=ON \
	-DPOLLER=epoll \
	-DRT_LIBRARY=OFF \
	-DZMQ_BUILD_TESTS=OFF

ifeq ($(BUILD_VARIANT),curve)
	CMAKE_OPTIONS += -DWITH_LIBSODIUM=ON $(call cmake_bool,CONFIG_LIBZMQ_CURVE_WITH_OPENPGM,WITH_OPENPGM)
else
	CMAKE_OPTIONS += -DWITH_LIBSODIUM=OFF $(call cmake_bool,CONFIG_LIBZMQ_NC_WITH_OPENPGM,WITH_OPENPGM)
endif

define Package/libzmq-nc/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libzmq.so.* $(1)/usr/lib/
endef

Package/libzmq-curve/install=$(Package/libzmq-nc/install)

$(eval $(call BuildPackage,libzmq-nc))
$(eval $(call BuildPackage,libzmq-curve))

define Package/libzmq-nc-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Development files for libzmq (nc)
  VARIANT:=nc
  DEFAULT_VARIANT:=1
  DEPENDS:=+libzmq-nc
  CONFLICTS:=libzmq-curve-dev
endef

define Package/libzmq-curve-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Development files for libzmq (curve)
  VARIANT:=curve
  DEPENDS:=+libzmq-curve
  CONFLICTS:=libzmq-nc-dev
endef

define Package/libzmq/install-dev
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/zmq*.h $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libzmq.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libzmq.pc $(1)/usr/lib/pkgconfig/
	$(INSTALL_DIR) $(1)/usr/lib/cmake
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/cmake/ZeroMQ $(1)/usr/lib/cmake/
endef

Package/libzmq-nc-dev/install = $(Package/libzmq/install-dev)
Package/libzmq-curve-dev/install = $(Package/libzmq/install-dev)

$(eval $(call BuildPackage,libzmq-nc-dev))
$(eval $(call BuildPackage,libzmq-curve-dev))
