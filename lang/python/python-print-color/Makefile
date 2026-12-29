# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-print-color
PKG_VERSION:=0.4.8
PKG_RELEASE:=1

PYPI_NAME:=print-color
PYPI_SOURCE_NAME:=print_color
PKG_HASH:=20e4c7c565c0359d980513a9e0cde4a59a468e5ffee904b5e4614c721319c8a3

PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-print-color
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Color output for terminal applications
  URL:=https://pypi.org/project/print-color/
  DEPENDS:=+python3
endef

$(eval $(call Py3Package,python3-print-color))
$(eval $(call BuildPackage,python3-print-color))
