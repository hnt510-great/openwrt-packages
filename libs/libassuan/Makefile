include $(TOPDIR)/rules.mk

PKG_NAME:=libassuan
PKG_VERSION:=3.0.2
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.bz2
PKG_SOURCE_URL:=https://gnupg.org/ftp/gcrypt/$(PKG_NAME)
PKG_HASH:=d2931cdad266e633510f9970e1a2f346055e351bb19f9b78912475b8074c36f6

PKG_MAINTAINER:=Daniel Golle <daniel@makrotopia.org>
PKG_LICENSE:=LGPL-2.1-or-later
PKG_LICENSE_FILES:=COPYING COPYING.LIB

PKG_FIXUP:=autoreconf
PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1

NATIVE_DEV_DEPENDS:=libgpg-error-dev

include $(INCLUDE_DIR)/package.mk


define Package/libassuan
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=GnuPG IPC library
  URL:=https://gnupg.org/software/libassuan/index.html
  DEPENDS:=+libgpg-error
endef

define Package/libassuan/description
Libassuan is a small library implementing the so-called Assuan
protocol. This protocol is used for IPC between most newer GnuPG
components. Both, server and client side functions are provided. 
endef

define Package/libassuan/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) \
		$(PKG_INSTALL_DIR)/usr/lib/libassuan.so.* \
		$(1)/usr/lib/
endef

define Package/libassuan-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libassuan
  DEPENDS:=+libassuan +libgpg-error-dev
endef

define Package/libassuan-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig $(1)/usr/share/aclocal $(1)/usr/bin
	$(INSTALL_DATA) $(addprefix $(PKG_INSTALL_DIR)/usr/include/,assuan.h) $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libassuan.so $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libassuan.pc $(1)/usr/lib/pkgconfig/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/share/aclocal/*.m4 $(1)/usr/share/aclocal/
	$(INSTALL_BIN) $(addprefix $(PKG_INSTALL_DIR)/usr/bin/,libassuan-config) $(1)/usr/bin/
endef

$(eval $(call BuildPackage,libassuan))
$(eval $(call BuildPackage,libassuan-dev))
