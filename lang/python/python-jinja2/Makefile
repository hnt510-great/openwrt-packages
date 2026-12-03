# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=python-jinja2
PKG_VERSION:=3.1.6
ifeq ($(NATIVE_BUILD),1)
  PKG_RELEASE:=2
  PKG_BUILD_DEPENDS:=python3 python-build python-installer python-flit-core
else
  PKG_RELEASE:=1
endif

PYPI_NAME:=Jinja2
PYPI_SOURCE_NAME:=jinja2
PKG_HASH:=0137fb05990d35f1275a587e9aee6d56da821fc83491a0fb838183be43f66d6d

PKG_MAINTAINER:=Michal Vasilek <michal.vasilek@nic.cz>
PKG_LICENSE:=BSD-3-Clause
PKG_LICENSE_FILES:=LICENSE.rst
PKG_CPE_ID:=cpe:/a:pocoo:jinja2
HOST_BUILD_DEPENDS:= python-markupsafe/host

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/host-build.mk
include ../python3-package.mk
include ../python3-host-build.mk

define Package/python3-jinja2
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Very fast and expressive template engine
  URL:=https://palletsprojects.com/p/jinja/
ifeq ($(NATIVE_BUILD),1)
  DEPENDS:=+python3 +python3-markupsafe
else
  DEPENDS:= \
      +python3-light \
      +python3-asyncio \
      +python3-logging \
      +python3-urllib \
      +python3-markupsafe
endif
endef

ifeq ($(NATIVE_BUILD),1)
  NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-flit-core
endif

define Package/python3-jinja2/description
Jinja2 is a full featured template engine for Python. It has full
unicode support, an optional integrated sandboxed execution
environment, widely used and BSD licensed.
endef

$(eval $(call Py3Package,python3-jinja2))
$(eval $(call BuildPackage,python3-jinja2))
ifneq ($(NATIVE_BUILD),1)
$(eval $(call BuildPackage,python3-jinja2-src))
endif
$(eval $(call HostBuild))
