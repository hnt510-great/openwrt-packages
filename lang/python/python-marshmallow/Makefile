# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-marshmallow
PKG_VERSION:=4.3.1
PKG_RELEASE:=1

PYPI_NAME:=marshmallow
PKG_HASH:=fb6b8048af08d4ab061610d5b7d3696a7e4c95337dbda880edb9f95812cabc20

PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

include ../pypi.mk
NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-flit-core

include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-marshmallow
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Marshmallow
  URL:=https://github.com/marshmallow-code/marshmallow
  DEPENDS:= \
    +python3 \
    +python3-packaging
endef

define Package/python3-marshmallow/description
  A lightweight library for converting complex datatypes to and from native
  Python datatypes.
endef

$(eval $(call Py3Package,python3-marshmallow))
$(eval $(call BuildPackage,python3-marshmallow))
