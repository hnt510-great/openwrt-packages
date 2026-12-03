#
# Copyright (C) 2023 Jeffery To
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=python-build
PKG_VERSION:=1.6.1
PKG_RELEASE:=2
PKG_BUILD_DEPENDS:=python3 python-flit-core python-installer python-packaging python-pyproject-hooks

PYPI_NAME:=build
PKG_HASH:=51cc11666391ab6f092070437ac747002ff46f3e4113a3622177ee6b488bfc53

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-build
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=A simple, correct Python build frontend
  URL:=https://github.com/pypa/build
DEPENDS:=+python3 +python3-packaging +python3-pyproject-hooks
  BUILDONLY:=1
endef

NATIVE_TOOL_DEPENDS:=python3 python3-flit-core python3-installer python3-packaging python3-pyproject-hooks
PYTHON3_PKG_BUILD_VARS:=PYTHONPATH=src

define Package/python3-build/description
A simple, correct PEP 517 build frontend.

build will invoke the PEP 517 hooks to build a distribution package. It
is a simple build tool and does not perform any dependency management.
endef

$(eval $(call Py3Package,python3-build))
$(eval $(call BuildPackage,python3-build))
