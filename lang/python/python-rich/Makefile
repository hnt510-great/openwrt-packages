# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-rich
PKG_VERSION:=13.9.4
PKG_RELEASE:=1

PYPI_NAME:=rich
PKG_HASH:=439594978a49a09530cff7ebc4b5c7103ef57baf48d5ea3184f21d9a2befa098

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-poetry-core

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

# HTTPX 0.28.1 cli requires rich >= 10, < 14. Typer requires >= 12.3.0.
define Package/python3-rich
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Rich text and formatting for terminals
  URL:=https://pypi.org/project/rich/
  DEPENDS:=+python3 +python3-markdown-it-py +python3-pygments
endef

$(eval $(call Py3Package,python3-rich))
$(eval $(call BuildPackage,python3-rich))
