# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-typer
PKG_VERSION:=0.24.1
PKG_RELEASE:=1

PYPI_NAME:=typer
PKG_HASH:=e39b4732d65fbdcde189ae76cf7cd48aeae72919dea1fdfc16593be016256b45

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-pdm-backend

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-typer
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Type-hint based command-line applications
  URL:=https://pypi.org/project/typer/
  DEPENDS:=+python3 +python3-annotated-doc +python3-click +python3-rich +python3-shellingham
endef

$(eval $(call Py3Package,python3-typer))
$(eval $(call BuildPackage,python3-typer))
