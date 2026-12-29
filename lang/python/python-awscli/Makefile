include $(TOPDIR)/rules.mk

PKG_NAME:=python-awscli
PKG_VERSION:=1.46.3
PKG_RELEASE:=2

PYPI_NAME:=awscli
PKG_HASH:=9b1146f4159bdf98688d900e2ffd0ac05c18f7fb28641c6b0817e64574e3ce1f

PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>
PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=LICENSE.txt

include ../pypi.mk
NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools

include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

# Upstream vendors botocore and s3transfer under awscli. Run its two
# Python entry points in a venv so its pinned docutils and rsa take
# precedence without replacing the shared libraries used by other apps.
AWSCLI_ROOT:=/usr/lib/awscli
AWSCLI_SITE:=$(AWSCLI_ROOT)/lib/python$(PYTHON3_VERSION)/site-packages

define Package/python3-awscli
  SUBMENU:=Python
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=Universal Command Line Environment for AWS
  URL:=https://github.com/aws/aws-cli
  DEPENDS:=+python3 +mandoc +less \
	+python3-colorama \
	+python3-dateutil \
	+python3-awscli-docutils \
	+python3-jmespath \
	+python3-awscli-rsa \
	+python3-urllib3 \
	+python3-yaml
endef

define Package/python3-awscli/description
This package provides a unified command line interface to Amazon Web
Services.
endef

define Build/Install
	$(call Py3Build/Install/Default)
	$(NATIVE_PKG_RUN) -- /usr/bin/python3 -m venv --without-pip --system-site-packages \
		--symlinks /work/destdir$(AWSCLI_ROOT)
endef

define Package/python3-awscli/install
	$(INSTALL_DIR) $(1)$(AWSCLI_SITE) $(1)$(AWSCLI_ROOT)/bin $(1)/usr/bin
	$(CP) $(PKG_INSTALL_DIR)$(PYTHON3_PKG_DIR)/. $(1)$(AWSCLI_SITE)/
	$(CP) $(PKG_INSTALL_DIR)$(AWSCLI_ROOT)/bin/python3* $(1)$(AWSCLI_ROOT)/bin/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)$(AWSCLI_ROOT)/pyvenv.cfg $(1)$(AWSCLI_ROOT)/
	$(SED) '/^command = /d' $(1)$(AWSCLI_ROOT)/pyvenv.cfg
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/aws $(PKG_INSTALL_DIR)/usr/bin/aws_completer $(1)/usr/bin/
	$(SED) '1c\#!$(AWSCLI_ROOT)/bin/python3' $(1)/usr/bin/aws $(1)/usr/bin/aws_completer
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/bin/aws_bash_completer \
		$(PKG_INSTALL_DIR)/usr/bin/aws_zsh_completer.sh $(1)/usr/bin/
endef

$(eval $(call BuildPackage,python3-awscli))
