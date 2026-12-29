#
# Copyright (C) 2007-2016 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

# Note: include this file after `include $(TOPDIR)/rules.mk in your package Makefile

python3_mk_path:=$(dir $(lastword $(MAKEFILE_LIST)))
include $(python3_mk_path)python3-version.mk

PYTHON3_DIR:=/usr
PYTHON3_INC_DIR:=$(PYTHON3_DIR)/include/python$(PYTHON3_VERSION)
PYTHON3_LIB_DIR:=$(PYTHON3_DIR)/lib/python$(PYTHON3_VERSION)

PYTHON3_PKG_DIR:=/usr/lib/python$(PYTHON3_VERSION)/site-packages

PYTHON3:=python$(PYTHON3_VERSION)

define Python3/FixShebang
	$(SED) "1"'!'"b;s,^#"'!'".*python.*,#"'!'"/usr/bin/python3," -i --follow-symlinks $(1)
endef

# $(1) => target directory
define Python3/DeleteEmptyDirs
	$(FIND) $(1) -mindepth 1 -empty -type d -not -path '$(1)/CONTROL' -not -path '$(1)/CONTROL/*' -delete
endef


# Py3Package

define Py3Package/filespec/Default
+|$(PYTHON3_PKG_DIR)
endef

# $(1) => package name
# $(2) => src directory
# $(3) => dest directory
define Py3Package/ProcessFilespec
	$(eval $(call shexport,Py3Package/$(1)/filespec))
	$(SHELL) $(python3_mk_path)python-package-install.sh \
		"$(2)" "$(3)" "$$$$$(call shvar,Py3Package/$(1)/filespec)"
endef

define Py3Package
  # Add default PyPackage filespec none defined
  ifeq ($(origin Py3Package/$(1)/filespec),undefined)
    Py3Package/$(1)/filespec=$$(Py3Package/filespec/Default)
  endif

  ifndef Py3Package/$(1)/install
    define Py3Package/$(1)/install
	if [ -d $(PKG_INSTALL_DIR)/usr/bin ]; then \
		$(INSTALL_DIR) $$(1)/usr/bin ; \
		$(CP) $(PKG_INSTALL_DIR)/usr/bin/* $$(1)/usr/bin/ ; \
	fi
    endef
  endif

  ifndef Package/$(1)/install
    define Package/$(1)/install
	$$(call Py3Package/$(1)/install,$$(1))
	$$(call Py3Package/ProcessFilespec,$(1),$(PKG_INSTALL_DIR),$$(1))
	$(FIND) $$(1) -name '*.exe' -delete
	$$(call Python3/DeleteEmptyDirs,$$(1))
	if [ -d "$$(1)/usr/bin" ]; then \
		$$(call Python3/FixShebang,$$(1)/usr/bin/*) ; \
	fi
    endef
  endif # Package/$(1)/install
endef


# Py3Build

PYTHON3_PKG_BUILD?=1
PYTHON3_PKG_SETUP_DIR?=
PYTHON3_PKG_SETUP_VARS?=

PYTHON3_PKG_BUILD_CONFIG_SETTINGS?=
PYTHON3_PKG_BUILD_VARS?=$(PYTHON3_PKG_SETUP_VARS)
PYTHON3_PKG_BUILD_ARGS?=
PYTHON3_PKG_BUILD_PATH?=$(PYTHON3_PKG_SETUP_DIR)

PYTHON3_PKG_INSTALL_VARS?=
PYTHON3_PKG_INSTALL_PYTHON_ARGS?=

PYTHON3_PKG_WHEEL_NAME?=$(subst -,_,$(if $(PYPI_SOURCE_NAME),$(PYPI_SOURCE_NAME),$(PKG_NAME)))
PYTHON3_PKG_WHEEL_VERSION?=$(PKG_VERSION)

NATIVE_PY3_BUILD_SUBDIR = $(if $(strip $(PYTHON3_PKG_BUILD_PATH)),/$(strip $(PYTHON3_PKG_BUILD_PATH)))

# Maturin and setuptools-rust invoke Cargo from the PEP 517 backend.
# Apply the same compiler, vendoring and runtime policy as native Rust crates.
ifneq ($(origin NATIVE_CARGO_FLAGS_KEY),undefined)
  PYTHON3_RUST_ENV = $(RUST_NATIVE_ENV) \
	--env 'RUSTFLAGS=$(CARGO_RUSTFLAGS)' \
	$(if $(CONFIG_RUST_PANIC_IMMEDIATE_ABORT),--env RUSTC_BOOTSTRAP=1) \
	$(if $(filter 1,$(RUST_LIBSTD_DYNAMIC)),--env CARGO_PROFILE_RELEASE_LTO=false) \
	$(if $(RUST_RELEASE_PANIC),--env CARGO_PROFILE_RELEASE_PANIC=$(RUST_RELEASE_PANIC)) \
	--env CARGO_PROFILE_RELEASE_DEBUG=$(if $(CONFIG_DEBUG),true,false) \
	--env CARGO_PROFILE_RELEASE_OPT_LEVEL=$(if $(CONFIG_DEBUG),0,3)
endif

define Py3Build/Compile/Default
	$(NATIVE_PKG_RUN) --env PIP_NO_INDEX=1 $(PYTHON3_RUST_ENV) \
		$(if $(PYTHON3_PKG_BUILD_VARS),--env-list '$(subst ','\'',$(PYTHON3_PKG_BUILD_VARS))') -- \
		/usr/bin/python3 -m build \
			--no-isolation \
			--outdir /work/src$(NATIVE_PY3_BUILD_SUBDIR)/openwrt-build \
			--wheel \
			$(foreach setting,$(PYTHON3_PKG_BUILD_CONFIG_SETTINGS),--config-setting=$(setting)) \
			$(PYTHON3_PKG_BUILD_ARGS) \
			/work/src$(NATIVE_PY3_BUILD_SUBDIR)
endef

define Py3Build/Install/Default
	$(NATIVE_PKG_RUN) $(if $(PYTHON3_PKG_INSTALL_VARS),--env-list '$(subst ','\'',$(PYTHON3_PKG_INSTALL_VARS))') --script ' \
		/usr/bin/python3 $(PYTHON3_PKG_INSTALL_PYTHON_ARGS) -m installer \
			--overwrite-existing \
			--destdir /work/destdir \
			--compile-bytecode 0 \
			--prefix /usr \
			/work/src$(NATIVE_PY3_BUILD_SUBDIR)/openwrt-build/$(PYTHON3_PKG_WHEEL_NAME)-$(PYTHON3_PKG_WHEEL_VERSION)-*.whl \
	'
endef
Py3Build/Compile=$(Py3Build/Compile/Default)
Py3Build/Install=$(Py3Build/Install/Default)

ifeq ($(strip $(PYTHON3_PKG_BUILD)),1)
  Build/Compile=$(Py3Build/Compile)
  Build/Install=$(Py3Build/Install)
endif
