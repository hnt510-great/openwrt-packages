#
# Copyright (C) 2008-2015 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=python-yaml
PKG_VERSION:=6.0.3
PKG_RELEASE:=1

PYPI_NAME:=PyYAML
PYPI_SOURCE_NAME:=pyyaml
PKG_HASH:=d76623373421df22fb4cf8817020cbb7ef15c725b9d5e45f17e189bfc384190f

PKG_MAINTAINER:=Josef Schlehofer <pepe.schlehofer@gmail.com>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE
PKG_CPE_ID:=cpe:/a:pyyaml:pyyaml

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

NATIVE_DEV_DEPENDS:=python3-dev libyaml-dev

NATIVE_TOOL_DEPENDS:=python3-build python3-installer python3-setuptools python3-wheel python3-cython

define Package/python3-yaml
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=YAML parser and emitter
  URL:=https://github.com/yaml/pyyaml
  DEPENDS:=+libyaml +python3
endef

define Package/python3-yaml/description
  PyYAML is a YAML parser and emitter for the Python programming language.
endef

PYTHON3_PKG_BUILD_VARS:=PYYAML_FORCE_LIBYAML=1

$(eval $(call Py3Package,python3-yaml))
$(eval $(call BuildPackage,python3-yaml))
