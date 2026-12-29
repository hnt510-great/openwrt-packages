# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-searxng-anyio
PKG_VERSION:=4.14.0
PKG_RELEASE:=1

PYPI_NAME:=anyio
PKG_HASH:=b47c1f9ccf73e67021df785332508f99379c68fa7d0684e8e3492cb1d4b23f89

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools \
	python3-setuptools-scm

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

# AnyIO 4.15+ requires typing-extensions >= 4.16 on Python 3.14.
define Package/python3-searxng-anyio
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Asynchronous networking for SearXNG
  URL:=https://pypi.org/project/anyio/
  DEPENDS:=+python3 +python3-idna
endef

define Package/python3-searxng-anyio/install
	$(INSTALL_DIR) $(1)/usr/lib/searxng/site-packages
	$(CP) $(PKG_INSTALL_DIR)$(PYTHON3_PKG_DIR)/. $(1)/usr/lib/searxng/site-packages/
endef

$(eval $(call BuildPackage,python3-searxng-anyio))
