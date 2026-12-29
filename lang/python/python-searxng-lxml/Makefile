# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-searxng-lxml
PKG_VERSION:=6.0.2
PKG_RELEASE:=1

PYPI_NAME:=lxml
PKG_HASH:=cd79f3367bd74b317dda655dc8fcfa304d9eb6e4fb06b7168c5cf27f96e0cd62

PKG_LICENSE:=BSD-3-Clause
PKG_LICENSE_FILES:=LICENSES.txt

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-cython python3-setuptools
NATIVE_DEV_DEPENDS:=python3-dev libxml2-dev libxslt-dev

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-searxng-lxml
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=XML processing for SearXNG
  URL:=https://pypi.org/project/lxml/
  DEPENDS:=+python3 +libxml2 +libxslt +libexslt
endef

define Package/python3-searxng-lxml/install
	$(INSTALL_DIR) $(1)/usr/lib/searxng/site-packages
	$(CP) $(PKG_INSTALL_DIR)$(PYTHON3_PKG_DIR)/. $(1)/usr/lib/searxng/site-packages/
endef

$(eval $(call BuildPackage,python3-searxng-lxml))
