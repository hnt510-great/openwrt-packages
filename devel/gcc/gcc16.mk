# SPDX-License-Identifier: GPL-2.0-only
# Included by toolchain/gcc/source.mk only for the native Fedora source.
# Keep the GCC 15 Makefile and its M14 fingerprint intact.
ifneq ($(CONFIG_GCC_USE_VERSION_16),y)
  $(error Native GCC 16 requires a migrated GCC selection)
endif
ifeq ($(CONFIG_GCC_USE_VERSION_15),y)
  $(error Remove the explicit GCC 15 selection before using native GCC 16)
endif
PKG_CONFIG_DEPENDS += GMPSRC MPFRSRC MPCSRC
NATIVE_INPUT_FILES += $(TOPDIR)/toolchain/gcc/source.mk $(TOPDIR)/toolchain/gcc/gcc16.json \
	$(CURDIR)/gcc16.mk $(CURDIR)/gcc16-series.json \
	$(TOPDIR)/scripts/native_build/bootstrap/gcc16.py

override define Build/Prepare
	python3 -B $(SCRIPT_DIR)/native-gcc16.py prepare --stage m2 \
		--dl "$(DL_DIR)" --dest "$(PKG_BUILD_DIR)" \
		--source "$(PKG_SOURCE)" "$(PKG_HASH)" \
		--math "$(GMPSRC).tar.gz" "$(MPFRSRC).tar.gz" "$(MPCSRC).tar.gz" \
		$(if $(filter m1,$(NATIVE_BOOTSTRAP_STAGE)),--m1-receipt "$(NATIVE_BOOTSTRAP_SEED)/gcc16-source.json") \
		--receipt "$(PKG_BUILD_DIR).source.json"
endef
