#
# Copyright (C) 2023 Jeffery To
#
# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-semantic-version
PKG_VERSION:=2.10.0
PKG_RELEASE:=2

PYPI_NAME:=semantic-version
PYPI_SOURCE_NAME:=semantic_version
PKG_HASH:=bdabb6d336998cbb378d4b9db3a4b56a1e3235701dc05ea2690d9a997ed5041c

PKG_LICENSE:=BSD-2-Clause
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>

include ../pypi.mk
NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools

include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-semantic-version
  SUBMENU:=Python
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=Library implementing the 'SemVer' scheme
  URL:=https://github.com/rbarrois/python-semanticversion
  DEPENDS:=+python3
endef

define Package/python3-semantic-version/description
  This small python library provides a few tools to handle SemVer in
  Python. It follows strictly the 2.0.0 version of the SemVer scheme.
endef

$(eval $(call Py3Package,python3-semantic-version))
$(eval $(call BuildPackage,python3-semantic-version))
