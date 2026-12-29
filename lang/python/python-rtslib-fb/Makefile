#
# Copyright (C) 2026 Andreas Hirschauer
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=python-rtslib-fb
PKG_VERSION:=2.2.4
PKG_RELEASE:=2

PYPI_NAME:=rtslib-fb
PYPI_SOURCE_NAME:=rtslib_fb
PKG_HASH:=0084daa651a72b1cacd0eaaf162725df69b991f501cffe87e0f67e99224a7267

PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=COPYING
PKG_MAINTAINER:=Andreas Hirschauer <andi@linux.com>

include ../pypi.mk
NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-hatchling python3-hatch-vcs

include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Build/Prepare
	$(call Build/Prepare/Default)
	# Upstream targetctl imports `rtslib_fb`, but sources are in `rtslib/`.
	[ -e "$(PKG_BUILD_DIR)/rtslib_fb" ] || ln -snf rtslib "$(PKG_BUILD_DIR)/rtslib_fb"
endef

define Package/python3-rtslib-fb
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Python API for the Linux LIO target subsystem
  URL:=https://github.com/open-iscsi/rtslib-fb
  DEPENDS:=+python3 +python3-pyudev
endef

define Package/python3-rtslib-fb/description
 rtslib-fb is a Python object API for configuring the Linux LIO target subsystem.
endef

# RTSRoot() sets the target dbroot to /etc/target and fails if the directory is
# missing. An empty directory in the package would be removed by
# Python3/DeleteEmptyDirs, so create it at install time.
define Package/python3-rtslib-fb/postinst
#!/bin/sh
mkdir -p "$${IPKG_INSTROOT}/etc/target"
endef

$(eval $(call Py3Package,python3-rtslib-fb))
$(eval $(call BuildPackage,python3-rtslib-fb))
