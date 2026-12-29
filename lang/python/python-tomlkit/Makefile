# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-tomlkit
PKG_VERSION:=0.14.0
PKG_RELEASE:=1

PYPI_NAME:=tomlkit
PKG_HASH:=cf00efca415dbd57575befb1f6634c4f42d2d87dbba376128adb42c121b87064

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-poetry-core

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-tomlkit
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Style-preserving TOML reader and writer
  URL:=https://pypi.org/project/tomlkit/
  DEPENDS:=+python3
endef

$(eval $(call Py3Package,python3-tomlkit))
$(eval $(call BuildPackage,python3-tomlkit))
