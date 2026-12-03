#
# Copyright (C) 2023 Jeffery To
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=python-pyproject-hooks
PKG_VERSION:=1.3.3
ifeq ($(NATIVE_BUILD),1)
  PKG_RELEASE:=2
  NATIVE_ALLOW_HOST_ONLY:=1
  PKG_BUILD_DEPENDS:=python3 python-flit-core python-installer
else
  PKG_RELEASE:=1
endif

PYPI_NAME:=pyproject_hooks
PKG_HASH:=defda19b854fa0d3bd4f76ea4ddcba8abd7dcfcdd585a6690ade050744fc5f43

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>

PKG_HOST_ONLY:=1
HOST_BUILD_DEPENDS:= \
	python3/host \
	python-flit-core/host \
	python-installer/host

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/host-build.mk
include ../python3-package.mk
include ../python3-host-build.mk

define Package/python3-pyproject-hooks
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Wrappers to call pyproject.toml-based build backend hooks
  URL:=https://github.com/pypa/pyproject-hooks
ifeq ($(NATIVE_BUILD),1)
  DEPENDS:=+python3
else
  DEPENDS:=+python3-light
endif
  BUILDONLY:=1
endef

ifeq ($(NATIVE_BUILD),1)
NATIVE_TOOL_DEPENDS:=python3 python3-flit-core python3-installer

define Build/Compile
	$(NATIVE_PKG_RUN) -- /usr/bin/python3 -m flit_core.wheel \
		--outdir /work/src/openwrt-build \
		/work/src
endef
endif

define Package/python3-pyproject-hooks/description
This is a low-level library for calling build-backends in
pyproject.toml-based project. It provides the basic functionality to
help write tooling that generates distribution files from Python
projects.
endef

Host/Compile=$(Py3Host/Compile/Bootstrap)

$(eval $(call Py3Package,python3-pyproject-hooks))
$(eval $(call BuildPackage,python3-pyproject-hooks))
ifneq ($(NATIVE_BUILD),1)
$(eval $(call BuildPackage,python3-pyproject-hooks-src))
endif
$(eval $(call HostBuild))
