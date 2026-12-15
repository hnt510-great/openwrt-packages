include $(TOPDIR)/rules.mk

PKG_NAME:=libksba
PKG_VERSION:=1.9.2
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.bz2
PKG_SOURCE_URL:=https://gnupg.org/ftp/gcrypt/$(PKG_NAME)
PKG_HASH:=c7e7cf0fa8c556bcd80758bf2dc842bc023fd07461ea684789029db4252c1122

PKG_MAINTAINER:=Daniel Golle <daniel@makrotopia.org>
PKG_LICENSE:=LGPL-3.0-or-later GPL-2.0-or-later
PKG_LICENSE_FILES:=COPYING.GPLv2 COPYING.GPLv3 COPYING.LGPLv3
PKG_CPE_ID:=cpe:/a:gnupg:libksba

PKG_FIXUP:=autoreconf
PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1

NATIVE_DEV_DEPENDS:=libgpg-error-dev

include $(INCLUDE_DIR)/package.mk

define Package/libksba
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=GnuPG X.509 library
  URL:=https://gnupg.org/software/libksba/index.html
  DEPENDS:=+libgpg-error
endef

define Package/libksba/description
Libksba is a library to make the tasks of working with X.509 certificates, CMS data and related objects more easy. 
endef

define Package/libksba-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libksba
  DEPENDS:=+libksba
endef

define Package/libksba-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/include/ksba.h $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libksba.so $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/ksba.pc $(1)/usr/lib/pkgconfig/
endef

define Package/libksba/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) \
		$(PKG_INSTALL_DIR)/usr/lib/libksba.so.* \
		$(1)/usr/lib/
endef

$(eval $(call BuildPackage,libksba))
$(eval $(call BuildPackage,libksba-dev))
