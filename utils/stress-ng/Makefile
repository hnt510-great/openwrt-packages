#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=stress-ng
PKG_VERSION:=0.22.01
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/ColinIanKing/stress-ng/tar.gz/refs/tags/V$(PKG_VERSION)?
PKG_HASH:=67e75894da3f634b85992069b0a888893221a77a3db5e3293cdddd0b1c0d4705

PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>
PKG_LICENSE:=GPL-2.0-only
PKG_LICENSE_FILES:=COPYING

PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1
# For MIPS there is some inline assembly, and this won't compile without '-mno-mips16'
PKG_BUILD_FLAGS:=no-mips16

NATIVE_DEV_DEPENDS:=STRESS_NG_LIB_ACL:libacl-dev STRESS_NG_LIB_AIO:libaio-dev \
	STRESS_NG_LIB_APPARMOR:libapparmor-dev STRESS_NG_LIB_BSD:libbsd-dev \
	STRESS_NG_LIB_CRYPT:libcrypt-compat-dev STRESS_NG_LIB_GMP:libgmp-dev \
	STRESS_NG_LIB_JPEG:libjpeg-turbo-dev STRESS_NG_LIB_KMOD:libkmod-dev \
	STRESS_NG_LIB_LZMA:liblzma-dev STRESS_NG_LIB_MD:libmd-dev \
	STRESS_NG_LIB_MPFR:libmpfr-dev STRESS_NG_LIB_SCTP:libsctp-dev \
	STRESS_NG_LIB_XXHASH:libxxhash-dev STRESS_NG_LIB_Z:zlib-dev

include $(INCLUDE_DIR)/package.mk

define Package/stress-ng
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=stress-ng is a stress test utility
  URL:=https://github.com/ColinIanKing/stress-ng
  DEPENDS:=+libatomic \
	   +STRESS_NG_LIB_CRYPT:libcrypt-compat \
	   +STRESS_NG_LIB_ACL:libacl \
	   +STRESS_NG_LIB_AIO:libaio \
	   +STRESS_NG_LIB_APPARMOR:libapparmor \
	   +STRESS_NG_LIB_BSD:libbsd \
	   +STRESS_NG_LIB_GMP:libgmp \
	   +STRESS_NG_LIB_JPEG:libjpeg \
	   +STRESS_NG_LIB_KMOD:libkmod \
	   +STRESS_NG_LIB_LZMA:liblzma \
	   +STRESS_NG_LIB_MD:libmd \
	   +STRESS_NG_LIB_MPFR:libmpfr \
	   +STRESS_NG_LIB_SCTP:libsctp \
	   +STRESS_NG_LIB_XXHASH:libxxhash \
	   +STRESS_NG_LIB_Z:zlib
  PROVIDES:=stress
endef

define Package/stress-ng/config
	source "$(SOURCE)/Config.in"
endef

define Package/stress-ng/description
stress-ng will stress test a computer system in various selectable ways. It
was designed to exercise various physical subsystems of a computer as well as
the various operating system kernel interfaces.
endef

STRESS_NG_LIBS:=ACL AIO APPARMOR BSD CRYPT GMP JPEG KMOD LZMA MD MPFR SCTP XXHASH Z

NATIVE_MAKE_FLAGS += \
	KERNEL=Linux \
	LIB_ATOMIC=-latomic

# The recipe has no build or runtime options for these libraries.
NATIVE_MAKE_FLAGS += \
	LIB_EGL= \
	LIB_GBM= \
	LIB_GLES2= \
	LIB_IPSEC_MB= \
	LIB_JUDY=

# libnl is in the feed, but the netlink stressors do not warrant pulling it
# in; disable the 0.21.04 probes so the build neither links libnl nor gains
# an undeclared runtime dependency.
NATIVE_MAKE_FLAGS += \
	LIB_NL= \
	LIB_GENL=

NATIVE_MAKE_FLAGS += $(foreach l,$(STRESS_NG_LIBS),$(if $(CONFIG_STRESS_NG_LIB_$(l)),,LIB_$(l)=))

NATIVE_MAKE_INSTALL_FLAGS += $(NATIVE_MAKE_FLAGS)

define Package/stress-ng/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/stress-ng $(1)/usr/bin/
endef

$(eval $(call BuildPackage,stress-ng))
