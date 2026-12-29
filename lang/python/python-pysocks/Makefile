# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-pysocks
PKG_VERSION:=1.7.1
PKG_RELEASE:=1

PYPI_NAME:=pysocks
PYPI_SOURCE_NAME:=PySocks
PKG_HASH:=3f8804571ebe159c380ac6de37643bb4685970655d3bba243530d6558b799aa0

PKG_LICENSE:=BSD-3-Clause
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

PYTHON3_PKG_WHEEL_NAME:=pysocks

define Package/python3-pysocks
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=SOCKS client library
  URL:=https://pypi.org/project/pysocks/
  DEPENDS:=+python3
endef

$(eval $(call Py3Package,python3-pysocks))
$(eval $(call BuildPackage,python3-pysocks))
