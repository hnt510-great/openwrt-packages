# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=mpich
PKG_VERSION:=4.3.2
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://www.mpich.org/static/downloads/$(PKG_VERSION)
PKG_HASH:=47d774587a7156a53752218c811c852e70ac44db9c502dc3f399b4cb817e3818

# MPICH builds its bundled json-c as an embedded library.
PKG_LICENSE:=mpich2 MIT
PKG_LICENSE_FILES:=COPYRIGHT modules/json-c/COPYING
PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1

NATIVE_TOOL_DEPENDS:=perl bash

include $(INCLUDE_DIR)/package.mk

define Package/mpich/Default
  URL:=https://www.mpich.org/
  DEPENDS:=@TARGET_x86_64 @USE_GLIBC
endef

define Package/libmpich
  $(call Package/mpich/Default)
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=MPICH message passing library
  DEPENDS+=+libpthread +librt
  ABI_VERSION:=12
endef

define Package/libmpich-dev
  $(call Package/mpich/Default)
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=MPICH headers and linker files
  DEPENDS+=+libmpich
endef

define Package/mpich
  $(call Package/mpich/Default)
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=MPICH local process launcher and information tools
  DEPENDS+=+libmpich
endef

define Package/mpich-compiler
  $(call Package/mpich/Default)
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=MPICH C and C++ compiler drivers
  DEPENDS+=+libmpich-dev +bash +gcc
endef

# CH3 sockets and the embedded PMI-1 implementation support local
# multiprocess jobs with gforker. Boost.MPI uses MPI's C API from C++.
# MPICH still installs mpicxx when C++ works without the old MPI C++ API.
NATIVE_CONFIGURE_ARGS += \
	--with-device=ch3:sock \
	--with-pm=gforker \
	--with-datatype-engine=dataloop \
	--with-wrapper-dl-type=none \
	--without-hwloc \
	--disable-fast \
	--disable-fortran \
	--disable-cxx \
	--disable-romio \
	--disable-doc \
	--enable-shared \
	--enable-static

# MPICH records ordinary flags in mpicc, mpicxx and mpich.pc. Keep the
# package's own compiler and linker flags private to its library build.
define Build/Configure
	$(NATIVE_PKG_RUN) --script 'MPICHLIB_CFLAGS="$$$$CFLAGS" MPICHLIB_CXXFLAGS="$$$$CXXFLAGS" \
		MPICHLIB_CPPFLAGS="$$$${CPPFLAGS:-}" MPICHLIB_LDFLAGS="$$$$LDFLAGS" \
		CFLAGS= CXXFLAGS= CPPFLAGS= LDFLAGS= ./configure $(NATIVE_CONFIGURE_ARGS)'
endef

define Package/libmpich/install
	$(INSTALL_DIR) $(1)/usr/lib $(1)/usr/share/licenses/mpich
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libmpi.so.* $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/COPYRIGHT $(PKG_BUILD_DIR)/modules/json-c/COPYING $(1)/usr/share/licenses/mpich/
endef

define Package/libmpich-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/include/*.h $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libmpi.a $(PKG_INSTALL_DIR)/usr/lib/*.so $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/mpich.pc $(1)/usr/lib/pkgconfig/
endef

define Package/mpich/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/{mpiexec,mpichversion,mpivars} $(1)/usr/bin/
endef

define Package/mpich-compiler/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/etc
	$(CP) $(PKG_INSTALL_DIR)/usr/bin/{mpicc,mpicxx,mpic++} $(1)/usr/bin/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/etc/mpixxx_opts.conf $(1)/etc/
endef

$(eval $(call BuildPackage,libmpich))
$(eval $(call BuildPackage,libmpich-dev))
$(eval $(call BuildPackage,mpich))
$(eval $(call BuildPackage,mpich-compiler))
