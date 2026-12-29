# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-hyperframe
PKG_VERSION:=6.2.1
PKG_RELEASE:=1

PYPI_NAME:=hyperframe
PKG_HASH:=658cb6ca4f0e58c48650f696e47f77cb4245c717f0ecb26b07eb6adabdc6f12f

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools python3-wheel \
	python3-setuptools-scm

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-hyperframe
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=HTTP/2 framing library
  URL:=https://pypi.org/project/hyperframe/
  DEPENDS:=+python3
endef

$(eval $(call Py3Package,python3-hyperframe))
$(eval $(call BuildPackage,python3-hyperframe))
