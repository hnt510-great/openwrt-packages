# SPDX-License-Identifier: GPL-2.0-only

define Build/Configure
	:
endef

define Build/Compile
	$(NATIVE_PKG_RUN) --script 'make -j$(NATIVE_JOBS) -C lib PREFIX=/usr LIBDIR=/usr/lib INCLUDEDIR=/usr/include ZSTD_LEGACY_SUPPORT=7 MOREFLAGS="$$$${CFLAGS} -flto=auto $$$${LDFLAGS}" libzstd-release libzstd.pc'
endef

define Build/Install
	$(NATIVE_PKG_RUN) --script 'make -C lib DESTDIR=/work/destdir PREFIX=/usr LIBDIR=/usr/lib INCLUDEDIR=/usr/include install-shared install-includes install-pc'
endef
