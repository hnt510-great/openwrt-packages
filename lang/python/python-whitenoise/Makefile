# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-whitenoise
PKG_VERSION:=6.12.0
PKG_RELEASE:=1

PYPI_NAME:=whitenoise
PKG_HASH:=f723ebb76a112e98816ff80fcea0a6c9b8ecde835f8ddda25df7a30a3c2db6ad

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-whitenoise
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Static file serving for WSGI applications
  URL:=https://pypi.org/project/whitenoise/
  DEPENDS:=+python3
endef

$(eval $(call Py3Package,python3-whitenoise))
$(eval $(call BuildPackage,python3-whitenoise))
