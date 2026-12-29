# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-pytest-runner
PKG_VERSION:=6.0.1
PKG_RELEASE:=1

PYPI_NAME:=pytest-runner
PKG_HASH:=70d4739585a7008f37bf4933c013fdb327b8878a5a69fcbb3316c88882f0f49b

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools python3-setuptools-scm

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-pytest-runner
  SUBMENU:=Python
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=Setuptools command for invoking pytest
  URL:=https://github.com/pytest-dev/pytest-runner
  DEPENDS:=+python3 +python3-setuptools
endef

$(eval $(call Py3Package,python3-pytest-runner))
$(eval $(call BuildPackage,python3-pytest-runner))
