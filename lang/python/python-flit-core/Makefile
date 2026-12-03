#
# Copyright (C) 2023 Jeffery To
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=python-flit-core
PKG_VERSION:=3.12.0
PKG_RELEASE:=2
PKG_BUILD_DEPENDS:=python3

PYPI_NAME:=flit-core
PYPI_SOURCE_NAME:=flit_core
PKG_HASH:=18f63100d6f94385c6ed57a72073443e1a71a4acb4339491615d0f16d6ff01b2

PKG_LICENSE:=BSD-3-Clause
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-flit-core
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Distribution-building parts of Flit
  URL:=https://github.com/pypa/flit
DEPENDS:=+python3
  BUILDONLY:=1
endef

NATIVE_TOOL_DEPENDS:=python3

define Build/Compile
	$(NATIVE_PKG_RUN) -- /usr/bin/python3 -m flit_core.wheel \
		--outdir /work/src/openwrt-build \
		/work/src
endef

define Build/Install
	$(NATIVE_PKG_RUN) --script ' \
		/usr/bin/python3 bootstrap_install.py \
			--installdir /work/destdir/usr/lib/python$(PYTHON3_VERSION)/site-packages \
			/work/src/openwrt-build/$(PYPI_SOURCE_NAME)-$(PKG_VERSION)-*.whl && \
		/usr/bin/python3 -m compileall -q -d /usr/lib/python$(PYTHON3_VERSION)/site-packages \
			/work/destdir/usr/lib/python$(PYTHON3_VERSION)/site-packages \
	'
endef

define Package/python3-flit-core/description
This provides a PEP 517 build backend for packages using Flit. The only
public interface is the API specified by PEP 517, at flit_core.buildapi.
endef

define Py3Host/Install/Installer
	$(call HostPython3/Run, \
		$(HOST_BUILD_DIR), \
		bootstrap_install.py \
			--installdir "$(1)/lib/python$(PYTHON3_VERSION)/site-packages" \
			"$(PYTHON3_HOST_BUILD_DIR)"/openwrt-build/$(PYPI_SOURCE_NAME)-$(PKG_VERSION)-*.whl \
	)
endef

$(eval $(call Py3Package,python3-flit-core))
$(eval $(call BuildPackage,python3-flit-core))
