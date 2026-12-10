include $(TOPDIR)/rules.mk

PKG_NAME:=liburing
PKG_VERSION:=2.14
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/axboe/$(PKG_NAME)/tar.gz/$(PKG_NAME)-$(PKG_VERSION)?
PKG_HASH:=5f80964108981c6ad979c735f0b4877d5f49914c2a062f8e88282f26bf61de0c
PKG_BUILD_DIR:=$(BUILD_DIR)/$(PKG_NAME)-$(PKG_NAME)-$(PKG_VERSION)

PKG_MAINTAINER:=Christian Lachner <gladiac@gmail.com>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=COPYING

PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/package.mk

define Package/liburing
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=io_uring library
  URL:=https://git.kernel.dk/cgit/liburing
  DEPENDS:=@KERNEL_IO_URING
endef

define Package/liburing/description
  liburing provides helpers to setup and teardown io_uring instances,
  and also a simplified interface for applications that don't need
  (or want) to deal with the full kernel side implementation.
  For more info on io_uring, please see: https://kernel.dk/io_uring.pdf
endef

NATIVE_CONFIGURE_ARGS:=--prefix=/usr --libdir=/usr/lib --cc=/usr/bin/gcc --use-libc

NATIVE_MAKE_INSTALL_FLAGS:=DESTDIR=/work/destdir

define Package/liburing/install
	$(INSTALL_DIR) $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/liburing.so.* $(1)/usr/lib/
endef

define Package/liburing-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for liburing
  DEPENDS:=+liburing
endef

define Package/liburing-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/include/,liburing.h liburing) $(1)/usr/include/
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/,liburing.so) $(1)/usr/lib/
	$(INSTALL_DATA) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/,liburing*.pc) $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,liburing))
$(eval $(call BuildPackage,liburing-dev))
