# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-h2
PKG_VERSION:=4.4.1
PKG_RELEASE:=1

PYPI_NAME:=h2
PKG_HASH:=4e866ffb1a869ae14dd9b5e6beb5c24a13da0495ad72b65925ded182521c1516

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools python3-wheel

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-h2
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=HTTP/2 protocol stack
  URL:=https://pypi.org/project/h2/
  DEPENDS:=+python3 +python3-hpack +python3-hyperframe
endef

$(eval $(call Py3Package,python3-h2))
$(eval $(call BuildPackage,python3-h2))
