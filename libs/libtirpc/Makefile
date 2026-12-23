include $(TOPDIR)/rules.mk

PKG_NAME:=libtirpc
PKG_VERSION:=1.3.8
PKG_RELEASE:=1

PKG_SOURCE_URL:=@SF/libtirpc
PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.bz2
PKG_HASH:=8839959bfcc7a0f4c609d8e4f53f1c67ae33de23775ec35beb39ff15adf11920

PKG_LICENSE:=BSD-3-Clause
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:libtirpc_project:libtirpc

PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1
HOST_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/package.mk

define Package/libtirpc
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=Library TI RPC for RPC bindings
  URL:=http://libtirpc.sourceforge.net/
  DEPENDS:=+libpthread
endef

NATIVE_CONFIGURE_ARGS += --disable-gssapi --enable-rpcdb
NATIVE_EXTRA_CFLAGS += -DGQ

define Package/libtirpc/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libtirpc.so.* $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/etc
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/etc/netconfig $(1)/etc/
endef

define Package/libtirpc-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libtirpc
  DEPENDS:=+libtirpc
endef

define Package/libtirpc-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/include/,tirpc) $(1)/usr/include/
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/,libtirpc.so) $(1)/usr/lib/
	$(INSTALL_DATA) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/,libtirpc.pc) $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,libtirpc))
$(eval $(call BuildPackage,libtirpc-dev))
