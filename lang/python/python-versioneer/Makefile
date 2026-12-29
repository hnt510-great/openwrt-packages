# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-versioneer
PKG_VERSION:=0.29
PKG_RELEASE:=1

PYPI_NAME:=versioneer
PKG_HASH:=5ab283b9857211d61b53318b7c792cf68e798e765ee17c27ade9f6c924235731

PKG_LICENSE:=Unlicense
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-versioneer
  SUBMENU:=Python
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=Python package versions from version control
  URL:=https://github.com/python-versioneer/python-versioneer
  DEPENDS:=+python3 +python3-setuptools
endef

$(eval $(call Py3Package,python3-versioneer))
$(eval $(call BuildPackage,python3-versioneer))
