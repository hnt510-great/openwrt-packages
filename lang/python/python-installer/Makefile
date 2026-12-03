#
# Copyright (C) 2023 Jeffery To
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=python-installer
PKG_VERSION:=1.1.0
ifeq ($(NATIVE_BUILD),1)
  PKG_RELEASE:=2
  NATIVE_ALLOW_HOST_ONLY:=1
  PKG_BUILD_DEPENDS:=python3 python-flit-core
else
  PKG_RELEASE:=1
endif

PYPI_NAME:=installer
PKG_HASH:=5adc0c01ce62d809989e246987cd68944fe5df8af562d0358f65b2ab15cb5de7

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>

PKG_HOST_ONLY:=1
HOST_BUILD_DEPENDS:=python3/host python-flit-core/host

PYTHON3_HOST_INSTALL_VARS:=PYTHONPATH=src

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/host-build.mk
include ../python3-package.mk
include ../python3-host-build.mk

define Package/python3-installer
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=A library for installing Python wheels
  URL:=https://github.com/pypa/installer
ifeq ($(NATIVE_BUILD),1)
  DEPENDS:=+python3
else
  DEPENDS:=+python3-light +python3-urllib
endif
  BUILDONLY:=1
endef

ifeq ($(NATIVE_BUILD),1)
NATIVE_TOOL_DEPENDS:=python3 python3-flit-core
PYTHON3_PKG_INSTALL_VARS:=PYTHONPATH=src

define Build/Compile
	$(NATIVE_PKG_RUN) -- /usr/bin/python3 -m flit_core.wheel \
		--outdir /work/src/openwrt-build \
		/work/src
endef
endif

define Package/python3-installer/description
This is a low-level library for installing a Python package from a wheel
distribution. It provides basic functionality and abstractions for
handling wheels and installing packages from wheels.
endef

Host/Compile=$(Py3Host/Compile/Bootstrap)

$(eval $(call Py3Package,python3-installer))
$(eval $(call BuildPackage,python3-installer))
ifneq ($(NATIVE_BUILD),1)
$(eval $(call BuildPackage,python3-installer-src))
endif
$(eval $(call HostBuild))
