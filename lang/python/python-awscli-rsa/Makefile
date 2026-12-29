# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-awscli-rsa
PKG_VERSION:=4.7.2
PKG_RELEASE:=1

PYPI_NAME:=rsa
PKG_HASH:=9d689e6ca1b3038bc82bf8d23e944b6b6037bc02301a574935b2dd946e0353b9

PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=LICENSE

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

AWSCLI_SITE:=/usr/lib/awscli/lib/python$(PYTHON3_VERSION)/site-packages

define Package/python3-awscli-rsa
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=RSA 4.7 for the AWS CLI
  URL:=https://pypi.org/project/rsa/
  DEPENDS:=+python3 +python3-pyasn1
endef

define Package/python3-awscli-rsa/install
	$(INSTALL_DIR) $(1)$(AWSCLI_SITE)
	$(CP) $(PKG_INSTALL_DIR)$(PYTHON3_PKG_DIR)/. $(1)$(AWSCLI_SITE)/
endef

$(eval $(call BuildPackage,python3-awscli-rsa))
