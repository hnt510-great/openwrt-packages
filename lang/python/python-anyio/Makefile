# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-anyio
PKG_VERSION:=4.16.0
PKG_RELEASE:=1

PYPI_NAME:=anyio
PKG_HASH:=59bb03251907983d1603d27c3087ddb1e93299ea2163adcdba37899a4fb12ffb

PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

include ../pypi.mk
NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools-scm python3-setuptools

include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-anyio
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Anyio
  URL:=https://github.com/agronholm/anyio
  DEPENDS:= \
    +python3 \
    +python3-idna \
    +python3-typing-extensions
endef

define Package/python3-anyio/description
  High-level concurrency and networking framework on top of asyncio or
  Trio.
endef

$(eval $(call Py3Package,python3-anyio))
$(eval $(call BuildPackage,python3-anyio))
