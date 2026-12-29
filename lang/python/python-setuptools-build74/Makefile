# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-setuptools-build74
PKG_VERSION:=74.1.3
PKG_RELEASE:=1

PYPI_NAME:=setuptools
PKG_HASH:=fbb126f14b0b9ffa54c4574a50ae60673bbe8ae0b1645889d10b3b14f5891d28

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-wheel python3-packaging

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

# Build the unmodified release with its own in-tree PEP 517 backend.
# The version-specific prefix is outside the interpreter's normal sys.path.
PYTHON3_PKG_INSTALL_PYTHON_ARGS:=-S
PYTHON3_PKG_INSTALL_VARS:=PYTHONPATH=$(PYTHON3_PKG_DIR)

define Package/python3-setuptools-build74
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Setuptools 74 build backend
  URL:=https://setuptools.pypa.io/
  DEPENDS:=+python3
endef

define Package/python3-setuptools-build74/install
	$(INSTALL_DIR) $(1)/usr/lib/python3-build/setuptools-$(PKG_VERSION)
	$(CP) $(PKG_INSTALL_DIR)$(PYTHON3_PKG_DIR)/. $(1)/usr/lib/python3-build/setuptools-$(PKG_VERSION)/
endef

$(eval $(call BuildPackage,python3-setuptools-build74))
