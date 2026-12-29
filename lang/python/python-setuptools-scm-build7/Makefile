# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-setuptools-scm-build7
PKG_VERSION:=7.1.0
PKG_RELEASE:=1

PYPI_NAME:=setuptools-scm
PYPI_SOURCE_NAME:=setuptools_scm
PKG_HASH:=6c508345a771aad7d56ebff0e70628bf2b0ec7573762be9960214730de278f27

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools \
	python3-packaging python3-typing-extensions

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-setuptools-scm-build7
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Setuptools SCM 7 build backend
  URL:=https://pypi.org/project/setuptools-scm/
  DEPENDS:=+python3 +python3-packaging +python3-setuptools +python3-typing-extensions
endef

define Package/python3-setuptools-scm-build7/install
	$(INSTALL_DIR) $(1)/usr/lib/python3-build/setuptools-scm-7.1.0
	$(CP) $(PKG_INSTALL_DIR)$(PYTHON3_PKG_DIR)/. $(1)/usr/lib/python3-build/setuptools-scm-7.1.0/
endef

$(eval $(call BuildPackage,python3-setuptools-scm-build7))
