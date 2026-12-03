# SPDX-Identifier-License: GPL-2.0-only
#
# Copyright (C) 2022 W. Michael Petullo <mike@flyn.org>

include $(TOPDIR)/rules.mk

PKG_NAME:=bison
PKG_VERSION:=3.8.2
ifeq ($(NATIVE_BUILD),1)
  PKG_RELEASE:=8
else
  PKG_RELEASE:=3
endif

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=@GNU/$(PKG_NAME)
PKG_HASH:=9bba0214ccf7f1079c5d59210045227bcf619519840ebfa80cd3849cff5a5bf2

PKG_MAINTAINER:=W. Michael Petullo <mike@flyn.org>
PKG_LICENSE:=GPL-3.0-or-later
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:gnu:bison

PKG_INSTALL:=1

include $(INCLUDE_DIR)/package.mk

define Package/bison
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=bison
  URL:=https://www.gnu.org/software/bison/
  DEPENDS:=+m4
endef

define Package/bison/description
  Bison is a general-purpose parser generator
endef

ifeq ($(NATIVE_BUILD),1)
  NATIVE_CONFIGURE_ARGS += --enable-threads=posix --disable-nls
  NATIVE_EXTRA_ENV := M4=/usr/bin/m4
else
  CONFIGURE_ARGS += --enable-threads=posix --disable-nls

  define Build/Configure
	$(call Build/Configure/Default)
	# Configure uses host m4 for checks; the installed binary needs target m4.
	$(SED) 's|^#define M4 .*|#define M4 "/usr/bin/m4"|' $(PKG_BUILD_DIR)/lib/config.h
  endef
endif

define Package/bison/install
	$(INSTALL_DIR) $(1)/usr/bin/
	$(CP) \
		$(PKG_INSTALL_DIR)/usr/bin/bison \
		$(1)/usr/bin/
	$(INSTALL_DIR) $(1)/usr/share/bison
	$(CP) $(PKG_INSTALL_DIR)/usr/share/bison/* $(1)/usr/share/bison/
endef

$(eval $(call BuildPackage,bison))
