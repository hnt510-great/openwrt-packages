# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-annotated-doc
PKG_VERSION:=0.0.7
PKG_RELEASE:=1

PYPI_NAME:=annotated-doc
PYPI_SOURCE_NAME:=annotated_doc
PKG_HASH:=0a30ef8f5322a4173720ae6712dc9a5e58f5a19868f3f167b4b5778db066c2b5

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-pdm-backend

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-annotated-doc
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Documentation metadata for Python type annotations
  URL:=https://pypi.org/project/annotated-doc/
  DEPENDS:=+python3
endef

$(eval $(call Py3Package,python3-annotated-doc))
$(eval $(call BuildPackage,python3-annotated-doc))
