# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-pytap2
PKG_VERSION:=2.3.0
PKG_RELEASE:=1

PYPI_NAME:=pytap2
PKG_HASH:=5a90d7b7c7107a438e53c7b27c1baadffe72889ada6024c02d19801fece2c383

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE.txt

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools python3-wheel

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-pytap2
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Linux TUN/TAP device interface
  URL:=https://pypi.org/project/pytap2/
  DEPENDS:=+python3 +kmod-tun +net-tools-ifconfig
endef

$(eval $(call Py3Package,python3-pytap2))
$(eval $(call BuildPackage,python3-pytap2))
