#
# Copyright (C) 2023 Jeffery To
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=mpremote
PKG_VERSION:=1.29.0
PKG_RELEASE:=1

PYPI_NAME:=mpremote
PKG_HASH:=ab0b6f21059698e573ca076fe9a0299e5fe7bbc3ca3f5b2f00007e22e51c7b80

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>

include ../../lang/python/pypi.mk
NATIVE_TOOL_DEPENDS += python3-hatchling python3-hatch-requirements-txt python3-hatch-vcs python3 python3-build python3-installer

include $(INCLUDE_DIR)/package.mk
include ../../lang/python/python3-package.mk

define Package/mpremote
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=Interacting remotely with MicroPython devices
  URL:=https://github.com/micropython/micropython
  DEPENDS:=+python3 +python3-pyserial +python3-platformdirs
endef

define Package/mpremote/description
This CLI tool provides an integrated set of utilities to remotely
interact with and automate a MicroPython device over a serial
connection.
endef

$(eval $(call Py3Package,mpremote))
$(eval $(call BuildPackage,mpremote))
