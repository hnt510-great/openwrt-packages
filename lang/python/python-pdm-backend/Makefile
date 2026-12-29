# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-pdm-backend
PKG_VERSION:=2.5.0
PKG_RELEASE:=1

PYPI_NAME:=pdm-backend
PYPI_SOURCE_NAME:=pdm_backend
PKG_HASH:=7953b994563d3151755e3364b9d0cfe817ed0eaecdf27c8f777f412d26bcd98a

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-pdm-backend
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=PEP 517 build backend for PDM projects
  URL:=https://pypi.org/project/pdm-backend/
  DEPENDS:=+python3
endef

$(eval $(call Py3Package,python3-pdm-backend))
$(eval $(call BuildPackage,python3-pdm-backend))
