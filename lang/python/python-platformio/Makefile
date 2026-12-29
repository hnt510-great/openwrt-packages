# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-platformio
PKG_VERSION:=6.2.0
PKG_RELEASE:=1

PYPI_NAME:=platformio
PKG_HASH:=880ea06734908b3d6c0a96598ca7be572c2b6755585784aa63a201bbdfb8c59d

PKG_MAINTAINER:=Austin Lane <vidplace7@gmail.com>, Alexandru Ardelean <ardeleanalex@gmail.com>
PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=LICENSE

include ../pypi.mk
NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools

include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-platformio
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=PlatformIO
  URL:=https://github.com/platformio/platformio-core
  DEPENDS:= \
    +python3-ajsonrpc \
    +python3 \
    +python3-bottle \
    +python3-click \
    +python3-colorama \
    +python3-marshmallow \
    +python3-pip \
    +python3-pyelftools \
    +python3-pyserial \
    +python3-requests \
    +python3-semantic-version \
    +python3-starlette \
    +python3-tabulate \
    +python3-uvicorn \
    +python3-wsproto
endef

define Package/python3-platformio/description
  PlatformIO is a cross-platform, cross-architecture, multiple framework,
  professional tool for embedded systems engineers and for software
  developers who write applications for embedded products.
endef

$(eval $(call Py3Package,python3-platformio))
$(eval $(call BuildPackage,python3-platformio))
