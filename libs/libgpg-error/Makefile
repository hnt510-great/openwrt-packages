#
# Copyright (C) 2005-2011 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=libgpg-error
PKG_VERSION:=1.61
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.bz2
PKG_SOURCE_URL:=https://www.gnupg.org/ftp/gcrypt/libgpg-error \
		https://mirrors.dotsrc.org/gcrypt/libgpg-error
PKG_HASH:=7a85413f2bc354f4f8aa832b718af122e48965e9e0eb9012ee659c13c6385c93

PKG_MAINTAINER:=W. Michael Petullo <mike@flyn.org>
PKG_LICENSE:=LGPL-2.1-or-later
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:gnupg:libgpg-error

PKG_FIXUP:=autoreconf
PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/package.mk

define Package/libgpg-error
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=GnuPG error handling helper library
  URL:=https://www.gnupg.org/related_software/libgpg-error/
endef

define Package/libgpg-error/description
	An helper library for common error codes and descriptions.
	This is a library that defines common error values for all GnuPG
	components. Among these are GPG, GPGSM, GPGME, GPG-Agent, libgcrypt,
	Libksba, DirMngr, Pinentry, SmartCard Daemon and possibly more in the
	future.
endef

NATIVE_CONFIGURE_ARGS += \
	--enable-shared \
	--disable-static \
	--enable-install-gpg-error-config \
	--disable-doc \
	--disable-languages \
	--disable-rpath \
	--disable-tests

define Package/libgpg-error/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) \
		$(PKG_INSTALL_DIR)/usr/lib/libgpg-error.so.* \
		$(1)/usr/lib/
endef

define Package/libgpg-error-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libgpg-error
  DEPENDS:=+libgpg-error
endef

define Package/libgpg-error-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig $(1)/usr/share/aclocal $(1)/usr/bin
	$(INSTALL_DATA) $(addprefix $(PKG_INSTALL_DIR)/usr/include/,gpg-error.h gpgrt.h) $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libgpg-error.so $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/gpg-error.pc $(1)/usr/lib/pkgconfig/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/share/aclocal/*.m4 $(1)/usr/share/aclocal/
	$(INSTALL_BIN) $(addprefix $(PKG_INSTALL_DIR)/usr/bin/,gpg-error-config gpgrt-config) $(1)/usr/bin/
endef

$(eval $(call BuildPackage,libgpg-error))
$(eval $(call BuildPackage,libgpg-error-dev))
