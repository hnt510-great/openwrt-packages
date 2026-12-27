# SPDX-Identifier-License: GPL-2.0-only
#
# Copyright (C) 2022 W. Michael Petullo <mike@flyn.org>

include $(TOPDIR)/rules.mk

PKG_NAME:=flex
PKG_VERSION:=2.7.26
PKG_RELEASE:=1
ifeq ($(NATIVE_BOOTSTRAP_STAGE),m1-host-tools)
  # Use the release configure and generated scanner before autotools exist.
  # Restrict recursion like the daily Makefile.am patch, without regenerating it.
  PATCH_DIR:=patches-m1
  NATIVE_MAKE_FLAGS:=SUBDIRS=src
  NATIVE_MAKE_INSTALL_FLAGS:=SUBDIRS=src
else
  PKG_FIXUP:=autoreconf
  PKG_BUILD_DEPENDS:=autoconf automake libtool bison perl gettext-full
endif

PKG_MAINTAINER:=W. Michael Petullo <mike@flyn.org>
PKG_LICENSE:=BSD-2-Clause
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:flex_project:flex

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://github.com/westes/flex/releases/download/v$(PKG_VERSION)/
PKG_HASH:=418b74589bac73cfedf49730422a8ec6bc20f68ff564e9e65aa9a8873f18f0bc

PKG_INSTALL:=1

include $(INCLUDE_DIR)/package.mk

define Package/flex
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=flex
  URL:=https://github.com/westes/flex
  DEPENDS:=+m4
endef

define Package/flex/description
  flex is a tool for generating scanners: programs which recognize lexical patterns in text
endef

define Package/flex-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=flex (development files)
  URL:=https://github.com/westes/flex
  DEPENDS:=+flex
endef

ifneq ($(NATIVE_BOOTSTRAP_STAGE),m1-host-tools)
  NATIVE_TOOL_DEPENDS:=autoconf automake libtool bison perl gettext-tools
endif
NATIVE_CONFIGURE_ARGS += --enable-shared --disable-static --disable-bootstrap --disable-nls

define Package/flex/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/lib
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/flex $(1)/usr/bin/
	$(LN) flex $(1)/usr/bin/flex++
	$(LN) flex $(1)/usr/bin/lex
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libfl.so.* $(1)/usr/lib/
endef

define Package/flex-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/include/FlexLexer.h $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libfl.so $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libfl.pc $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,flex))
$(eval $(call BuildPackage,flex-dev))
