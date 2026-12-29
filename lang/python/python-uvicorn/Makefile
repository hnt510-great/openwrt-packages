# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-uvicorn
PKG_VERSION:=0.54.0
PKG_RELEASE:=1

PYPI_NAME:=uvicorn
PKG_HASH:=a2e33cbfaa0306f8e6b0c13e0cb89d7d7a2da3e62b90c66e18c33d9807b28620

PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>
PKG_LICENSE:=BSD-3-Clause
PKG_LICENSE_FILES:=LICENSE.md

include ../pypi.mk
NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-hatchling

include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-uvicorn
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Uvicorn
  URL:=https://github.com/Kludex/uvicorn
  DEPENDS:= \
    +python3 \
    +python3-click \
    +python3-h11
endef

define Package/python3-uvicorn/description
  Uvicorn is an ASGI web server implementation for Python.
endef

$(eval $(call Py3Package,python3-uvicorn))
$(eval $(call BuildPackage,python3-uvicorn))
