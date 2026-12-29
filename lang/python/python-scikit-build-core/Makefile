# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-scikit-build-core
PKG_VERSION:=0.11.6
PKG_RELEASE:=1

PYPI_NAME:=scikit-build-core
PYPI_SOURCE_NAME:=scikit_build_core
PKG_HASH:=5982ccd839735be99cfd3b92a8847c6c196692f476c215da84b79d2ad12f9f1b

PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-hatchling python3-hatch-vcs

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-scikit-build-core
  SUBMENU:=Python
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=CMake build backend for Python wheels
  URL:=https://scikit-build-core.readthedocs.io/
  DEPENDS:=+python3 +python3-packaging +python3-pathspec
endef

$(eval $(call Py3Package,python3-scikit-build-core))
$(eval $(call BuildPackage,python3-scikit-build-core))
