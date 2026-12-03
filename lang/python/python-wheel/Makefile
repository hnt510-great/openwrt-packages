#
# Copyright (C) 2023 Jeffery To
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=python-wheel
PKG_VERSION:=0.48.0
PKG_RELEASE:=2
PKG_BUILD_DEPENDS:=python3 python-build python-installer python-flit-core

PYPI_NAME:=wheel
PKG_HASH:=94800765601e9171bf5d58d066e640662842bcedcbab982b2c90787a2c987322

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE.txt
PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>
PKG_CPE_ID:=cpe:/a:wheel_project:wheel

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-wheel
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=A built-package format for Python
  URL:=https://github.com/pypa/wheel
DEPENDS:=+python3 +python3-packaging
  BUILDONLY:=1
endef

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-flit-core

define Package/python3-wheel/description
This library is the reference implementation of the Python wheel
packaging standard, as defined in PEP 427.
endef

$(eval $(call Py3Package,python3-wheel))
$(eval $(call BuildPackage,python3-wheel))
