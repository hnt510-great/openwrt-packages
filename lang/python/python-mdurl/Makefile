# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-mdurl
PKG_VERSION:=0.1.2
PKG_RELEASE:=1

PYPI_NAME:=mdurl
PKG_HASH:=bb413d29f5eea38f31dd4754dd7377d4465116fb207585f97bf925588687c1ba

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-flit-core

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-mdurl
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Markdown URL utilities
  URL:=https://pypi.org/project/mdurl/
  DEPENDS:=+python3
endef

$(eval $(call Py3Package,python3-mdurl))
$(eval $(call BuildPackage,python3-mdurl))
