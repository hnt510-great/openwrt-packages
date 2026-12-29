# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-shellingham
PKG_VERSION:=1.5.4
PKG_RELEASE:=1

PYPI_NAME:=shellingham
PKG_HASH:=8dbca0739d487e5bd35ab3ca4b36e11c4078f3a234bfce294b0a0291363404de

PKG_LICENSE:=ISC
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools python3-wheel

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-shellingham
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Shell detection library
  URL:=https://pypi.org/project/shellingham/
  DEPENDS:=+python3
endef

$(eval $(call Py3Package,python3-shellingham))
$(eval $(call BuildPackage,python3-shellingham))
