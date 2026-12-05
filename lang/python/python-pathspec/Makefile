#
# Copyright (C) 2023 Jeffery To
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=python-pathspec
PKG_VERSION:=1.1.1
PKG_RELEASE:=1

PYPI_NAME:=pathspec
PKG_HASH:=17db5ecd524104a120e173814c90367a96a98d07c45b2e10c2f3919fff91bf5a

PKG_LICENSE:=MPL-2.0
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>


include ../pypi.mk
NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-flit-core

include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-pathspec
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=gitignore style pattern matching of file paths
  URL:=https://github.com/cpburnz/python-pathspec
  DEPENDS:=+python3

endef

define Package/python3-pathspec/description
pathspec is a utility library for pattern matching of file paths. So far
this only includes Git's wildmatch pattern matching which itself is
derived from Rsync's wildmatch. Git uses wildmatch for its gitignore
files.
endef

$(eval $(call Py3Package,python3-pathspec))
$(eval $(call BuildPackage,python3-pathspec))
$(eval $(call BuildPackage,python3-pathspec-src))
