# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-socks
PKG_VERSION:=2.8.1
PKG_RELEASE:=1

PYPI_NAME:=python-socks
PYPI_SOURCE_NAME:=python_socks
PKG_HASH:=698daa9616d46dddaffe65b87db222f2902177a2d2b2c0b9a9361df607ab3687

PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=LICENSE.txt

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-socks
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=SOCKS and HTTP CONNECT client
  URL:=https://pypi.org/project/python-socks/
  DEPENDS:=+python3
endef

$(eval $(call Py3Package,python3-socks))
$(eval $(call BuildPackage,python3-socks))
