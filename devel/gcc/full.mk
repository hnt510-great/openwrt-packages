# SPDX-License-Identifier: GPL-2.0-only
# Repackage the verified GCC installation separately from the compiler root.
GCC16_RUNTIME:=libitm1 libasan8 libhwasan0 libubsan1 liblsan0 libtsan2 libgfortran5 libobjc4 \
	libgo25 libga68-2 libgnat16 libgnarl16 libgphobos7 libgdruntime7 \
	libm2cor21 libm2iso21 libm2log21 libm2min21 libm2pim21
GCC16_32:=lib32-gcc1 lib32-stdcpp6 lib32-atomic1 lib32-gomp1 lib32-quadmath1 lib32-gcc-extra
GCC16_FRONTENDS:=gcc-gfortran gcc-objc gcc-objcxx gcc-go gcc-gm2 gcc-algol68 \
	gcc-gnat gcc-gdc gcc-cobol-frontend gcc-libitm gcc-sanitizers gcc-multilib \
	gcc-plugin-nvptx
gcc-gfortran_deps:=+libgfortran5
gcc-objc_deps:=+libobjc4
gcc-objcxx_deps:=+gcc-objc
gcc-go_deps:=+libgo25
gcc-gm2_deps:=+libm2cor21 +libm2iso21 +libm2log21 +libm2min21 +libm2pim21
gcc-algol68_deps:=+libga68-2
gcc-gnat_deps:=+libgnat16 +libgnarl16
gcc-gdc_deps:=+libgphobos7 +libgdruntime7
gcc-libitm_deps:=+libitm1
gcc-sanitizers_deps:=+libasan8 +libhwasan0 +libubsan1 +liblsan0 +libtsan2
gcc-multilib_deps:=+libc32-dev $(addprefix +,$(GCC16_32))

libgfortran5_deps:=+libquadmath
libgnarl16_deps:=+libgnat16
libgphobos7_deps:=+libgdruntime7
lib32-stdcpp6_deps:=+lib32-gcc1
lib32-gcc-extra_deps:=+lib32-gcc1 +lib32-stdcpp6 +lib32-gomp1 +lib32-atomic1 +lib32-quadmath1
lib32-gomp1_deps:=+lib32-gcc1
lib32-quadmath1_deps:=+lib32-gcc1
lib32-atomic1_deps:=+lib32-gcc1

# Resolve each package's release independently, including ABI rebuilds.
gcc16_version = $(or $(ELF_REBUILD_$(1)_$(PKG_VERSION)-r$(PKG_RELEASE)),$(PKG_VERSION)-r$(PKG_RELEASE))
# ld needs the i386 emulation search path for indirect 32-bit dependencies.
gcc16_peer = gcc (=$(call gcc16_version,gcc))$(if $(filter gcc-plugin-%,$(1)),$(comma) libgomp (=$(call gcc16_version,libgomp)))$(if $(filter gcc-multilib,$(1)),$(comma) binutils (>=2.46.1-r2))

define GCC16Package
  define Package/$(1)
    $(call Package/gcc-runtime/Default)
    TITLE:=GCC 16 $(1)
    DEPENDS:=@GCC_USE_VERSION_16 $(if $(filter gcc-%,$(1)),+gcc,$(if $(filter lib32-%,$(1)),$(if $(filter-out lib32-gcc1,$(1)),+libc32),+libgcc)) $($(1)_deps)
    $(if $(filter gcc-%,$(1)),EXTRA_DEPENDS:=$(call gcc16_peer,$(1)))
  endef
  define Package/$(1)/install
	$$(call Native/Gcc/Install,$$(1),$(1))
  endef
endef

$(foreach pkg,$(GCC16_RUNTIME) $(GCC16_32) $(GCC16_FRONTENDS),$(eval $(call GCC16Package,$(pkg))))
$(foreach pkg,$(GCC16_RUNTIME) $(GCC16_32) $(GCC16_FRONTENDS),$(eval $(call BuildPackage,$(pkg))))
