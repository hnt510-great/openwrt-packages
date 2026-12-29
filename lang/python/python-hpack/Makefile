# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-hpack
PKG_VERSION:=4.2.0
PKG_RELEASE:=1

PYPI_NAME:=hpack
PKG_HASH:=0895cfa3b5531fc65fe439c05eb65144f123bf7a394fcaa56aa423548d8e45c0

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools python3-wheel

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-hpack
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=HPACK compression for HTTP/2
  URL:=https://pypi.org/project/hpack/
  DEPENDS:=+python3
endef

$(eval $(call Py3Package,python3-hpack))
$(eval $(call BuildPackage,python3-hpack))
