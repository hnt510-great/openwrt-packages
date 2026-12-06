#
# Copyright (C) 2008-2015 OpenWrt.org
# Copyright (C) 2016 Luiz Angelo Daros de Luca
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=libvpx
PKG_VERSION:=1.17.0
PKG_RELEASE:=1

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://chromium.googlesource.com/webm/libvpx
PKG_MIRROR_HASH:=5e1bcc3dbfb7a91863995ec2deff467617cd1351c34bd54edded196696db989b
PKG_SOURCE_VERSION:=v$(PKG_VERSION)

PKG_MAINTAINER:=Luiz Angelo Daros de Luca <luizluca@gmail.com>
PKG_LICENSE:=BSD-3-Clause
PKG_LICENSE_FILES:=LICENSE
PKG_CPE_ID:=cpe:/a:webmproject:libvpx
PKG_BUILD_PARALLEL:=1

PKG_ABI_VERSION:=$(subst $(space),.,$(wordlist 1, 2, $(subst .,$(space),$(PKG_VERSION))))

PKG_INSTALL:=1

include $(INCLUDE_DIR)/package.mk

define Package/libvpx
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=libvpx
  URL:=https://www.webmproject.org/
  DEPENDS:=+libpthread
  ABI_VERSION:=$(PKG_ABI_VERSION)
endef

define Package/libvpx/description
   libvpx is a VP8/VP9 Codec SDK.
endef

NATIVE_CONFIGURE_ARGS = \
	--target=x86_64-linux-gcc \
	--prefix=/usr \
	--libdir=/usr/lib \
	--enable-static \
	--enable-shared \
	--disable-examples \
	--disable-docs \
	--disable-unit-tests \

NATIVE_TOOL_DEPENDS:=nasm

define Build/Configure
	$(NATIVE_PKG_RUN) --env LD=/usr/bin/gcc -- ./configure $(NATIVE_CONFIGURE_ARGS)
endef

define Package/libvpx-dev
  $(call Package/libvpx)
  TITLE+= development files
  ABI_VERSION:=
  DEPENDS:=+libvpx
endef

define Package/libvpx-dev/install
	$(INSTALL_DIR) $(1)/usr/include/vpx/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/include/vpx/* $(1)/usr/include/vpx/
	$(INSTALL_DIR) $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libvpx.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/* $(1)/usr/lib/pkgconfig/
endef

define Package/libvpx/install
	$(INSTALL_DIR) $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/*.so.* $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libvpx))

$(eval $(call BuildPackage,libvpx-dev))
