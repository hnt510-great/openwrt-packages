#
# Copyright (C) 2023 Jeffery To
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=python-setuptools-scm
PKG_VERSION:=10.3.4
PKG_RELEASE:=1

PYPI_NAME:=setuptools-scm
PYPI_SOURCE_NAME:=setuptools_scm
PKG_HASH:=a69f28bfc245608781205e912faae437c2b2165773afa4e7b979d77447a69dd2

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>


include ../pypi.mk
NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools python3-vcs-versioning

include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-setuptools-scm
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=the blessed package to manage your versions by scm tags
  URL:=https://github.com/pypa/setuptools_scm
  DEPENDS:= \
      +python3 \
      +python3-vcs-versioning \
      +python3-packaging \
      +python3-setuptools \
      +python3-typing-extensions

endef

define Package/python3-setuptools-scm/description
setuptools_scm extracts Python package versions from git or hg metadata
instead of declaring them as the version argument or in a SCM managed
file.

Additionally setuptools_scm provides setuptools with a list of files
that are managed by the SCM (i.e. it automatically adds all of the
SCM-managed files to the sdist). Unwanted files must be excluded by
discarding them via MANIFEST.in.
endef

$(eval $(call Py3Package,python3-setuptools-scm))
$(eval $(call BuildPackage,python3-setuptools-scm))
$(eval $(call BuildPackage,python3-setuptools-scm-src))
