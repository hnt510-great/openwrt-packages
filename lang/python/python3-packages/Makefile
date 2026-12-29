#
# Copyright (C) 2019 Yousong Zhou <yszhou4tech@gmail.com>
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=python3-packages
PKG_VERSION:=1.0
PKG_RELEASE:=2

PKG_MAINTAINER:=Yousong Zhou <yszhou4tech@gmail.com>

PKG_PREPARED_DEPENDS+=CONFIG_PACKAGE_python3-packages-wheels
PKG_CONFIG_DEPENDS:= \
	CONFIG_PACKAGE_python3-packages-list-host \
	CONFIG_PACKAGE_python3-packages-list \
	CONFIG_PACKAGE_python3-packages-list-cleanup \
	CONFIG_PACKAGE_python3-packages-envs \
	CONFIG_PACKAGE_python3-packages-extra-deps \
	CONFIG_PACKAGE_python3-packages-wheels

NATIVE_TOOL_DEPENDS:=python3 python3-pip @PACKAGE_python3-packages-list-host
NATIVE_RUNTIME_DEPENDS_CONFIG:=PACKAGE_python3-packages-extra-deps

include $(INCLUDE_DIR)/package.mk

define Package/python3-packages
  SUBMENU:=Python
  SECTION:=lang
  CATEGORY:=Languages
  TITLE:=Additional Python wheels
  DEPENDS:=@DEVEL +python3
endef

define Package/python3-packages/config
if PACKAGE_python3-packages
config PACKAGE_python3-packages-wheels
	string "Locked wheel sources, as SHA256@https://.../filename.whl"
	help
	  Supply a space-separated list including all transitive dependencies.
	  The download step verifies each archive. pip resolves packages against
	  these wheels only, without access to an index or local user cache.
config PACKAGE_python3-packages-list
	string "Python requirements to install, e.g. example==1.0"
config PACKAGE_python3-packages-list-cleanup
	string "Requirements supplied by other signed runtime packages"
config PACKAGE_python3-packages-extra-deps
	string "Additional APK runtime dependencies (space-separated APK names)"
config PACKAGE_python3-packages-list-host
	string "Additional signed build tool APKs (space-separated names)"
config PACKAGE_python3-packages-envs
	string "Environment variables passed to pip"
endif
endef

WHEELS:=$(call qstrip,$(CONFIG_PACKAGE_python3-packages-wheels))
REQUIREMENTS:=$(call qstrip,$(CONFIG_PACKAGE_python3-packages-list))
CLEANUP_REQUIREMENTS:=$(call qstrip,$(CONFIG_PACKAGE_python3-packages-list-cleanup))
PIP_ENV:=$(call qstrip,$(CONFIG_PACKAGE_python3-packages-envs))
wheel_url=$(word 2,$(subst @,$(space),$(1)))
wheel_hash=$(firstword $(subst @,$(space),$(1)))
wheel_name=$(notdir $(call wheel_url,$(1)))

define WheelDownload
  define Download/$(call wheel_name,$(1))
    FILE:=$(call wheel_name,$(1))
    URL:=$(dir $(call wheel_url,$(1)))
    HASH:=$(call wheel_hash,$(1))
  endef
  $$(eval $$(call Download,$(call wheel_name,$(1))))
endef

ifndef DUMP
  $(foreach item,$(WHEELS),\
    $(if $(and $(filter https://%,$(call wheel_url,$(item))),$(filter %.whl,$(call wheel_name,$(item))),\
      $(shell printf '%s' '$(call wheel_hash,$(item))' | grep -E '^[a-f0-9]{64}$$')),\
      $(eval $(call WheelDownload,$(item))),$(error Invalid locked wheel: $(item))))
endif

define Build/Prepare
	$(INSTALL_DIR) $(PKG_BUILD_DIR)/wheels
	$(foreach item,$(WHEELS),$(CP) "$(DL_DIR)/$(call wheel_name,$(item))" "$(PKG_BUILD_DIR)/wheels/";)
endef

define Pip/Install
	$(NATIVE_PKG_RUN) $(if $(PIP_ENV),--env-list '$(subst ','\'',$(PIP_ENV))') -- \
		/usr/bin/python3 -m pip --isolated install --no-index --no-cache-dir \
		--find-links=/work/src/wheels --only-binary=:all: --ignore-installed \
		--root=/work/destdir/$(1) --prefix=/usr --no-compile \
		$(foreach req,$(2),'$(subst ','\'',$(req))')
endef

define Build/Compile
	$(if $(REQUIREMENTS),$(call Pip/Install,packages,$(REQUIREMENTS)))
	$(if $(CLEANUP_REQUIREMENTS),$(call Pip/Install,cleanup,$(CLEANUP_REQUIREMENTS)))
endef

define Package/python3-packages/install
	$(if $(REQUIREMENTS),$(CP) "$(PKG_INSTALL_DIR)/packages/usr" $(1)/)
	if [ -d "$(PKG_INSTALL_DIR)/cleanup" ]; then \
		cd "$(PKG_INSTALL_DIR)/cleanup" && \
		find . \( -type f -o -type l \) -exec rm -f "$(1)/{}" \; ; \
	fi
endef

$(eval $(call BuildPackage,python3-packages))
