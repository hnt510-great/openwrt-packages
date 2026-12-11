#
# Copyright (C) 2006-2016 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

# The file included below defines PYTHON3_VERSION
include ../python3-version.mk

PKG_NAME:=python3
PKG_RELEASE:=2
PKG_VERSION:=$(PYTHON3_VERSION).$(PYTHON3_VERSION_MICRO)

PKG_SOURCE:=Python-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=https://www.python.org/ftp/python/$(PKG_VERSION)
PKG_HASH:=de414a57119abef52784d8993e341d53aed635fc2b05c2607d9f98a2c5b72032

PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>
PKG_LICENSE:=Python-2.0.1 0BSD
PKG_LICENSE_FILES:=LICENSE Doc/copyright.rst Doc/license.rst Modules/_ctypes/darwin/LICENSE Modules/_ctypes/libffi_osx/LICENSE Modules/expat/COPYING
PKG_CPE_ID:=cpe:/a:python:python

# This file provides the necsessary host build variables

# For Py3Package
PYTHON3_PKG_BUILD:=0
include ../python3-package.mk

PKG_BUILD_PARALLEL:=1
# LTO is handled here individually, see --with-lto below
# "no-lto" prevents CONFIG_USE_LTO to add additional and interfering flags
PKG_BUILD_FLAGS:=no-mips16 no-lto

PKG_BUILD_DIR:=$(BUILD_DIR)/Python-$(PKG_VERSION)

PKG_CONFIG_DEPENDS:= \
	CONFIG_PYTHON3_BLUETOOTH \
	CONFIG_PACKAGE_python3-ctypes \
	CONFIG_PACKAGE_python3-dbm \
	CONFIG_PACKAGE_python3-lzma \
	CONFIG_PACKAGE_python3-ncurses \
	CONFIG_PACKAGE_python3-openssl \
	CONFIG_PACKAGE_python3-readline \
	CONFIG_PACKAGE_python3-sqlite3 \
	CONFIG_PACKAGE_python3-uuid

include $(INCLUDE_DIR)/package.mk

define Package/python3/Default
  SUBMENU:=Python
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=Python $(PYTHON3_VERSION)
  URL:=https://www.python.org/
endef

define Package/python3/Default/description
Python is an interpreted, interactive, object-oriented programming
language. It incorporates modules, exceptions, dynamic typing, very high
level dynamic data types, and classes. It supports multiple programming
paradigms beyond object-oriented programming, such as procedural and
functional programming. Python combines remarkable power with very clear
syntax. It has interfaces to many system calls and libraries, as well as
to various window systems, and is extensible in C or C++. It is also
usable as an extension language for applications that need a
programmable interface. Finally, Python is portable: it runs on many
Unix variants including Linux and macOS, and on Windows.
endef

define Package/libpython3
$(call Package/python3/Default)
  TITLE+= core library
  DEPENDS:=+libpthread $(ATOMIC64_DEPENDS)
  ABI_VERSION:=$(PYTHON3_VERSION)
endef

define Package/libpython3/description
$(call Package/python3/Default/description)

This package contains only core Python library.
endef

define Py3BasePackage
  PYTHON3_PACKAGES+=$(1)
  ifeq ($(3),)
    PYTHON3_PACKAGES_DEPENDS+=$(1)
  endif
  PYTHON3_LIB_FILES_DEL+=$(2)
  ifeq ($(2),)
    Py3Package/$(1)/filespec=
  else
    define Py3Package/$(1)/filespec
      $(foreach lib_file,$(2),
        +|$(lib_file)
      )
    endef
  endif
  Py3Package/$(1)/install?=:
endef

define Package/python3
$(call Package/python3/Default)
  TITLE+= programming language (full standard library)
  DEPENDS:=+libpython3 +zlib +libzstd +libbz2 +liblzma +libffi +libexpat \
	+libncurses +libreadline +USE_GLIBC:libcrypt-compat +libopenssl +libsqlite3 \
	+libgdbm +libuuid
endef

define Package/python3-dev
$(call Package/python3/Default)
  TITLE+= development files
  DEPENDS:=+python3
endef

NATIVE_DEV_DEPENDS:= \
	zlib-dev libzstd-dev libbz2-dev liblzma-dev libffi-dev libexpat-dev \
	libncurses-dev libreadline-dev libcrypt-compat-dev libopenssl-dev \
	libsqlite3-dev libgdbm-dev util-linux-dev

# GAS also emits DWARF directory tables for the fat LTO objects in libpython.a.
NATIVE_EXTRA_CFLAGS += -Wa,--debug-prefix-map=/work=/usr/src/python3-$(PKG_VERSION)

NATIVE_CONFIGURE_ARGS:= \
	--prefix=/usr \
	--libdir=/usr/lib \
	--enable-shared \
	--with-system-expat \
	--with-openssl=/usr \
	--enable-ipv6 \
	--without-ensurepip \
	--disable-test-modules \
	--with-lto

NATIVE_EXTRA_ENV:= \
	PYTHONSTRICTEXTENSIONBUILD=1 \
	py_cv_module__tkinter=n/a \
	py_cv_module_nis=n/a \
	ac_cv_header_bluetooth_bluetooth_h=no

PKG_INSTALL:=1

define Build/Install
	$(call Build/Install/Default,install)
	$(NATIVE_PKG_RUN) --script ' \
		/usr/bin/sed -i \
			-e "s|LD_LIBRARY_PATH=/work/src||g" \
			-e "s|/work/src|/usr/src/python3-$(PKG_VERSION)/src|g" \
			/work/destdir/usr/lib/python$(PYTHON3_VERSION)/config-*/Makefile \
			/work/destdir/usr/lib/python$(PYTHON3_VERSION)/_sysconfigdata*.py \
			/work/destdir/usr/lib/python$(PYTHON3_VERSION)/_sysconfig_vars*.json && \
		/usr/bin/sed -i -e "/^[[:space:]]*\"userbase\":/d" \
			/work/destdir/usr/lib/python$(PYTHON3_VERSION)/_sysconfig_vars*.json && \
		LD_LIBRARY_PATH=/work/src \
		PYTHONPATH=/work/destdir/usr/lib/python$(PYTHON3_VERSION) \
		/work/src/python -Wi /work/destdir/usr/lib/python$(PYTHON3_VERSION)/compileall.py \
			-q -j $(NATIVE_PKG_JOBS) \
			-d /usr/lib/python$(PYTHON3_VERSION) \
			-f -x "bad_coding|badsyntax|site-packages|test" \
			/work/destdir/usr/lib/python$(PYTHON3_VERSION) \
	'
endef

define Package/libpython3/install
	$(INSTALL_DIR) $(1)/usr/lib $(1)/usr/lib/python$(PYTHON3_VERSION)/lib-dynload
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libpython$(PYTHON3_VERSION).so.* $(1)/usr/lib/
endef

define Package/python3/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/lib/python$(PYTHON3_VERSION)
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/python$(PYTHON3_VERSION) $(1)/usr/bin/
	$(LN) python$(PYTHON3_VERSION) $(1)/usr/bin/python3
	$(LN) python$(PYTHON3_VERSION) $(1)/usr/bin/python
	if [ -f "$(PKG_INSTALL_DIR)/usr/bin/pydoc$(PYTHON3_VERSION)" ]; then \
		$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/pydoc$(PYTHON3_VERSION) $(1)/usr/bin/; \
		$(LN) pydoc$(PYTHON3_VERSION) $(1)/usr/bin/pydoc3; \
	fi
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/python$(PYTHON3_VERSION)/* $(1)/usr/lib/python$(PYTHON3_VERSION)/
	rm -rf $(1)/usr/lib/python$(PYTHON3_VERSION)/config-$(PYTHON3_VERSION)-* \
		$(1)/usr/lib/python$(PYTHON3_VERSION)/idlelib \
		$(1)/usr/lib/python$(PYTHON3_VERSION)/tkinter \
		$(1)/usr/lib/python$(PYTHON3_VERSION)/turtledemo \
		$(1)/usr/lib/python$(PYTHON3_VERSION)/test
endef

define Package/python3-dev/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/include $(1)/usr/lib $(1)/usr/lib/pkgconfig $(1)/usr/lib/python$(PYTHON3_VERSION)
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/python$(PYTHON3_VERSION)-config $(1)/usr/bin/
	$(LN) python$(PYTHON3_VERSION)-config $(1)/usr/bin/python3-config
	$(CP) $(PKG_INSTALL_DIR)/usr/include/python$(PYTHON3_VERSION) $(1)/usr/include/
	$(LN) libpython$(PYTHON3_VERSION).so.1.0 $(1)/usr/lib/libpython$(PYTHON3_VERSION).so
	if [ -f "$(PKG_INSTALL_DIR)/usr/lib/libpython3.so" ]; then \
		$(CP) $(PKG_INSTALL_DIR)/usr/lib/libpython3.so $(1)/usr/lib/; \
	fi
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/python*.pc $(1)/usr/lib/pkgconfig/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/python$(PYTHON3_VERSION)/config-$(PYTHON3_VERSION)-* $(1)/usr/lib/python$(PYTHON3_VERSION)/
endef

$(eval $(call BuildPackage,libpython3))
$(eval $(call BuildPackage,python3))
$(eval $(call BuildPackage,python3-dev))
