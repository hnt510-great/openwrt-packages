# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-wcwidth
PKG_VERSION:=0.2.14
PKG_RELEASE:=1

PYPI_NAME:=wcwidth
PKG_HASH:=4d478375d31bc5395a3c55c40ccdf3354688364cd61c4f6adacaa9215d0b3605

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-wcwidth
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Determine the terminal width of Unicode characters
  URL:=https://pypi.org/project/wcwidth/
  DEPENDS:=+python3
endef

$(eval $(call Py3Package,python3-wcwidth))
$(eval $(call BuildPackage,python3-wcwidth))
