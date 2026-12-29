# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-httpx
PKG_VERSION:=0.28.1
PKG_RELEASE:=1

PYPI_NAME:=httpx
PKG_HASH:=75e98c5f16b0f35b567856f597f06ff2270a374470a5c2392242528e3e3e42fc

PKG_LICENSE:=BSD-3-Clause
PKG_LICENSE_FILES:=LICENSE.md

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-hatchling \
	python3-hatch-fancy-pypi-readme

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

# The wheel includes the httpx console script. Install both cli and http2 extras.
define Package/python3-httpx
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=HTTP client with HTTP/2 and command-line support
  URL:=https://pypi.org/project/httpx/
  DEPENDS:=+python3 +python3-anyio +python3-certifi +python3-click +python3-h2 \
    +python3-httpcore +python3-idna +python3-pygments +python3-rich
endef

$(eval $(call Py3Package,python3-httpx))
$(eval $(call BuildPackage,python3-httpx))
