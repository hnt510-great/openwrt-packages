# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-awscli-docutils
PKG_VERSION:=0.19
PKG_RELEASE:=1

PYPI_NAME:=docutils
PKG_HASH:=33995a6753c30b7f577febfc2c50411fec6aac7f7ffeb7c4cfe5991072dcf9e6

PKG_LICENSE:=Public-Domain BSD-2-Clause Python-2.0.1 GPL-3.0-or-later
PKG_LICENSE_FILES:=COPYING.txt licenses/BSD-2-Clause.txt licenses/python-2-1-1.txt licenses/gpl-3-0.txt

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

AWSCLI_SITE:=/usr/lib/awscli/lib/python$(PYTHON3_VERSION)/site-packages

define Package/python3-awscli-docutils
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Docutils 0.19 for the AWS CLI
  URL:=https://pypi.org/project/docutils/
  DEPENDS:=+python3
endef

define Package/python3-awscli-docutils/install
	$(INSTALL_DIR) $(1)$(AWSCLI_SITE)
	$(CP) $(PKG_INSTALL_DIR)$(PYTHON3_PKG_DIR)/. $(1)$(AWSCLI_SITE)/
endef

$(eval $(call BuildPackage,python3-awscli-docutils))
