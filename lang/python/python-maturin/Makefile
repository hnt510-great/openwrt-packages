# SPDX-License-Identifier: GPL-2.0-only
#
# Copyright (C) 2023 Luca Barbato

include $(TOPDIR)/rules.mk

PKG_NAME:=python-maturin
PKG_VERSION:=1.15.0
PKG_RELEASE:=2

PYPI_NAME:=maturin
PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION)-vendor.tar.zst
PKG_SOURCE_URL:=@OPENWRT
PKG_SOURCE_PROTO:=cargo-vendor-archive
PKG_VENDOR_FILE:=$(PYPI_NAME)-$(PKG_VERSION).tar.gz
PKG_VENDOR_URL:=https://files.pythonhosted.org/packages/source/m/$(PYPI_NAME)
PKG_VENDOR_HASH:=94b26cc8e8aba61a5f2099715fe640e18c5f678e9a500408b38761263954228a
PKG_HASH:=0572e3feb48168bd94c3c1a7f624d860aa44ef7ac50fc9619ac93a8ca786c900

PKG_MAINTAINER:=Luca Barbato <lu_zero@luminem.org>
PKG_LICENSE:=Apache-2.0 MIT
PKG_LICENSE_FILES:=license-apache license-mit

include ../pypi.mk
NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools python3-wheel python3-setuptools-rust
NATIVE_DEV_DEPENDS:=python3-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/rust-package.mk
include ../python3-package.mk

define Package/python3-maturin
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Build and publish crates as python packages
  DEPENDS:=+python3 $(RUST_PKG_DEPENDS)
  URL:=https://maturin.rs
endef

define Package/python3-maturin/description
  Build and publish crates with pyo3, rust-cpython, cffi and uniffi
  bindings as well as rust binaries as python packages.
endef

$(eval $(call Py3Package,python3-maturin))
$(eval $(call BuildPackage,python3-maturin))
