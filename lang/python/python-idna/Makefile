#
# Copyright (C) 2015-2016, 2018-2020, 2023 Jeffery To
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=python-idna
PKG_VERSION:=3.20
PKG_RELEASE:=1

PYPI_NAME:=idna
PKG_HASH:=a7db850025b95ded1eae8a46181a1a6c56c92c96f0e2b005d9ff8dc0210cab44

PKG_LICENSE:=BSD-3-Clause
PKG_LICENSE_FILES:=LICENSE.md
PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>


include ../pypi.mk
NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-flit-core

include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-idna
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=IDNA library
  URL:=https://github.com/kjd/idna
  DEPENDS:=+python3
endef

define Package/python3-idna/description
A library to support the Internationalised Domain Names in Applications
(IDNA) protocol as specified in RFC 5891. This version of the protocol
is often referred to as "IDNA2008" and can produce different results
from the earlier standard from 2003.
endef

$(eval $(call Py3Package,python3-idna))
$(eval $(call BuildPackage,python3-idna))
$(eval $(call BuildPackage,python3-idna-src))
