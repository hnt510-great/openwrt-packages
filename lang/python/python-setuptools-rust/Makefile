#
# Copyright (C) 2023 Jeffery To
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=python-setuptools-rust
PKG_VERSION:=1.13.0
PKG_RELEASE:=2

PYPI_NAME:=setuptools-rust
PYPI_SOURCE_NAME:=setuptools_rust
PKG_HASH:=f2afcf4baeee689910ce49cfa8aad4e08cce72f417449bcc32891b8664fdc726

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>

include ../pypi.mk
NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools python3-wheel python3-setuptools-scm python3-semantic-version

include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk
include $(INCLUDE_DIR)/rust-values.mk

define Package/python3-setuptools-rust
  SUBMENU:=Python
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=Setuptools Rust extension plugin
  URL:=https://github.com/PyO3/setuptools-rust
  DEPENDS:= \
    +python3 \
    +python3-semantic-version \
    +python3-setuptools \
    $(RUST_ARCH_DEPENDS)
endef

define Package/python3-setuptools-rust/description
setuptools-rust is a plugin for setuptools to build Rust Python
extensions implemented with PyO3 or rust-cpython.
endef

$(eval $(call Py3Package,python3-setuptools-rust))
$(eval $(call BuildPackage,python3-setuptools-rust))
