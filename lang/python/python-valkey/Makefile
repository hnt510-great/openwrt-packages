# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-valkey
PKG_VERSION:=6.1.1
PKG_RELEASE:=1

PYPI_NAME:=valkey
PKG_HASH:=5880792990c6c2b5eb604a5ed5f98f300880b6dd92d123819b66ed54bb259731

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-valkey
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Python client for Valkey
  URL:=https://pypi.org/project/valkey/
  DEPENDS:=+python3
endef

$(eval $(call Py3Package,python3-valkey))
$(eval $(call BuildPackage,python3-valkey))
