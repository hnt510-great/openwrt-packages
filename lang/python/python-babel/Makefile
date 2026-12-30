#
# Copyright (C) 2019-2021 CZ.NIC, z. s. p. o. (https://www.nic.cz/)
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=python-babel
PKG_VERSION:=2.18.0
PKG_RELEASE:=1

PYPI_NAME:=babel
PKG_HASH:=b80b99a14bd085fcacfa15c9165f651fbb3406e66cc603abf11c5750937c992d

PKG_MAINTAINER:=Josef Schlehofer <pepe.schlehofer@gmail.com>
PKG_LICENSE:=BSD-3-Clause
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3-build python3-installer python3-setuptools python3-wheel

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

# Clean setuptools output on reconfigure. Upstream make clean deletes the
# CLDR data shipped in the source distribution.
NATIVE_BUILD_DIR:=$(PKG_BUILD_DIR)/build

define Babel/CheckData
	cd "$(PKG_BUILD_DIR)" && for data in babel/global.dat babel/locale-data/*.dat; do \
		test -s "$(PKG_INSTALL_DIR)$(PYTHON3_PKG_DIR)/$$$$data" || { \
			echo "Missing installed Babel data file $$$$data" >&2; exit 1; \
		}; \
	done
endef
Hooks/Install/Post += Babel/CheckData

define Package/python3-babel
  SUBMENU:=Python
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=Internationalization utilities
  URL:=https://babel.pocoo.org/
  DEPENDS:=+python3
endef

define Package/python3-babel/description
  Babel is an integrated collection of utilities that assist in
  internationalizing and localizing Python applications
  with an emphasis on web-based applications.
endef

$(eval $(call Py3Package,python3-babel))
$(eval $(call BuildPackage,python3-babel))
