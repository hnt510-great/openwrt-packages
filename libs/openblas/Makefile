#
# Copyright (C) 2021 Alexandru Ardelean <ardeleanalex@gmail.com>
#

include $(TOPDIR)/rules.mk

PKG_NAME:=OpenBLAS
PKG_VERSION:=0.3.34
PKG_RELEASE:=2

PKG_SOURCE:=OpenBLAS-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://github.com/OpenMathLib/OpenBLAS/releases/download/v$(PKG_VERSION)/
PKG_HASH:=cd7e129868320cc2d033afa920e31202dfe0b8066a5b66661900ccc0f197dfed
PKG_LICENSE:=BSD-3-Clause
PKG_CPE_ID:=cpe:/a:openblas_project:openblas
PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>

PKG_BUILD_FLAGS:=no-mips16
PKG_BUILD_PARALLEL:=1
PKG_INSTALL:=1

NATIVE_TOOL_DEPENDS += INSTALL_GFORTRAN:gcc-gfortran
PKG_CONFIG_DEPENDS += CONFIG_OPENBLAS_TARGET_OVERRIDE CONFIG_INSTALL_GFORTRAN

include $(INCLUDE_DIR)/package.mk

define Package/openblas
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=An optimized library for BLAS (Basic Linear Algebra Subprograms)
  URL:=https://www.openblas.net/
  DEPENDS:= \
       @!arc \
       @!powerpc \
       @!SOFT_FLOAT \
       +INSTALL_GFORTRAN:libgfortran5
endef

define Package/openblas/description
  OpenBLAS is an optimized BLAS (Basic Linear Algebra Subprograms) library
  based on GotoBLAS2 1.13 BSD version.
endef

define Package/openblas/config
menu "Configuration"
depends on PACKAGE_openblas

config OPENBLAS_TARGET_OVERRIDE
	string
	prompt "Manual CPU target override (from the OpenBLAS TargetList.txt file)"

endmenu
endef

OPENBLAS_TARGET=$(call qstrip,$(CONFIG_OPENBLAS_TARGET_OVERRIDE))

ifeq ($(OPENBLAS_TARGET),)
# initialize to GENERIC as default
OPENBLAS_TARGET:=GENERIC

ifneq ($(findstring cortex-a9,$(CONFIG_CPU_TYPE)),)
	ifneq ($(findstring neon,$(CONFIG_CPU_TYPE)),)
		# CORTEXA9 relies on NEON
		OPENBLAS_TARGET:=CORTEXA9
	else
		# Fallback for CPUs without NEON
		OPENBLAS_TARGET:=ARMV7
	endif
else ifneq ($(findstring cortex-a15,$(CONFIG_CPU_TYPE)),)
	OPENBLAS_TARGET:=CORTEXA15
else ifneq ($(findstring cortex-a53,$(CONFIG_CPU_TYPE)),)
	OPENBLAS_TARGET:=CORTEXA53
else ifneq ($(findstring cortex-a72,$(CONFIG_CPU_TYPE)),)
	OPENBLAS_TARGET:=CORTEXA72
else ifeq ($(ARCH),aarch64)
  OPENBLAS_TARGET:=ARMV8
else ifeq ($(ARCH),arm)
  OPENBLAS_TARGET:=ARMV5
else ifeq ($(ARCH),mips)
  OPENBLAS_TARGET:=MIPS24K
else ifeq ($(ARCH),mipsel)
  OPENBLAS_TARGET:=MIPS24K
else ifeq ($(ARCH),powerpc)
  OPENBLAS_TARGET:=PPC440
else ifeq ($(ARCH),riscv64)
  OPENBLAS_TARGET:=RISCV64_GENERIC
endif
endif # ifeq ($(OPENBLAS_TARGET),)

ifeq ($(CONFIG_ARCH_64BIT),y)
OPENBLAS_BINARY:=64
else
OPENBLAS_BINARY:=32
endif

NATIVE_MAKE_FLAGS += \
	BINARY=$(OPENBLAS_BINARY) \
	MAKE_NB_JOBS=-1 \
	NUM_THREADS=2 \
	USE_OPENMP=0 \
	PREFIX=/usr \
	COMMON_OPT="" \
	ONLY_CBLAS=1 \
	TARGET=$(call qstrip,$(OPENBLAS_TARGET))

# The 24K, 74K and 1004K cores have no MSA, which OpenBLAS enables
# whenever the compiler supports it.
ifeq ($(OPENBLAS_TARGET),MIPS24K)
NATIVE_MAKE_FLAGS += NO_MSA=1 MSA_FLAGS=""
endif

ifneq ($(CONFIG_INSTALL_GFORTRAN),y)
NATIVE_MAKE_FLAGS += NOFORTRAN=1
endif

NATIVE_MAKE_INSTALL_FLAGS += $(NATIVE_MAKE_FLAGS)

define Package/openblas/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libopenblas.so.* $(PKG_INSTALL_DIR)/usr/lib/libopenblas_*.so $(1)/usr/lib/
endef

$(eval $(call BuildPackage,openblas))

define Package/openblas-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for openblas
  DEPENDS:=+openblas
endef

define Package/openblas-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/* $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libopenblas.so $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libopenblas*.a $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/openblas.pc $(1)/usr/lib/pkgconfig/
	$(INSTALL_DIR) $(1)/usr/lib/cmake
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/cmake/* $(1)/usr/lib/cmake/
endef

$(eval $(call BuildPackage,openblas-dev))
