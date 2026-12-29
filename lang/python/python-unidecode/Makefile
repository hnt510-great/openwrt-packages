# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-unidecode
PKG_VERSION:=1.4.0
PKG_RELEASE:=1

PYPI_NAME:=unidecode
PYPI_SOURCE_NAME:=Unidecode
PKG_HASH:=ce35985008338b676573023acc382d62c264f307c8f7963733405add37ea2b23

PKG_LICENSE:=GPL-2.0-or-later
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

PYTHON3_PKG_WHEEL_NAME:=unidecode

define Package/python3-unidecode
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Transliterate Unicode text to ASCII
  URL:=https://pypi.org/project/unidecode/
  DEPENDS:=+python3
endef

$(eval $(call Py3Package,python3-unidecode))
$(eval $(call BuildPackage,python3-unidecode))
