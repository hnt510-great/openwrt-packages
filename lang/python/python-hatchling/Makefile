#
# Copyright (C) 2023 Jeffery To
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=python-hatchling
PKG_VERSION:=1.33.0
PKG_RELEASE:=1

PYPI_NAME:=hatchling
PKG_HASH:=4c422bd4d554fcff5de5b73e9596f85e41e9f97f7e553d8f7595ecb31a627bef

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE.txt
PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>


include ../pypi.mk
NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-pathspec python3-pluggy python3-trove-classifiers python3-packaging

include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-hatchling
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Modern, extensible Python build backend
  URL:=https://hatch.pypa.io/latest/
  DEPENDS:= \
      +python3 \
      +python3-packaging \
      +python3-pathspec \
      +python3-pluggy \
      +python3-trove-classifiers

endef

define Package/python3-hatchling/description
This is the extensible, standards compliant build backend used by Hatch.
endef

$(eval $(call Py3Package,python3-hatchling))
$(eval $(call BuildPackage,python3-hatchling))
$(eval $(call BuildPackage,python3-hatchling-src))
