#
# Copyright (C) 2017 OpenWrt.org
#
# This is free software, licensed under the
# GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=jq
PKG_VERSION:=1.8.2
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://github.com/jqlang/jq/releases/download/$(PKG_NAME)-$(PKG_VERSION)/
PKG_HASH:=71b8d6e8f5fe81f6c6d0d110e3892251f6ce76ed095abd315e26e6e1193af3af

PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:jqlang:jq

PKG_INSTALL:=1

NATIVE_DEV_DEPENDS/full += oniguruma-dev

include $(INCLUDE_DIR)/package.mk

define Package/jq/Default
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=Lightweight and flexible command-line JSON processor
  URL:=https://jqlang.github.io/jq/
endef

define Package/jq
  $(call Package/jq/Default)
  TITLE+= (noregex)
  VARIANT:=noregex
  DEFAULT_VARIANT:=1
endef

define Package/jq/description
  Lightweight and flexible command-line JSON processor.
  This package was compiled without ONIGURUMA regex library.
  match/test/sub and related functions are not available.
endef

define Package/jq-full
  $(call Package/jq/Default)
  TITLE+= (full)
  DEPENDS+=+oniguruma
  VARIANT:=full
  PROVIDES:=jq
endef

define Package/jq-full/description
  Lightweight and flexible command-line JSON processor.
  This package was compiled with ONIGURUMA regex library and has full regex support.
endef

NATIVE_CONFIGURE_ARGS+= \
	--disable-docs \
	--disable-valgrind

ifeq ($(BUILD_VARIANT),full)
  NATIVE_CONFIGURE_ARGS += --with-oniguruma
else
  NATIVE_CONFIGURE_ARGS += --without-oniguruma
endif

define Package/jq/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_DIR) $(1)/usr/lib
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/* $(1)/usr/bin/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libjq.so* $(1)/usr/lib/
endef

Package/jq-full/install = $(Package/jq/install)

$(eval $(call BuildPackage,jq))
$(eval $(call BuildPackage,jq-full))
