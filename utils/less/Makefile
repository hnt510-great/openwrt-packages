#
# Copyright (C) 2010-2025 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=less
PKG_VERSION:=710
ifeq ($(NATIVE_BUILD),1)
PKG_RELEASE:=$(or $(NATIVE_PKG_RELEASE),4)
PKG_BUILD_DEPENDS:=ncurses pcre2
else
PKG_RELEASE:=1
endif

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:= @GNU/less \
	https://www.greenwoodsoftware.com/less
PKG_HASH:=d1008fb78dcae1323ddab664bcb352a61f022b1b131bd8018548e021d975ec7a

PKG_LICENSE:=GPL-3.0-or-later
PKG_LICENSE_FILES:=COPYING
PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>
PKG_CPE_ID:=cpe:/a:gnu:less

PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/package.mk

define Package/less
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=Pager program similar to more
  URL:=https://www.greenwoodsoftware.com/less/
ifeq ($(NATIVE_BUILD),1)
  ALTERNATIVES:=300:/usr/bin/less:/usr/libexec/less-gnu
  DEPENDS:=+libncursesw +libpcre2
else
  ALTERNATIVES:=200:/usr/bin/less:/usr/libexec/less-gnu
  DEPENDS:=+libncursesw
endif
  PROVIDES:=less-wide
endef

ifeq ($(NATIVE_BUILD),1)
NATIVE_DEV_DEPENDS:=libncurses-dev libpcre2-dev
NATIVE_CONFIGURE_ARGS += --with-regex=pcre2
endif

define Package/less/description
  Full version of GNU less utility
endef

define Package/less/install
	$(INSTALL_DIR) $(1)/usr/libexec
	$(CP) $(PKG_INSTALL_DIR)/usr/bin/less $(1)/usr/libexec/less-gnu
endef

$(eval $(call BuildPackage,less))
