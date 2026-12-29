# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-searxng-typing-extensions
PKG_VERSION:=4.15.0
PKG_RELEASE:=1

PYPI_NAME:=typing-extensions
PYPI_SOURCE_NAME:=typing_extensions
PKG_HASH:=0cea48d173cc12fa28ecabc3b837ea3cf6f38c6d1136f85cbaaf598984861466

PKG_LICENSE:=PSF-2.0
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-flit-core

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-searxng-typing-extensions
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Python type hints for SearXNG
  URL:=https://pypi.org/project/typing-extensions/
  DEPENDS:=+python3
endef

define Package/python3-searxng-typing-extensions/install
	$(INSTALL_DIR) $(1)/usr/lib/searxng/site-packages
	$(CP) $(PKG_INSTALL_DIR)$(PYTHON3_PKG_DIR)/. $(1)/usr/lib/searxng/site-packages/
endef

$(eval $(call BuildPackage,python3-searxng-typing-extensions))
