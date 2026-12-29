# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-httpx-socks
PKG_VERSION:=0.10.0
PKG_RELEASE:=1

PYPI_NAME:=httpx-socks
PYPI_SOURCE_NAME:=httpx_socks
PKG_HASH:=e232e31174de79cc79ca7174bbc159aabb4b95e0ff5cc2d894d33f6cbe1a1096

PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=LICENSE.txt

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-httpx-socks
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=SOCKS transports for HTTPX with asyncio
  URL:=https://pypi.org/project/httpx-socks/
  DEPENDS:=+python3 +python3-async-timeout +python3-httpcore +python3-httpx +python3-socks
endef

$(eval $(call Py3Package,python3-httpx-socks))
$(eval $(call BuildPackage,python3-httpx-socks))
