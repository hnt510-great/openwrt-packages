# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-cloudscraper
PKG_VERSION:=1.2.71
PKG_RELEASE:=1

PYPI_NAME:=cloudscraper
PKG_HASH:=429c6e8aa6916d5bad5c8a5eac50f3ea53c9ac22616f6cb21b18dcc71517d0d3

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-cloudscraper
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=HTTP client based on Requests
  URL:=https://pypi.org/project/cloudscraper/
  DEPENDS:=+python3 +python3-pyparsing +python3-requests +python3-requests-toolbelt
endef

$(eval $(call Py3Package,python3-cloudscraper))
$(eval $(call BuildPackage,python3-cloudscraper))
