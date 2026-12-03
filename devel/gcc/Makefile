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
GCC_VERSION:=$(call qstrip,$(CONFIG_GCC_VERSION))
PKG_VERSION:=$(firstword $(subst +, ,$(GCC_VERSION)))
GCC_MAJOR_VERSION:=$(word 1,$(subst ., ,$(PKG_VERSION)))
ifeq ($(NATIVE_BUILD),1)
PKG_RELEASE:=$(or $(NATIVE_PKG_RELEASE),19)
else
PKG_RELEASE:=18
endif
GCC_DIR:=$(PKG_NAME)-$(PKG_VERSION)

PKG_SOURCE_URL:=@GNU/gcc/gcc-$(PKG_VERSION)
PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_INSTALL:=1
ifneq ($(NATIVE_BUILD),1)
PKG_FIXUP:=libtool
endif
PKG_BUILD_PARALLEL:=1

PKG_CPE_ID:=cpe:/a:gnu:gcc

ifeq ($(PKG_VERSION),13.4.0)
  PKG_HASH:=9c4ce6dbb040568fdc545588ac03c5cbc95a8dbf0c7aa490170843afb59ca8f5
endif

ifeq ($(PKG_VERSION),14.4.0)
  PKG_HASH:=752b6f567beac83159c77a7680b1316bdd784738bff9a9d070112c09da90f6d9
endif

ifeq ($(PKG_VERSION),15.3.0)
  PKG_HASH:=fa59c1beef8995f27c4d71c1df227587189315d3e6faff1bb4306e61b0c530eb
endif

PATCH_DIR:=patches-$(GCC_MAJOR_VERSION).x

include $(INCLUDE_DIR)/package.mk

ifeq ($(NATIVE_BUILD),1)
# libc and libgcc both need each other at runtime. Keep the reverse edge in
# APK metadata so Kconfig and the bootstrap scheduler can select libc first.
PKG_DEFAULT_DEPENDS = $(if $(filter libgcc,$(1)),,+libc)
endif

define Package/gcc
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=gcc
  MAINTAINER:=W. Michael Petullo <mike@flyn.org>
  DEPENDS:= $(if $(filter 1,$(NATIVE_BUILD)),+binutils +libc-dev +linux-uapi-headers +libgcc +libstdcpp +libatomic +libquadmath +libgomp +libzstd +zlib,+binutils +libstdcpp +libzstd @!arc)
  MENU:=1
endef

define Package/gcc/config
  source "$(SOURCE)/Config.in"
endef

ifeq ($(CONFIG_INCLUDE_STATIC_LIBC),y)
	COPY_STATIC_LIBC=cp -a $(TOOLCHAIN_ROOT_DIR)/lib/libc.a $(1)/usr/lib/$(PKG_NAME)/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)
endif

ifeq ($(CONFIG_INCLUDE_STATIC_LIBPTHREAD),y)
	COPY_STATIC_LIBPTHREAD=cp -a $(TOOLCHAIN_ROOT_DIR)/lib/libpthread.a $(1)/usr/lib/$(PKG_NAME)/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)
endif

ifeq ($(CONFIG_INCLUDE_STATIC_LIBSTDC),y)
	COPY_STATIC_LIBSTDC=cp -a $(TOOLCHAIN_ROOT_DIR)/lib/libstdc++.a $(1)/usr/lib/$(PKG_NAME)/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)
endif

ifeq ($(CONFIG_INCLUDE_STATIC_LINK_SPEC),y)
	INSTALL_STATIC_SPEC=g++ -dumpspecs |sed s/--start-group}\ %G\ %L\ /--start-group}\ %G\ %L\ -lstdc++\ -lgcc_pic\ / >/usr/lib/$(PKG_NAME)/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)/specs
	REMOVE_STATIC_SPEC=rm /usr/lib/$(PKG_NAME)/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)/specs
endif

TARGET_LANGUAGES:="c,c++"
BUGURL=https://dev.openwrt.org/
PKGVERSION=OpenWrt GCC $(PKG_VERSION)
TARGET_CPPFLAGS += -D_GLIBCXX_INCLUDE_NEXT_C_HEADERS

ifneq ($(NATIVE_BUILD),1)
# not using sstrip here as this messes up the .so's somehow
STRIP:=$(firstword $(TOOLCHAIN_BIN_DIRS))/$(TARGET_CROSS)strip
RSTRIP:= \
	NM="$(firstword $(TOOLCHAIN_BIN_DIRS))/$(TARGET_CROSS)nm" \
	STRIP="$(STRIP)" \
	STRIP_KMOD="$(STRIP) --strip-debug" \
	$(SCRIPT_DIR)/rstrip.sh
endif

ifneq ($(CONFIG_SOFT_FLOAT),y)
	ifeq ($(CONFIG_arm),y)
		ARM_FLOAT_OPTION:= --with-float=hard
	endif
endif

ifeq ($(NATIVE_BUILD),1)

NATIVE_FLAGS_PROFILE:=gcc-bootstrap
NATIVE_BUILD_DIR:=$(PKG_BUILD_DIR)-build
NATIVE_RO_SRC:=1
NATIVE_GCC_BOOTSTRAP?=1
NATIVE_GCC_PKGVERSION?=OpenWrt GCC $(PKG_VERSION) native-m2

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
  EXTRA_DEPENDS:=$(if $(filter 1,$(NATIVE_BUILD)),libc)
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
endef

define Build/Configure
	rm -rf $(NATIVE_BUILD_DIR)
	mkdir -p $(NATIVE_BUILD_DIR)
	$(NATIVE_PKG_RUN) --script ' \
		/work/src/configure \
			--build=x86_64-openwrt-linux-gnu \
			--host=x86_64-openwrt-linux-gnu \
			--target=x86_64-openwrt-linux-gnu \
			--prefix=/usr \
			--libdir=/usr/lib \
			--libexecdir=/usr/lib \
			$(if $(filter 1,$(NATIVE_GCC_BOOTSTRAP)),--enable-bootstrap --with-build-config=no,--disable-bootstrap) \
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
			--disable-libmpx \
			--disable-libmudflap \
			--disable-libcilkrts \
			--disable-decimal-float \
			--disable-libstdcxx-pch \
			--disable-werror'
endef

ifeq ($(NATIVE_GCC_BOOTSTRAP),1)
define Build/Compile
	$(NATIVE_PKG_RUN) --script ' \
		/usr/bin/make -j$(NATIVE_JOBS) \
			STAGE1_CFLAGS="$$$${STAGE1_CFLAGS}" \
			BOOT_CFLAGS="$$$${BOOT_CFLAGS}" \
			BOOT_LDFLAGS="$$$${BOOT_LDFLAGS}" \
			CFLAGS_FOR_TARGET="$$$${CFLAGS_FOR_TARGET}" \
			CXXFLAGS_FOR_TARGET="$$$${CXXFLAGS_FOR_TARGET}" \
			LDFLAGS_FOR_TARGET="$$$${LDFLAGS_FOR_TARGET}" \
			bootstrap'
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
	$(NATIVE_PKG_RUN) -- /usr/bin/make DESTDIR=/work/destdir install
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
		$(REAL_GNU_TARGET_NAME)-gcc-$(PKG_VERSION) \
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
		$(CP) "$(PKG_INSTALL_DIR)/usr/lib/libgcc_s.so" $(1)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)/; \
		sed -i -e 's,/usr/lib/,,g' -e 's,/lib/,,g' $(1)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)/libgcc_s.so; \
	fi
	if [ -f "$(PKG_INSTALL_DIR)/usr/lib/libgomp.spec" ]; then \
		$(CP) "$(PKG_INSTALL_DIR)/usr/lib/libgomp.spec" $(1)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)/; \
	fi
	for a in libstdc++.a libsupc++.a libstdc++exp.a libstdc++fs.a libgomp.a libatomic.a libquadmath.a; do \
		if [ -f "$(PKG_INSTALL_DIR)/usr/lib/$$$$a" ]; then \
			$(CP) "$(PKG_INSTALL_DIR)/usr/lib/$$$$a" $(1)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)/; \
		fi; \
	done
	ln -snf ../../../libstdc++.so.6 $(1)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)/libstdc++.so
	ln -snf ../../../libatomic.so.1 $(1)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)/libatomic.so
	ln -snf ../../../libquadmath.so.0 $(1)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)/libquadmath.so
	ln -snf ../../../libgomp.so.1 $(1)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)/libgomp.so
	ln -snf ../gcc/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)/liblto_plugin.so $(1)/usr/lib/bfd-plugins/liblto_plugin.so
	rm -f $(1)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)/libcc1*
endef

$(eval $(call BuildPackage,libgcc))
$(eval $(call BuildPackage,libstdcpp))
$(eval $(call BuildPackage,libatomic))
$(eval $(call BuildPackage,libquadmath))
$(eval $(call BuildPackage,libgomp))

else # NATIVE_BUILD != 1

GMPSRC=gmp-6.1.0

define Download/gmp
  URL:=https://gcc.gnu.org/pub/gcc/infrastructure/
  FILE:=$(GMPSRC).tar.bz2
  HASH:=498449a994efeba527885c10405993427995d3f86b8768d8cdf8d9dd7c6b73e8
endef
$(eval $(call Download,gmp))

MPCSRC=mpc-1.0.3

define Download/mpc
  URL:=https://gcc.gnu.org/pub/gcc/infrastructure/
  FILE:=$(MPCSRC).tar.gz
  HASH:=617decc6ea09889fb08ede330917a00b16809b8db88c29c31bfbb49cbf88ecc3
endef
$(eval $(call Download,mpc))

MPFRSRC=mpfr-3.1.4

define Download/mpfr
  URL:=https://gcc.gnu.org/pub/gcc/infrastructure/
  FILE:=$(MPFRSRC).tar.bz2
  HASH:=d3103a80cdad2407ed581f3618c4bed04e0c92d1cf771a65ead662cc397f7775
endef
$(eval $(call Download,mpfr))

define Build/Prepare
	$(PKG_UNPACK)
#	we have to download and unpack additional stuff before patching
	tar -C $(PKG_BUILD_DIR) -xvjf $(DL_DIR)/$(GMPSRC).tar.bz2
	ln -sf $(PKG_BUILD_DIR)/$(GMPSRC) $(PKG_BUILD_DIR)/gmp
	tar -C $(PKG_BUILD_DIR) -xvzf $(DL_DIR)/$(MPCSRC).tar.gz
	ln -sf $(PKG_BUILD_DIR)/$(MPCSRC) $(PKG_BUILD_DIR)/mpc
	tar -C $(PKG_BUILD_DIR) -xvjf $(DL_DIR)/$(MPFRSRC).tar.bz2
	ln -sf $(PKG_BUILD_DIR)/$(MPFRSRC) $(PKG_BUILD_DIR)/mpfr
	$(Build/Patch)
#	poor man's fix for `none-openwrt-linux' not recognized when building with musl
	cp $(PKG_BUILD_DIR)/config.sub $(PKG_BUILD_DIR)/mpfr/
	cp $(PKG_BUILD_DIR)/config.sub $(PKG_BUILD_DIR)/gmp/
	chmod u+w $(PKG_BUILD_DIR)/mpc/config.sub
	cp $(PKG_BUILD_DIR)/config.sub $(PKG_BUILD_DIR)/mpc/
endef

CONFIGURE_ARGS += CXXFLAGS_FOR_TARGET="-g -O2 -D_GLIBCXX_INCLUDE_NEXT_C_HEADERS"

define Build/Configure
	(cd $(PKG_BUILD_DIR); rm -f config.cache; \
		SHELL="$(BASH)" \
		$(TARGET_CONFIGURE_OPTS) \
		$(PKG_BUILD_DIR)/configure \
			$(CONFIGURE_ARGS) \
			--build=$(GNU_HOST_NAME) \
			--host=$(REAL_GNU_TARGET_NAME) \
			--target=$(REAL_GNU_TARGET_NAME) \
			--enable-languages=$(TARGET_LANGUAGES) \
			--with-bugurl=$(BUGURL) \
			--with-pkgversion="$(PKGVERSION)" \
			--enable-shared \
			$(if $(CONFIG_LIBC_USE_GLIBC),--enable-default-pie) \
			$(if $(CONFIG_LIBC_USE_GLIBC),--enable,--disable)-__cxa_atexit \
			--enable-libstdcxx-dual-abi \
			--with-default-libstdcxx-abi=$(if $(CONFIG_LIBC_USE_GLIBC),new,gcc4-compatible) \
			--enable-target-optspace \
			--with-gnu-ld \
			--disable-nls \
			--disable-libsanitizer \
			--disable-libvtv \
			--disable-libcilkrts \
			--disable-libmudflap \
			--disable-libmpx \
			--disable-multilib \
			--disable-libgomp \
			--disable-libquadmath \
			--disable-libssp \
			--disable-decimal-float \
			--disable-libstdcxx-pch \
			--with-host-libstdcxx=-lstdc++ \
			--prefix=/usr \
			--libexecdir=/usr/lib \
			--with-local-prefix=/usr \
			--with-stage1-ldflags=-lstdc++ \
			$(ARM_FLOAT_OPTION) \
			$(SOFT_FLOAT_CONFIG_OPTION) \
			$(call qstrip,$(CONFIG_EXTRA_GCC_CONFIG_OPTIONS)) \
	);
endef

define Build/Compile
	export SHELL="$(BASH)"; $(MAKE_VARS) $(MAKE) $(PKG_JOBS) -C $(PKG_BUILD_DIR) \
			DESTDIR="$(PKG_INSTALL_DIR)" $(MAKE_ARGS) all
	export SHELL="$(BASH)"; $(MAKE_VARS) $(MAKE) $(PKG_JOBS) -C $(PKG_BUILD_DIR) \
			DESTDIR="$(PKG_INSTALL_DIR)" $(MAKE_ARGS) install
endef

ENVCFLAGS:="$(TARGET_OPTIMIZATION) $(EXTRA_OPTIMIZATION)
ifeq ($(CONFIG_SOFT_FLOAT),y)
    ifeq ($(CONFIG_arm),y)
	ENVCFLAGS+= -mfloat-abi=soft
    else
	ENVCFLAGS+= -msoft-float
    endif
endif
ENVCFLAGS+="

ENVLDFLAGS:="-Wl,-rpath=/usr/lib -Wl,--dynamic-linker=/usr/lib/$(DYNLINKER) -L/usr/lib, -lstdc++"

define Package/gcc/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/lib $(1)/usr/lib/$(PKG_NAME)/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)
	cp -ar $(PKG_INSTALL_DIR)/usr/include $(1)/usr
	cp -a $(PKG_INSTALL_DIR)/usr/bin/{$(REAL_GNU_TARGET_NAME)-{g++,gcc},cpp,gcov} $(1)/usr/bin
	ln -s $(REAL_GNU_TARGET_NAME)-g++ $(1)/usr/bin/c++
	ln -s $(REAL_GNU_TARGET_NAME)-g++ $(1)/usr/bin/g++
	ln -s $(REAL_GNU_TARGET_NAME)-g++ $(1)/usr/bin/$(REAL_GNU_TARGET_NAME)-c++
	ln -s $(REAL_GNU_TARGET_NAME)-gcc $(1)/usr/bin/gcc
	ln -s $(REAL_GNU_TARGET_NAME)-gcc $(1)/usr/bin/cc
	ln -s $(REAL_GNU_TARGET_NAME)-gcc $(1)/usr/bin/$(REAL_GNU_TARGET_NAME)-gcc-$(PKG_VERSION)
	cp -ar $(PKG_INSTALL_DIR)/usr/lib/gcc $(1)/usr/lib
	# Cross-building native GCC can miss the target libc limits.h probe.
	# Restore GCC's standard wrapper so limits.h also exports libc/POSIX limits.
	cat $(PKG_BUILD_DIR)/gcc/limitx.h $(PKG_BUILD_DIR)/gcc/glimits.h \
		$(PKG_BUILD_DIR)/gcc/limity.h > \
		$(1)/usr/lib/gcc/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)/include/limits.h
	cp -ar $(TOOLCHAIN_ROOT_DIR)/include $(1)/usr
	cp -a $(TOOLCHAIN_ROOT_DIR)/lib/*.{o,so*} $(1)/usr/lib/$(PKG_NAME)/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)
	cp -a $(TOOLCHAIN_ROOT_DIR)/lib/*nonshared*.a  $(1)/usr/lib/$(PKG_NAME)/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)
	cp -a $(TOOLCHAIN_ROOT_DIR)/lib/libm.a  $(1)/usr/lib/$(PKG_NAME)/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)
ifeq ($(CONFIG_LIBC_USE_GLIBC),y)
	for stub in libpthread.a libdl.a librt.a libutil.a libanl.a; do \
		if [ -f "$(TOOLCHAIN_ROOT_DIR)/lib/$$$$stub" ]; then \
			cp -a "$(TOOLCHAIN_ROOT_DIR)/lib/$$$$stub" $(1)/usr/lib/$(PKG_NAME)/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)/; \
		fi; \
	done
endif
	$(COPY_STATIC_LIBC)
	$(COPY_STATIC_LIBPTHREAD)
	$(COPY_STATIC_LIBSTDC)
	rm -f $(1)/usr/lib/$(PKG_NAME)/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)/libgo*
	rm -f $(1)/usr/lib/$(PKG_NAME)/$(REAL_GNU_TARGET_NAME)/$(PKG_VERSION)/libcc1*
	echo '#!/bin/sh' > $(1)/usr/bin/gcc_env.sh
	echo 'export LDFLAGS=$(ENVLDFLAGS)' >> $(1)/usr/bin/gcc_env.sh
	echo 'export CFLAGS=$(ENVCFLAGS)' >> $(1)/usr/bin/gcc_env.sh
	chmod +x $(1)/usr/bin/gcc_env.sh
endef

ifeq ($(CONFIG_INCLUDE_STATIC_LINK_SPEC),y)
define Package/gcc/postinst
#!/bin/sh

$(INSTALL_STATIC_SPEC)
endef

define Package/gcc/postrm
#!/bin/sh

$(REMOVE_STATIC_SPEC)
endef
endif

endif # NATIVE_BUILD

$(eval $(call BuildPackage,gcc))
