#
# Copyright (C) 2025 Alexandru Ardelean <ardeleanalex@gmail.com>
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=python-vcs-versioning
PKG_VERSION:=2.6.0
PKG_RELEASE:=1

PYPI_NAME:=vcs-versioning
PYPI_SOURCE_NAME:=vcs_versioning
PKG_HASH:=22e9159288e2d8bca2fa6f6c31c34c9c66aec157f60e9e526f5d160d2516d60f

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>


include ../pypi.mk
NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools python3-packaging

include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-vcs-versioning
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=core version inference logic for VCS-based versioning
  URL:=https://github.com/pypa/setuptools-scm
  DEPENDS:= \
      +python3 \
      +python3-packaging \
      +python3-typing-extensions

endef

define Package/python3-vcs-versioning/description
vcs-versioning provides the core VCS version inference logic used by
setuptools-scm. It enables other build backends to use the same version
inference without a setuptools dependency.
endef

$(eval $(call Py3Package,python3-vcs-versioning))
$(eval $(call BuildPackage,python3-vcs-versioning))
$(eval $(call BuildPackage,python3-vcs-versioning-src))
