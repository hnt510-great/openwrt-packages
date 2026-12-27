#
# Copyright (C) 2002-2003 Erik Andersen <andersen@uclibc.org>
# Copyright (C) 2004 Manuel Novoa III <mjn3@uclibc.org>
# Copyright (C) 2005-2006 Felix Fietkau <nbd@nbd.name>
# Copyright (C) 2006-2014 OpenWrt.org
#
# This program is free software; you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation; either version 2 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU
# General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program; if not, write to the Free Software
# Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA 02111-1307 USA

include $(TOPDIR)/rules.mk

PKG_NAME:=gcc
include $(TOPDIR)/toolchain/gcc/source.mk

PKG_RELEASE:=$(or $(NATIVE_PKG_RELEASE),$(if $(filter 13 14 15,$(GCC_MAJOR_VERSION)),2,1))
GCC_INSTALL_VERSION:=$(if $(filter 16,$(GCC_MAJOR_VERSION)),$(GCC_MAJOR_VERSION),$(PKG_VERSION))
PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1
PKG_CPE_ID:=cpe:/a:gnu:gcc

PATCH_DIR:=patches-$(GCC_MAJOR_VERSION).x

include $(INCLUDE_DIR)/package.mk

# libc selects libgcc; omit the default +libc dependency on libgcc to avoid
# a Kconfig cycle, matching package/libs/toolchain. Runtime libc SONAME
# dependencies are added automatically by scripts/elf-abi.py.
PKG_DEFAULT_DEPENDS = $(if $(filter libgcc,$(1)),,+libc)

define Package/gcc
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=gcc
  MAINTAINER:=W. Michael Petullo <mike@flyn.org>
  DEPENDS:= +binutils +libc-dev +linux-uapi-headers +libgcc +libstdcpp +libatomic +libquadmath +libgomp +libzstd +zlib
  MENU:=1
endef

define Package/gcc/config
  source "$(SOURCE)/Config.in"
endef

ifeq ($(CONFIG_INCLUDE_STATIC_LIBC),y)
	COPY_STATIC_LIBC=cp -a $(TOOLCHAIN_ROOT_DIR)/lib/libc.a $(1)/usr/lib/$(PKG_NAME)/$(REAL_GNU_TARGET_NAME)/$(GCC_INSTALL_VERSION)
endif

ifeq ($(CONFIG_INCLUDE_STATIC_LIBPTHREAD),y)
	COPY_STATIC_LIBPTHREAD=cp -a $(TOOLCHAIN_ROOT_DIR)/lib/libpthread.a $(1)/usr/lib/$(PKG_NAME)/$(REAL_GNU_TARGET_NAME)/$(GCC_INSTALL_VERSION)
endif

ifeq ($(CONFIG_INCLUDE_STATIC_LIBSTDC),y)
	COPY_STATIC_LIBSTDC=cp -a $(TOOLCHAIN_ROOT_DIR)/lib/libstdc++.a $(1)/usr/lib/$(PKG_NAME)/$(REAL_GNU_TARGET_NAME)/$(GCC_INSTALL_VERSION)
endif

ifeq ($(CONFIG_INCLUDE_STATIC_LINK_SPEC),y)
	INSTALL_STATIC_SPEC=g++ -dumpspecs |sed s/--start-group}\ %G\ %L\ /--start-group}\ %G\ %L\ -lstdc++\ -lgcc_pic\ / >/usr/lib/$(PKG_NAME)/$(REAL_GNU_TARGET_NAME)/$(GCC_INSTALL_VERSION)/specs
	REMOVE_STATIC_SPEC=rm /usr/lib/$(PKG_NAME)/$(REAL_GNU_TARGET_NAME)/$(GCC_INSTALL_VERSION)/specs
endif

TARGET_LANGUAGES:="c,c++"
BUGURL=https://dev.openwrt.org/
PKGVERSION=OpenWrt GCC $(PKG_VERSION)
TARGET_CPPFLAGS += -D_GLIBCXX_INCLUDE_NEXT_C_HEADERS

ifneq ($(CONFIG_SOFT_FLOAT),y)
	ifeq ($(CONFIG_arm),y)
		ARM_FLOAT_OPTION:= --with-float=hard
	endif
endif

NATIVE_FLAGS_PROFILE:=gcc-bootstrap
NATIVE_BUILD_DIR:=$(PKG_BUILD_DIR)-build
NATIVE_RO_SRC:=1
NATIVE_GCC_BOOTSTRAP?=1
NATIVE_GCC_PKGVERSION?=OpenWrt GCC $(PKG_VERSION) native-m2
NATIVE_GCC_STAGE1_RUN = $(NATIVE_PKG_RUN) --extra-ro-bind "$(NATIVE_BOOTSTRAP_SEED)/stage1-driver:/work/host-gcc"
NATIVE_GCC_CONFIGURE_RUN = $(if $(filter m1,$(NATIVE_BOOTSTRAP_STAGE)),$(NATIVE_GCC_STAGE1_RUN),$(NATIVE_PKG_RUN))
NATIVE_GCC_FLAG_NAMES := STAGE1_CFLAGS BOOT_CFLAGS BOOT_LDFLAGS CFLAGS_FOR_TARGET CXXFLAGS_FOR_TARGET LDFLAGS_FOR_TARGET
NATIVE_GCC_MAKE_FLAGS = $(foreach flag,$(NATIVE_GCC_FLAG_NAMES),$(flag)="$$$${$(flag)}")
ifeq ($(NATIVE_BOOTSTRAP_STAGE),m1)
NATIVE_INPUT_FILES += $(CURDIR)/host-gcc-handoff.patch $(SCRIPT_DIR)/native-stage1-handoff.py
NATIVE_GCC_HANDOFF_ARGS = --extra-ro-bind "$(NATIVE_WORK_DIR)/../../layers/m2-stage1-crt/inputs.json:/work/stage1.json" --extra-ro-bind "$(SCRIPT_DIR)/native-stage1-handoff.py:/work/verify-stage1.py"
define Native/Gcc/PrepareHostGcc
	patch -d $(PKG_BUILD_DIR) -p1 < $(CURDIR)/host-gcc-handoff.patch
	sed -i "s,extra_mpfr_configure_flags='--with,extra_mpfr_configure_flags='--disable-lto --with," $(PKG_BUILD_DIR)/configure
endef
endif

GMPSRC:=gmp-6.3.0
define Download/gmp
  URL:=@GNU/gmp
  FILE:=$(GMPSRC).tar.gz
  HASH:=e56fd59d76810932a0555aa15a14b61c16bed66110d3c75cc2ac49ddaa9ab24c
endef
$(eval $(call Download,gmp))

MPFRSRC:=mpfr-4.2.2
define Download/mpfr
  URL:=@GNU/mpfr
  FILE:=$(MPFRSRC).tar.gz
  HASH:=826cbb24610bd193f36fde172233fb8c009f3f5c2ad99f644d0dea2e16a20e42
endef
$(eval $(call Download,mpfr))

MPCSRC:=mpc-1.3.1
define Download/mpc
  URL:=@GNU/mpc
  FILE:=$(MPCSRC).tar.gz
  HASH:=ab642492f5cf882b74aa0cb730cd410a81edcdbec895183ce930e706c1c759b8
endef
$(eval $(call Download,mpc))

define Package/gcc-runtime/Default
  SECTION:=libs
  CATEGORY:=Base system
  URL:=https://gcc.gnu.org/
  VERSION:=$(PKG_VERSION)-r$(PKG_RELEASE)
endef

define Package/libgcc
$(call Package/gcc-runtime/Default)
  TITLE:=GCC support library
  ABI_VERSION:=1
endef

define Package/libstdcpp
$(call Package/gcc-runtime/Default)
  NAME:=libstdc++
  TITLE:=GNU Standard C++ Library v3
  DEPENDS:=+libgcc
  ABI_VERSION:=6
endef

define Package/libatomic
$(call Package/gcc-runtime/Default)
  TITLE:=Atomic support library
  DEPENDS:=+libgcc
  ABI_VERSION:=1
endef

define Package/libquadmath
$(call Package/gcc-runtime/Default)
  TITLE:=Quadmath support library
  DEPENDS:=+libgcc
  ABI_VERSION:=1
endef

define Package/libgomp
$(call Package/gcc-runtime/Default)
  TITLE:=OpenMP support library
  DEPENDS:=+libgcc
  ABI_VERSION:=1
endef

define Build/Prepare
	$(PKG_UNPACK)
	tar -C $(PKG_BUILD_DIR) -xzf $(DL_DIR)/$(GMPSRC).tar.gz
	ln -snf $(GMPSRC) $(PKG_BUILD_DIR)/gmp
	tar -C $(PKG_BUILD_DIR) -xzf $(DL_DIR)/$(MPFRSRC).tar.gz
	ln -snf $(MPFRSRC) $(PKG_BUILD_DIR)/mpfr
	tar -C $(PKG_BUILD_DIR) -xzf $(DL_DIR)/$(MPCSRC).tar.gz
	ln -snf $(MPCSRC) $(PKG_BUILD_DIR)/mpc
	$(Build/Patch)
	sed -i 's/^void g(){}$$$$/void g(int a,t1 const*b,t1 c,t2 d,t1 const*e,int f){}/' \
		$(PKG_BUILD_DIR)/$(GMPSRC)/acinclude.m4 \
		$(PKG_BUILD_DIR)/$(GMPSRC)/configure
	grep -q 'void g(int a,t1 const\*b,t1 c,t2 d,t1 const\*e,int f){}' $(PKG_BUILD_DIR)/$(GMPSRC)/configure
	$(SED) 's,^MULTILIB_OSDIRNAMES,# MULTILIB_OSDIRNAMES,' $(PKG_BUILD_DIR)/gcc/config/*/t-*
	$(SED) 'd' $(PKG_BUILD_DIR)/gcc/DEV-PHASE
	$(SED) 's, DATESTAMP,,' $(PKG_BUILD_DIR)/gcc/genversion.cc
	$(Native/Gcc/PrepareHostGcc)
endef

define Build/Configure
	rm -rf $(NATIVE_BUILD_DIR)
	mkdir -p $(NATIVE_BUILD_DIR)
	$(NATIVE_GCC_CONFIGURE_RUN) --script ' \
		$(if $(filter m1,$(NATIVE_BOOTSTRAP_STAGE)),export CC=/work/host-gcc/bin/gcc CXX=/work/host-gcc/bin/g++;) \
		../src/configure \
			--build=x86_64-openwrt-linux-gnu \
			--host=x86_64-openwrt-linux-gnu \
			--target=x86_64-openwrt-linux-gnu \
			--prefix=/usr \
			--libdir=/usr/lib \
			--libexecdir=/usr/lib \
			$(if $(filter 1,$(NATIVE_GCC_BOOTSTRAP)),--enable-bootstrap --with-build-config=no,--disable-bootstrap) \
			$(if $(filter 16,$(GCC_MAJOR_VERSION)),--with-gcc-major-version-only --without-isl) \
			--enable-languages=c,c++ \
			--enable-shared \
			--enable-threads=posix \
			--enable-__cxa_atexit \
			--enable-tls \
			--enable-libstdcxx-dual-abi \
			--with-default-libstdcxx-abi=new \
			--enable-clocale=gnu \
			--enable-libstdcxx-time=yes \
			--enable-default-pie \
			--enable-lto \
			--enable-plugin \
			--with-system-zlib \
			--with-zstd \
			--with-gnu-as \
			--with-gnu-ld \
			--with-linker-hash-style=gnu \
			--enable-linker-build-id \
			--enable-gnu-indirect-function \
			--enable-gnu-unique-object \
			--enable-initfini-array \
			--enable-libatomic \
			--enable-libquadmath \
			--enable-libgomp \
			--enable-checking=release \
			--with-arch=x86-64 \
			--with-tune=generic \
			--with-diagnostics-color=auto-if-env \
			--with-bugurl=https://dev.openwrt.org/ \
			--with-pkgversion="$(NATIVE_GCC_PKGVERSION)" \
			--disable-multilib \
			--disable-nls \
			--disable-libssp \
			--disable-libsanitizer \
			--disable-libvtv \
			--disable-decimal-float \
			--disable-libstdcxx-pch \
			--disable-werror'
endef

ifeq ($(NATIVE_GCC_BOOTSTRAP),1)
define Build/Compile
	$(NATIVE_PKG_RUN) $(NATIVE_GCC_HANDOFF_ARGS) --script '/usr/bin/make -j$(NATIVE_JOBS) $(NATIVE_GCC_MAKE_FLAGS) bootstrap'
endef
else
define Build/Compile
	$(NATIVE_PKG_RUN) --script ' \
		/usr/bin/make -j$(NATIVE_JOBS) \
			CFLAGS="$$$${BOOT_CFLAGS}" \
			CXXFLAGS="$$$${BOOT_CFLAGS}" \
			LDFLAGS="$$$${BOOT_LDFLAGS}" \
			CFLAGS_FOR_TARGET="$$$${CFLAGS_FOR_TARGET}" \
			CXXFLAGS_FOR_TARGET="$$$${CXXFLAGS_FOR_TARGET}" \
			LDFLAGS_FOR_TARGET="$$$${LDFLAGS_FOR_TARGET}" \
			$(if $(NATIVE_GCC_FLAGS_FOR_TARGET),FLAGS_FOR_TARGET="$(NATIVE_GCC_FLAGS_FOR_TARGET)") \
			all'
endef
endif

define Build/Install
	rm -rf $(PKG_INSTALL_DIR)
	mkdir -p $(PKG_INSTALL_DIR)
	$(NATIVE_PKG_RUN) $(NATIVE_GCC_HANDOFF_ARGS) -- /usr/bin/make DESTDIR=/work/destdir install
	$(INSTALL_DATA) $(NATIVE_BUILD_DIR)/gmp/gmp.h $(PKG_BUILD_DIR)/mpfr/src/mpfr.h $(PKG_BUILD_DIR)/mpc/src/mpc.h \
		$(PKG_INSTALL_DIR)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(GCC_INSTALL_VERSION)/plugin/include/
	plugin="$(PKG_INSTALL_DIR)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(GCC_INSTALL_VERSION)/plugin"; \
		sed -i "/^dependency_libs=/s| '/usr/lib'/libstdc++\.la||g" "$$$$plugin/libcc1plugin.la" "$$$$plugin/libcp1plugin.la" && \
		sed -i 's|/work/src/|/usr/src/gcc-$(PKG_VERSION)/|g' "$$$$plugin/gtype.state" "$$$$plugin/include/tm-preds.h" && \
		sed -i '/^#define __GMP_C/s|/work\([/=]\)|/usr/src/gcc-$(PKG_VERSION)\1|g' "$$$$plugin/include/gmp.h"
endef

define Package/libgcc/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libgcc_s.so.1 $(1)/usr/lib/
endef

define Package/libstdcpp/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libstdc++.so.6* $(1)/usr/lib/
	rm -rf $(1)/usr/lib/*-gdb.py
endef

define Package/libatomic/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libatomic.so.1* $(1)/usr/lib/
endef

define Package/libquadmath/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libquadmath.so.0* $(1)/usr/lib/
endef

define Package/libgomp/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libgomp.so.1* $(1)/usr/lib/
endef

define Package/gcc/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/include $(1)/usr/lib $(1)/usr/lib/bfd-plugins
	for f in \
		$(REAL_GNU_TARGET_NAME)-gcc \
		$(REAL_GNU_TARGET_NAME)-g++ \
		$(REAL_GNU_TARGET_NAME)-c++ \
		$(REAL_GNU_TARGET_NAME)-gcc-$(GCC_INSTALL_VERSION) \
		$(REAL_GNU_TARGET_NAME)-gcc-ar \
		$(REAL_GNU_TARGET_NAME)-gcc-nm \
		$(REAL_GNU_TARGET_NAME)-gcc-ranlib \
		gcc g++ c++ cpp gcov gcov-dump gcov-tool lto-dump \
		gcc-ar gcc-nm gcc-ranlib; do \
		if [ -e "$(PKG_INSTALL_DIR)/usr/bin/$$$$f" ] || [ -L "$(PKG_INSTALL_DIR)/usr/bin/$$$$f" ]; then \
			$(CP) "$(PKG_INSTALL_DIR)/usr/bin/$$$$f" $(1)/usr/bin/; \
		fi; \
	done
	ln -snf gcc $(1)/usr/bin/cc
	$(CP) $(PKG_INSTALL_DIR)/usr/include/c++ $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/gcc $(1)/usr/lib/
	if [ -f "$(PKG_INSTALL_DIR)/usr/lib/libgcc_s.so" ]; then \
		$(CP) "$(PKG_INSTALL_DIR)/usr/lib/libgcc_s.so" $(1)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(GCC_INSTALL_VERSION)/; \
		sed -i -e 's,/usr/lib/,,g' -e 's,/lib/,,g' $(1)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(GCC_INSTALL_VERSION)/libgcc_s.so; \
	fi
	if [ -f "$(PKG_INSTALL_DIR)/usr/lib/libgomp.spec" ]; then \
		$(CP) "$(PKG_INSTALL_DIR)/usr/lib/libgomp.spec" $(1)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(GCC_INSTALL_VERSION)/; \
	fi
	for a in libstdc++.a libsupc++.a libstdc++exp.a libstdc++fs.a libgomp.a libatomic.a libquadmath.a; do \
		if [ -f "$(PKG_INSTALL_DIR)/usr/lib/$$$$a" ]; then \
			$(CP) "$(PKG_INSTALL_DIR)/usr/lib/$$$$a" $(1)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(GCC_INSTALL_VERSION)/; \
		fi; \
	done
	if [ "$(GCC_MAJOR_VERSION)" = 16 ]; then \
		$(CP) $(PKG_INSTALL_DIR)/usr/lib/libatomic_asneeded.so \
			$(PKG_INSTALL_DIR)/usr/lib/libatomic_asneeded.a \
			$(PKG_INSTALL_DIR)/usr/lib/libgcc_s_asneeded.so \
			$(1)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(GCC_INSTALL_VERSION)/; \
	fi
	ln -snf ../../../libstdc++.so.6 $(1)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(GCC_INSTALL_VERSION)/libstdc++.so
	ln -snf ../../../libatomic.so.1 $(1)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(GCC_INSTALL_VERSION)/libatomic.so
	ln -snf ../../../libquadmath.so.0 $(1)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(GCC_INSTALL_VERSION)/libquadmath.so
	ln -snf ../../../libgomp.so.1 $(1)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(GCC_INSTALL_VERSION)/libgomp.so
	ln -snf ../gcc/$(REAL_GNU_TARGET_NAME)/$(GCC_INSTALL_VERSION)/liblto_plugin.so $(1)/usr/lib/bfd-plugins/liblto_plugin.so
	rm -f $(1)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(GCC_INSTALL_VERSION)/libcc1*
endef

$(eval $(call BuildPackage,libgcc))
$(eval $(call BuildPackage,libstdcpp))
$(eval $(call BuildPackage,libatomic))
$(eval $(call BuildPackage,libquadmath))
$(eval $(call BuildPackage,libgomp))

$(eval $(call BuildPackage,gcc))

ifeq ($(NATIVE_BOOTSTRAP_STAGE),m1)
.PHONY: native-gcc-stage1
native-gcc-stage1: $(STAMP_CONFIGURED)
	$(NATIVE_GCC_STAGE1_RUN) --script '/usr/bin/make OPENWRT_BUILD_STAGE1=1 -j$(NATIVE_JOBS) $(foreach flag,$(NATIVE_GCC_FLAG_NAMES),$(flag)="$${$(flag)}") stage1-bubble'
endif
