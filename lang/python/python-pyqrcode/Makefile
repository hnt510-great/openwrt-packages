# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-pyqrcode
PKG_VERSION:=1.2.1
PKG_RELEASE:=1

PYPI_NAME:=pyqrcode
PYPI_SOURCE_NAME:=PyQRCode
PKG_HASH:=fdbf7634733e56b72e27f9bce46e4550b75a3a2c420414035cae9d9d26b234d5

PKG_LICENSE:=BSD-3-Clause
PKG_LICENSE_FILES:=setup.py

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

PYTHON3_PKG_WHEEL_NAME:=pyqrcode

define Package/python3-pyqrcode
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=QR code generator
  URL:=https://pypi.org/project/pyqrcode/
  DEPENDS:=+python3
endef

$(eval $(call Py3Package,python3-pyqrcode))
$(eval $(call BuildPackage,python3-pyqrcode))
