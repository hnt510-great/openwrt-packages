#
# Copyright (C) 2023 Julien Malik <julien.malik@paraiso.me>
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=borgbackup
PKG_VERSION:=1.4.5
PKG_RELEASE:=1

PYPI_NAME:=borgbackup
PKG_HASH:=4f9a5fe584c504b15485841236750dea16aa7cd2ddbc4a594e9d2ce5c49c4508

PKG_LICENSE:=BSD-3-Clause
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=Julien Malik <julien.malik@paraiso.me>
PKG_CPE_ID:=cpe:/a:borgbackup:borg

include ../../lang/python/pypi.mk
NATIVE_TOOL_DEPENDS += python3-cython python3-pkgconfig python3-setuptools-scm python3 python3-build python3-installer python3-setuptools python3-wheel
NATIVE_DEV_DEPENDS += python3-dev libacl-dev libopenssl-dev liblz4-dev libzstd-dev libxxhash-dev

include $(INCLUDE_DIR)/package.mk
include ../../lang/python/python3-package.mk

define Package/borgbackup
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=Deduplicated, encrypted, authenticated and compressed backups
  URL:=https://github.com/borgbackup/borg
  DEPENDS:= \
      +python3 \
      +python3-msgpack \
      +python3-packaging \
      +libacl \
      +libopenssl \
      +liblz4 \
      +libzstd \
      +libxxhash
endef

define Package/borgbackup/description
  BorgBackup (short: Borg) is a deduplicating backup program.
  Optionally, it supports compression and authenticated encryption.

  The main goal of Borg is to provide an efficient and secure way to backup data.
  The data deduplication technique used makes Borg suitable for daily backups since only changes are stored. The authenticated encryption technique makes it suitable for backups to not fully trusted targets.
endef

$(eval $(call Py3Package,borgbackup))
$(eval $(call BuildPackage,borgbackup))
