#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=python-selinux
PKG_VERSION:=3.10
PKG_RELEASE:=3

SRC_NAME:=libselinux
PKG_SOURCE:=$(SRC_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://github.com/SELinuxProject/selinux/releases/download/$(PKG_VERSION)
PKG_HASH:=1ef216c5b56fb7e0a51cd2909787a175a17ee391e0467894807873539ebe766b
PKG_BUILD_DIR:=$(BUILD_DIR)/$(PKG_NAME)/$(SRC_NAME)-$(PKG_VERSION)

PKG_MAINTAINER:=Thomas Petazzoni <thomas.petazzoni@bootlin.com>
PKG_LICENSE:=libselinux-1.0
PKG_LICENSE_FILES:=LICENSE
PKG_CPE_ID:=cpe:/a:selinuxproject:libselinux

PKG_BUILD_PARALLEL:=1
PYTHON3_PKG_BUILD:=0

NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer swig python3-setuptools python3-pip
NATIVE_DEV_DEPENDS:=python3-dev libselinux-dev libsepol-dev libpcre2-dev

include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-selinux
  SUBMENU:=Python
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=SELinux runtime library bindings
  DEPENDS:=+python3 +libselinux +USE_MUSL:musl-fts
  URL:=https://github.com/selinuxproject
endef

define Package/python3-selinux/description
	libselinux is the runtime SELinux library that provides
	interfaces (e.g. library functions for the SELinux kernel
	APIs like getcon(), other support functions like
	getseuserbyname()) to SELinux-aware applications. libselinux
	may use the shared libsepol to manipulate the binary policy
	if necessary (e.g. to downgrade the policy format to an
	older version supported by the kernel) when loading policy.

	This package provides the Python bindings for libselinux.
endef

NATIVE_EXTRA_ENV+=PIP_NO_INDEX=1
NATIVE_MAKE_FLAGS+=PYTHON=/usr/bin/python3 SHLIBDIR=/usr/lib \
	PYTHON_SETUP_ARGS="--no-compile --no-build-isolation"
NATIVE_MAKE_INSTALL_FLAGS+=$(NATIVE_MAKE_FLAGS)

define Build/Compile
	$(call Build/Compile/Default,pywrap)
endef

define Build/Install
	$(call Build/Install/Default,install-pywrap)
endef

$(eval $(call Py3Package,python3-selinux))
$(eval $(call BuildPackage,python3-selinux))
