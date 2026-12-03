#
# Copyright (C) 2023 Jeffery To
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=python-build
PKG_VERSION:=1.6.1
ifeq ($(NATIVE_BUILD),1)
  PKG_RELEASE:=2
  NATIVE_ALLOW_HOST_ONLY:=1
  PKG_BUILD_DEPENDS:=python3 python-flit-core python-installer python-packaging python-pyproject-hooks
else
  PKG_RELEASE:=1
endif

PYPI_NAME:=build
PKG_HASH:=51cc11666391ab6f092070437ac747002ff46f3e4113a3622177ee6b488bfc53

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>

PKG_HOST_ONLY:=1
HOST_BUILD_DEPENDS:= \
	python3/host \
	python-installer/host \
	python-flit-core/host \
	python-packaging/host \
	python-pyproject-hooks/host

PYTHON3_HOST_BUILD_VARS:=PYTHONPATH=src

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/host-build.mk
include ../python3-package.mk
include ../python3-host-build.mk

define Package/python3-build
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=A simple, correct Python build frontend
  URL:=https://github.com/pypa/build
ifeq ($(NATIVE_BUILD),1)
  DEPENDS:=+python3 +python3-packaging +python3-pyproject-hooks
else
  DEPENDS:=+python3-light +python3-logging
endif
  BUILDONLY:=1
endef

ifeq ($(NATIVE_BUILD),1)
  NATIVE_TOOL_DEPENDS:=python3 python3-flit-core python3-installer python3-packaging python3-pyproject-hooks
  PYTHON3_PKG_BUILD_VARS:=PYTHONPATH=src
endif

define Package/python3-build/description
A simple, correct PEP 517 build frontend.

build will invoke the PEP 517 hooks to build a distribution package. It
is a simple build tool and does not perform any dependency management.
endef

$(eval $(call Py3Package,python3-build))
$(eval $(call BuildPackage,python3-build))
ifneq ($(NATIVE_BUILD),1)
$(eval $(call BuildPackage,python3-build-src))
endif
$(eval $(call HostBuild))
