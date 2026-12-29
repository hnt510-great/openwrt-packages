#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=talloc
PKG_VERSION:=2.4.2
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://www.samba.org/ftp/talloc
PKG_HASH:=85ecf9e465e20f98f9950a52e9a411e14320bc555fa257d87697b7e7a9b1d8a6

PKG_MAINTAINER:=Ted Hess <thess@kitschensync.net>
PKG_LICENSE:=LGPL-3.0-or-later

PKG_BUILD_PARALLEL:=0

NATIVE_TOOL_DEPENDS += python3

NATIVE_DEV_DEPENDS += libattr-dev

include $(INCLUDE_DIR)/package.mk

define Package/libtalloc
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=Core memory allocator used in Samba
  DEPENDS:=$(ICONV_DEPENDS) +libattr
  URL:=https://talloc.samba.org/talloc/doc/html/index.html
endef

define Package/libtalloc/description
  talloc is a hierarchical, reference counted memory pool system with destructors.
endef

NATIVE_EXTRA_ENV += PYTHONHASHSEED=1

define Build/Configure
	$(NATIVE_PKG_RUN) -- ./buildtools/bin/waf configure \
		--prefix=/usr --libdir=/usr/lib --sysconfdir=/etc --localstatedir=/var \
		--disable-python --disable-rpath --disable-rpath-install
endef

define Build/Compile
	$(NATIVE_PKG_RUN) -- ./buildtools/bin/waf build -j$(NATIVE_PKG_JOBS)
endef

define Build/Install
	$(NATIVE_PKG_RUN) -- ./buildtools/bin/waf install --destdir=/work/destdir
endef

define Package/libtalloc/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libtalloc.so.* $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libtalloc))

define Package/libtalloc-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libtalloc
  DEPENDS:=+libtalloc
endef

define Package/libtalloc-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/talloc.h $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libtalloc.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/talloc.pc $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,libtalloc-dev))
