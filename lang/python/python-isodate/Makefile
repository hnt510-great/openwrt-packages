# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-isodate
PKG_VERSION:=0.7.2
PKG_RELEASE:=1

PYPI_NAME:=isodate
PKG_HASH:=4cd1aa0f43ca76f4a6c6c0292a85f40b35ec2e43e315b59f06e6d32171a953e6

PKG_LICENSE:=BSD-3-Clause
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools \
	python3-setuptools-scm

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-isodate
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=ISO 8601 date, time and duration parser
  URL:=https://pypi.org/project/isodate/
  DEPENDS:=+python3
endef

$(eval $(call Py3Package,python3-isodate))
$(eval $(call BuildPackage,python3-isodate))
