# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-markdown-it-py
PKG_VERSION:=4.0.0
PKG_RELEASE:=1

PYPI_NAME:=markdown-it-py
PYPI_SOURCE_NAME:=markdown_it_py
PKG_HASH:=cb0a2b4aa34f932c007117b194e945bd74e0ec24133ceb5bac59009cda1cb9f3

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE LICENSE.markdown-it

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-flit-core

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-markdown-it-py
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Markdown parser and command-line renderer
  URL:=https://pypi.org/project/markdown-it-py/
  DEPENDS:=+python3 +python3-mdurl
endef

$(eval $(call Py3Package,python3-markdown-it-py))
$(eval $(call BuildPackage,python3-markdown-it-py))
