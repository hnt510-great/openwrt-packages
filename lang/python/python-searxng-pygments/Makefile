# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-searxng-pygments
PKG_VERSION:=2.19.2
PKG_RELEASE:=1

PYPI_NAME:=pygments
PKG_HASH:=636cb2477cec7f8952536970bc533bc43743542f70392ae026374600add5b887

PKG_LICENSE:=BSD-2-Clause
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-hatchling

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-searxng-pygments
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Syntax highlighting for SearXNG
  URL:=https://pypi.org/project/pygments/
  DEPENDS:=+python3
endef

define Package/python3-searxng-pygments/install
	$(INSTALL_DIR) $(1)/usr/lib/searxng/site-packages
	$(CP) $(PKG_INSTALL_DIR)$(PYTHON3_PKG_DIR)/. $(1)/usr/lib/searxng/site-packages/
endef

$(eval $(call BuildPackage,python3-searxng-pygments))
