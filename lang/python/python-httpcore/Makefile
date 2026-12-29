# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-httpcore
PKG_VERSION:=1.0.9
PKG_RELEASE:=1

PYPI_NAME:=httpcore
PKG_HASH:=6e34463af53fd2ab5d807f399a9b45ea31c3dfa2276f15a2c3f00afff6e176e8

PKG_LICENSE:=BSD-3-Clause
PKG_LICENSE_FILES:=LICENSE.md

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-hatchling \
	python3-hatch-fancy-pypi-readme

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-httpcore
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Low-level HTTP client
  URL:=https://pypi.org/project/httpcore/
  DEPENDS:=+python3 +python3-certifi +python3-h11
endef

$(eval $(call Py3Package,python3-httpcore))
$(eval $(call BuildPackage,python3-httpcore))
