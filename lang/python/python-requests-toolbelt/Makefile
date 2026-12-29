# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-requests-toolbelt
PKG_VERSION:=1.0.0
PKG_RELEASE:=1

PYPI_NAME:=requests-toolbelt
PKG_HASH:=7681a0a3d047012b5bdc0ee37d7f8f07ebe76ab08caeccfc3921ce23c88d5bc6

PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-requests-toolbelt
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Additional utilities for Requests
  URL:=https://pypi.org/project/requests-toolbelt/
  DEPENDS:=+python3 +python3-requests
endef

$(eval $(call Py3Package,python3-requests-toolbelt))
$(eval $(call BuildPackage,python3-requests-toolbelt))
