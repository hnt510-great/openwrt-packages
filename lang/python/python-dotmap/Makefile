# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-dotmap
PKG_VERSION:=1.3.30
PKG_RELEASE:=1

PYPI_NAME:=dotmap
PKG_HASH:=5821a7933f075fb47563417c0e92e0b7c031158b4c9a6a7e56163479b658b368

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE.txt

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-dotmap
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Dictionary with dot notation access
  URL:=https://pypi.org/project/dotmap/
  DEPENDS:=+python3
endef

$(eval $(call Py3Package,python3-dotmap))
$(eval $(call BuildPackage,python3-dotmap))
