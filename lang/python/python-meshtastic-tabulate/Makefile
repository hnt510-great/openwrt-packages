# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-meshtastic-tabulate
PKG_VERSION:=0.9.0
PKG_RELEASE:=1

PYPI_NAME:=tabulate
PKG_HASH:=0095b12bf5966de529c0feb1fa08671671b3368eec77d7ef7ab114be2c068b3c

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools python3-wheel \
	python3-setuptools-scm

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

MESHTASTIC_VENDOR:=$(PYTHON3_PKG_DIR)/meshtastic/_vendor

define Package/python3-meshtastic-tabulate
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Tabulate 0.9 for the Meshtastic CLI and API
  URL:=https://pypi.org/project/tabulate/
  DEPENDS:=+python3 +python3-wcwidth
endef

define Package/python3-meshtastic-tabulate/install
	$(INSTALL_DIR) $(1)$(MESHTASTIC_VENDOR)
	$(CP) $(PKG_INSTALL_DIR)$(PYTHON3_PKG_DIR)/. $(1)$(MESHTASTIC_VENDOR)/
endef

$(eval $(call BuildPackage,python3-meshtastic-tabulate))
