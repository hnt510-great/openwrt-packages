#
# Copyright (C) 2020-2021 CZ.NIC, z. s. p. o. (https://www.nic.cz/)
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#
include $(TOPDIR)/rules.mk

PKG_NAME:=python-packaging
PKG_VERSION:=26.3
ifeq ($(NATIVE_BUILD),1)
  PKG_RELEASE:=2
else
  PKG_RELEASE:=1
endif

PYPI_NAME:=packaging
PKG_HASH:=94edc256424af38762eb31306eed28beb9f0efc50a8837492c9d6fd6004aed79

PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>
PKG_LICENSE:=Apache-2.0 BSD-2-Clause
PKG_LICENSE_FILES:=LICENSE.APACHE LICENSE.BSD

ifeq ($(NATIVE_BUILD),1)
  PKG_BUILD_DEPENDS:=python3 python-flit-core python-installer
else
  PKG_BUILD_DEPENDS:=python-flit-core/host
endif
HOST_BUILD_DEPENDS:=python3/host python-flit-core/host python-installer/host

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/host-build.mk
include ../python3-package.mk
include ../python3-host-build.mk

define Package/python3-packaging
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Core utilities for Python packages
  URL:=https://github.com/pypa/packaging
ifeq ($(NATIVE_BUILD),1)
  DEPENDS:=+python3
else
  DEPENDS:=+python3-light +python3-urllib +python3-logging
endif
endef

ifeq ($(NATIVE_BUILD),1)
NATIVE_TOOL_DEPENDS:=python3 python3-flit-core python3-installer

define Build/Compile
	$(NATIVE_PKG_RUN) -- /usr/bin/python3 -m flit_core.wheel \
		--outdir /work/src/openwrt-build \
		/work/src
endef
endif

define Package/python3-packaging/description
  The packaging project includes version handling, specifiers,
  markers, requirements, tags, utilities.
endef

Host/Compile=$(Py3Host/Compile/Bootstrap)

$(eval $(call Py3Package,python3-packaging))
$(eval $(call BuildPackage,python3-packaging))
ifneq ($(NATIVE_BUILD),1)
$(eval $(call BuildPackage,python3-packaging-src))
endif
$(eval $(call HostBuild))
