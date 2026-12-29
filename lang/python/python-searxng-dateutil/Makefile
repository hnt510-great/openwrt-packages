# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-searxng-dateutil
DATEUTIL_VERSION:=2.9.0.post0
PKG_VERSION:=$(subst .post,_p,$(DATEUTIL_VERSION))
PKG_RELEASE:=1

PYPI_NAME:=python-dateutil
PKG_SOURCE:=$(PYPI_NAME)-$(DATEUTIL_VERSION).tar.gz
PKG_HASH:=37dd54208da7e1cd875388217d5e00ebd4179249f90fb72437e91a35459a0ad3

PKG_LICENSE:=Apache-2.0 BSD-3-Clause
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools python3-wheel \
	python3-setuptools-scm-build7

include ../pypi.mk
PKG_BUILD_DIR:=$(BUILD_DIR)/pypi/$(PYPI_NAME)-$(DATEUTIL_VERSION)
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

# This release requires setuptools_scm < 8 for its build hooks.
PYTHON3_PKG_WHEEL_VERSION:=$(DATEUTIL_VERSION)
PYTHON3_PKG_BUILD_VARS:=PYTHONPATH=/usr/lib/python3-build/setuptools-scm-7.1.0

define Package/python3-searxng-dateutil
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Date and time utilities for SearXNG
  URL:=https://pypi.org/project/python-dateutil/
  DEPENDS:=+python3 +python3-six
endef

define Package/python3-searxng-dateutil/install
	$(INSTALL_DIR) $(1)/usr/lib/searxng/site-packages
	$(CP) $(PKG_INSTALL_DIR)$(PYTHON3_PKG_DIR)/. $(1)/usr/lib/searxng/site-packages/
endef

$(eval $(call BuildPackage,python3-searxng-dateutil))
