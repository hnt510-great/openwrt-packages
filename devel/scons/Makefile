#
# Copyright (C) 2011-2015 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=scons
PKG_VERSION:=4.11.1
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-local-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=@SF/scons
PKG_HASH:=c1f2f57f770631fa07a68969cf29a2ce339a6452c89da4baa27b5e61ab0864c5

PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=scons-LICENSE

include $(INCLUDE_DIR)/package.mk

# The upstream scons-local distribution has no enclosing directory.
TAR_CMD=$(HOST_TAR) -C $(1) $(TAR_OPTIONS)

define Package/scons
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=scons
  URL:=https://scons.org/
  DEPENDS:=+python3
endef

define Package/scons/description
  SCons is an Open Source software construction tool—that is, a
  next-generation build tool. Think of SCons as an improved, cross-platform
  substitute for the classic Make utility with integrated functionality
  similar to autoconf/automake and compiler caches such as ccache. In short,
  SCons is an easier, more reliable and faster way to build software.
endef

define Build/Configure
endef

define Build/Compile
endef

define Package/scons/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/lib/scons
	$(CP) $(PKG_BUILD_DIR)/scons-local-$(PKG_VERSION) $(1)/usr/lib/scons/
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/scons.py $(1)/usr/lib/scons/
	$(SED) '1c#!/usr/bin/python3' $(1)/usr/lib/scons/scons.py
	$(LN) ../lib/scons/scons.py $(1)/usr/bin/scons
	# Keep PlatformIO's tool metadata with the signed distribution. Its
	# upstream version scheme maps SCons 4.11.1 to 4.41101.0.
	$(INSTALL_DATA) ./files/package.json $(1)/usr/lib/scons/
endef

$(eval $(call BuildPackage,scons))
