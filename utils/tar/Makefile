#
# Copyright (C) 2008-2017 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=tar
PKG_VERSION:=1.35
PKG_RELEASE:=$(or $(NATIVE_PKG_RELEASE),1)

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=@GNU/tar
PKG_HASH:=4d62ff37342ec7aed748535323930c7cf94acf71c3591882b26a7ea50f3edc16

PKG_MAINTAINER:=Álvaro Fernández Rojas <noltari@gmail.com>
PKG_LICENSE:=GPL-3.0-or-later
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:gnu:tar

PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1
PKG_CONFIG_DEPENDS:= \
	CONFIG_PACKAGE_TAR_POSIX_ACL \
	CONFIG_PACKAGE_TAR_XATTR \
	CONFIG_PACKAGE_TAR_BZIP2 \
	CONFIG_PACKAGE_TAR_GZIP \
	CONFIG_PACKAGE_TAR_XZ \
	CONFIG_PACKAGE_TAR_ZSTD

include $(INCLUDE_DIR)/package.mk

# The bootstrap root needs a complete archiver before profile selection.
ifneq ($(filter m1 m1-host-tools,$(NATIVE_BOOTSTRAP_STAGE)),)
  TAR_RUNTIME_DEPENDS:=+libacl +libattr
  NATIVE_DEV_DEPENDS:=libacl-dev libattr-dev
  tar_enabled = 1
else
  TAR_RUNTIME_DEPENDS:=+PACKAGE_TAR_POSIX_ACL:libacl +PACKAGE_TAR_XATTR:libattr
  NATIVE_DEV_DEPENDS:=PACKAGE_TAR_POSIX_ACL:libacl-dev PACKAGE_TAR_XATTR:libattr-dev
  tar_enabled = $(CONFIG_PACKAGE_TAR_$(1))
endif

define Package/tar
  SECTION:=utils
  CATEGORY:=Utilities
  DEPENDS:=$(TAR_RUNTIME_DEPENDS)
  ALTERNATIVES:=300:/usr/bin/tar:/usr/libexec/tar-gnu
  TITLE:=GNU tar
  URL:=https://www.gnu.org/software/tar/
endef

define Package/tar/config
	config PACKAGE_TAR_POSIX_ACL
		bool "tar: Enable POSIX ACL support"
		default y if USE_FS_ACL_ATTR
		default n

	config PACKAGE_TAR_XATTR
		bool "tar: Enable extended attribute (xattr) support"
		default y if USE_FS_ACL_ATTR
		default n

	config PACKAGE_TAR_BZIP2
		bool "tar: Enable seamless bzip2 support"
		default y

	config PACKAGE_TAR_GZIP
		bool "tar: Enable seamless gzip support. Needed for sysupgrade."
		default y

	config PACKAGE_TAR_XZ
		bool "tar: Enable seamless xz support"
		default y

	config PACKAGE_TAR_ZSTD
		bool "tar: Enable seamless zstd support"
		default y
endef

define Package/tar/description
	Tar is a program for packaging a set of files as a
	single archive in tar format.
endef

NATIVE_CONFIGURE_ARGS += \
	$(if $(call tar_enabled,POSIX_ACL),--with,--without)-posix-acls \
	$(if $(call tar_enabled,XATTR),--with,--without)-xattrs \
	$(if $(call tar_enabled,BZIP2),--with-bzip2=bzip2,--without-bzip2) \
	$(if $(call tar_enabled,GZIP),--with-gzip=gzip,--without-gzip) \
	$(if $(call tar_enabled,XZ),--with-xz=xz,--without-xz) \
	$(if $(call tar_enabled,ZSTD),--with-zstd=zstd,--without-zstd) \
	--without-compress \
	--without-lzip \
	--without-lzma \
	--without-lzop \
	--without-selinux \
	--disable-rpath

define Package/tar/install
	$(INSTALL_DIR) $(1)/usr/libexec
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/tar $(1)/usr/libexec/tar-gnu
endef

$(eval $(call BuildPackage,tar))
