# SPDX-License-Identifier: GPL-2.0-only
# Included by toolchain/gcc/source.mk only for the native Fedora source.
ifneq ($(CONFIG_GCC_USE_VERSION_16),y)
  $(error Native GCC 16 requires a migrated GCC selection)
endif
ifeq ($(CONFIG_GCC_USE_VERSION_15),y)
  $(error Remove the explicit GCC 15 selection before using native GCC 16)
endif
PKG_CONFIG_DEPENDS += GMPSRC MPFRSRC MPCSRC
NATIVE_INPUT_FILES += $(TOPDIR)/toolchain/gcc/source.mk $(TOPDIR)/toolchain/gcc/gcc16.json \
	$(CURDIR)/gcc16.mk $(CURDIR)/gcc16-series.json \
	$(TOPDIR)/scripts/native_build/bootstrap/gcc16.py \
	$(TOPDIR)/toolchain/gcc/gcc16-stage1.json $(TOPDIR)/scripts/native_build/bootstrap/gcc16_tools.py

GCC16_FEATURES:=--with-gcc-major-version-only --with-isl --enable-host-pie \
	--enable-languages=c,c++,fortran,objc,obj-c++,go,m2,algol68,cobol,ada,d \
	--enable-libstdcxx-backtrace --with-libstdcxx-zoneinfo=/usr/share/zoneinfo \
	--enable-libitm --enable-libsanitizer --enable-decimal-float --enable-cet --with-tls=gnu2 \
	--disable-libgcobol --enable-offload-targets=nvptx-none,amdgcn-amdhsa \
	--enable-offload-defaulted --without-cuda-driver --enable-multilib \
	--with-multilib-list=m64,m32 --with-arch_32=i686
GCC16_STAGE1_ENV:=unset ADA_INCLUDE_PATH ADA_OBJECT_PATH; export PATH=/work/host-gcc/bin:/usr/bin:/bin GDC=/work/host-gcc/bin/gdc GNATBIND=/work/host-gcc/bin/gnatbind GNATMAKE=/work/host-gcc/bin/gnatmake;
# GNAT otherwise locates gcc.elf directly, bypassing the sysroot wrapper.
define Native/Gcc/AdaGenerators
	$(NATIVE_GCC_STAGE1_RUN) --script '$(GCC16_STAGE1_ENV) \
		mkdir -p ada-generators && cd ada-generators && \
		for name in gen_il-main xsnamest xoscons; do \
			opts=; if test "$$name" = gen_il-main; then opts="-gnata -gnat2012 -gnatw.g -gnatyg -gnatU"; fi; \
			gnatmake --GCC=/work/host-gcc/bin/gcc --GNATBIND=/work/host-gcc/bin/gnatbind \
				--GNATLINK=/work/host-gcc/bin/gnatlink -I/work/src/gcc/ada $$opts "$$name" \
				-largs --GCC=/work/host-gcc/bin/gcc || exit 1; \
		done'
endef

GCC16_PRIVATE:=/usr/lib/gcc/x86_64-openwrt-linux-gnu/16

# Fedora's Graphite patch opens the library beside cc1. Use the final PIC
# archives and compiler. No public ISL dependency or runpath is needed.
define Native/Gcc/InstallIsl
	$(NATIVE_PKG_RUN) --script 'gcc/xgcc -Bgcc/ -shared $$$$BOOT_LDFLAGS -Wl,-soname,libisl.so.23 -Wl,-z,defs \
		-Wl,--whole-archive isl/.libs/libisl.a -Wl,--no-whole-archive gmp/.libs/libgmp.a -lm \
		-o /work/destdir$(GCC16_PRIVATE)/libisl.so.23'
endef

override define Build/Prepare
	python3 -B $(SCRIPT_DIR)/native-gcc16.py prepare --stage m2 \
		--dl "$(DL_DIR)" --dest "$(PKG_BUILD_DIR)" \
		--source "$(PKG_SOURCE)" "$(PKG_HASH)" \
		--math "$(GMPSRC).tar.gz" "$(MPFRSRC).tar.gz" "$(MPCSRC).tar.gz" \
		$(if $(filter m1,$(NATIVE_BOOTSTRAP_STAGE)),--m1-receipt "$(NATIVE_BOOTSTRAP_SEED)/gcc16-source.json") \
		--receipt "$(PKG_BUILD_DIR).source.json"
endef
