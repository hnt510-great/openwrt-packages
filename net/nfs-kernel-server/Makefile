# Copyright (C) 2009-2025 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=nfs-kernel-server
PKG_VERSION:=3.2.1
PKG_RELEASE:=1
PKG_HASH:=a54163d8dd589fc87048c6029011bda101a580c27770a377558be2422a976afb

PKG_SOURCE:=nfs-utils-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=@KERNEL/linux/utils/nfs-utils/$(PKG_VERSION)
MAINTAINER:=John Audia <therealgraysky@proton.me>
PKG_LICENSE:=GPL-2.0-or-later
PKG_CPE_ID:=cpe:/a:linux-nfs:nfs-utils

PKG_BUILD_DIR:=$(BUILD_DIR)/$(if $(BUILD_VARIANT),$(PKG_NAME)-$(BUILD_VARIANT)/)nfs-utils-$(PKG_VERSION)
PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1
PKG_CONFIG_DEPENDS:=CONFIG_IPV6

NATIVE_DEV_DEPENDS:=libevent2-dev libnl-dev util-linux-dev libtirpc-dev libsqlite3-dev \
	libxml2-dev libreadline-dev libkeyutils-dev libdevmapper-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/nls.mk

define Package/nfs-kernel-server/Default
	SECTION:=net
	CATEGORY:=Network
	SUBMENU:=Filesystem
  DEPENDS:=+libblkid +libuuid +libtirpc +libsqlite3 +libxml2 +libnl
	URL:=https://nfs.sourceforge.net/
endef

define Package/nfs-utils/Default
	SECTION:=utils
	CATEGORY:=Utilities
	SUBMENU:=Filesystem
	URL:=https://nfs.sourceforge.net/
endef

define Package/nfs-kernel-server
	$(call Package/nfs-kernel-server/Default)
	TITLE:=Kernel NFS server (NFSv3)
	DEPENDS+= +kmod-fs-nfsd +kmod-fs-nfs +rpcbind +libevent2-core +libreadline
	VARIANT:=v3
	USERID:=nfs:nfs
	CONFLICTS:=nfs-kernel-server-v4
endef

define Package/nfs-kernel-server/description
Kernel NFS server with NFSv3 support
endef

define Package/nfs-kernel-server-v4
	$(call Package/nfs-kernel-server/Default)
	TITLE:=Kernel NFS server (NFSv4.x)
	DEPENDS+= +kmod-fs-nfsd +kmod-fs-nfs +rpcbind +kmod-fs-nfs-v4 +libkeyutils +libdevmapper +libevent2-core +libreadline
	VARIANT:=v4
	PROVIDES:=nfs-kernel-server
	USERID:=nfs:nfs
endef

define Package/nfs-kernel-server-v4/description
Kernel NFS server with NFSv4.x support
endef

define Package/nfs-utils
	$(call Package/nfs-utils/Default)
	TITLE:=NFS mount and umount utils (NFSv3)
  DEPENDS:=+libtirpc +libuuid +libnl-core +libnl-genl
	CONFLICTS:=nfs-utils-v4
	VARIANT:=v3
endef

define Package/nfs-utils/description
Mount/umount utilities for NFSv3
endef

define Package/nfs-utils-v4
	$(call Package/nfs-utils/Default)
	TITLE:=NFS mount and umount utils (NFSv4.x)
  DEPENDS:=+libtirpc +libuuid +libkeyutils +libdevmapper +libnl-core +libnl-genl
	VARIANT:=v4
	PROVIDES:=nfs-utils
endef

define Package/nfs-utils-v4/description
Mount/umount utilities for NFSv4.x
endef

define Package/nfs-kernel-server-utils
	$(call Package/nfs-kernel-server/Default)
	TITLE:=NFS server utils
  DEPENDS:=nfs-kernel-server +libtirpc +libnl-core +libnl-genl
endef

define Package/nfs-kernel-server-utils/description
NFS server utils including showmount and nfsstat
endef

NATIVE_EXTRA_CFLAGS += -Wno-error=implicit-function-declaration \
		-Wno-error=strict-prototypes \
		-Wno-error=incompatible-pointer-types \
		-Wno-error=format-security \
		-Wno-error=undef \
		-Wno-error=missing-include-dirs

NATIVE_CONFIGURE_ARGS += \
	--disable-caps \
	--disable-gss \
	--enable-static \
	--with-rpcgen=internal

ifneq ($(CONFIG_IPV6),y)
	NATIVE_CONFIGURE_ARGS += --disable-ipv6
endif

ifeq ($(BUILD_VARIANT),v3)
	NATIVE_CONFIGURE_ARGS += \
	--disable-nfsdcld \
	--disable-nfsv4server \
	--disable-nfsv4 \
	--disable-nfsv41 \
	--disable-nfsv42 \
	--enable-nfsdctl
endif

ifeq ($(BUILD_VARIANT),v4)
	NATIVE_CONFIGURE_ARGS += \
	--enable-nfsdcld \
	--enable-nfsv4server \
	--disable-ldap \
	--disable-gss \
	--enable-nfsv4 \
	--enable-nfsv41 \
	--enable-nfsv42
endif

# nfs-utils builds tools/rpcgen itself when configured with internal rpcgen.
NATIVE_MAKE_INSTALL_FLAGS+=INSTALLSUID="install -m 4755"

define Package/nfs-kernel-server/conffiles
/etc/exports
/etc/nfs.conf
endef

define Package/nfs-kernel-server-v4/conffiles
/etc/exports
/etc/nfs.conf
endef

define Package/nfs-utils/InstallDev
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/nfsidmap.h $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libnfsidmap.{a,la,so*} $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libnfsidmap.pc $(1)/usr/lib/pkgconfig/
endef

define Package/nfs-kernel-server/install
	$(INSTALL_DIR) $(1)/etc/config $(1)/usr/sbin $(1)/etc/init.d
	$(INSTALL_DATA) ./files/nfsd.exports $(1)/etc/exports
	$(INSTALL_DATA) ./files/nfsd.v3.nfs.conf $(1)/etc/nfs.conf
	$(INSTALL_BIN) ./files/nfsd.v3.init $(1)/etc/init.d/nfsd
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/utils/statd/sm-notify $(1)/usr/sbin/
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/utils/statd/statd $(1)/usr/sbin/rpc.statd
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/utils/nfsd/nfsd $(1)/usr/sbin/rpc.nfsd
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/utils/mountd/mountd $(1)/usr/sbin/rpc.mountd
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/utils/exportfs/exportfs $(1)/usr/sbin/
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/utils/nfsdctl/nfsdctl $(1)/usr/sbin/
endef

define Package/nfs-kernel-server-v4/install
	$(INSTALL_DIR) $(1)/etc/config $(1)/usr/sbin $(1)/etc/init.d
	$(INSTALL_DATA) ./files/nfsd.exports $(1)/etc/exports
	$(INSTALL_DATA) ./files/nfsd.v4.nfs.conf $(1)/etc/nfs.conf
	$(INSTALL_BIN) ./files/nfsd.v4.init $(1)/etc/init.d/nfsd
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/utils/statd/sm-notify $(1)/usr/sbin/
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/utils/nfsd/nfsd $(1)/usr/sbin/rpc.nfsd
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/utils/exportfs/exportfs $(1)/usr/sbin/
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/utils/nfsdcld/nfsdcld $(1)/usr/sbin/
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/sbin/rpc.idmapd $(1)/usr/sbin/
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/sbin/nfsv4.exportd $(1)/usr/sbin/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libnfsidmap.so* $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libnfsidmap/*.so $(1)/usr/lib/
endef

define Package/nfs-utils/install
	$(INSTALL_DIR) $(1)/sbin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/sbin/mount.nfs $(1)/sbin/
	(cd $(1)/sbin; ln -sf mount.nfs umount.nfs)
endef

define Package/nfs-utils-v4/install
	$(INSTALL_DIR) $(1)/sbin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/sbin/mount.nfs $(1)/sbin/
	(cd $(1)/sbin; ln -sf mount.nfs mount.nfs4; ln -sf mount.nfs umount.nfs; ln -sf mount.nfs umount.nfs4)
endef

define Package/nfs-kernel-server-utils/install
	$(INSTALL_DIR) $(1)/usr/sbin
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/utils/showmount/showmount $(1)/usr/sbin
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/utils/nfsstat/nfsstat $(1)/usr/sbin
endef

$(eval $(call BuildPackage,nfs-kernel-server))
$(eval $(call BuildPackage,nfs-kernel-server-v4))
$(eval $(call BuildPackage,nfs-utils))
$(eval $(call BuildPackage,nfs-utils-v4))
$(eval $(call BuildPackage,nfs-kernel-server-utils))
