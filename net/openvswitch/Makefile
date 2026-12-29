#
# Copyright (C) 2013 Julius Schulz-Zander <julius@net.t-labs.tu-berlin.de>
# Copyright (C) 2014-2017 OpenWrt.org
# Copyright (C) 2018-2020 Yousong Zhou <yszhou4tech@gmail.com>
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#
include $(TOPDIR)/rules.mk
include ./openvswitch.mk

# Checklist on version bump
#
#  - Update net/ovn to a release whose ovs submodule matches this version
#  - Check and update kmod dependencies when necessary (runtime module load check in the least)
#
PKG_NAME:=openvswitch
PKG_VERSION:=$(ovs_version)
PKG_RELEASE:=1
PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://www.openvswitch.org/releases/
PKG_HASH:=b8936c2e95a024d37123536ca843648bc2f1d2520921f991dd3d06248859b70f

PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=LICENSE
PKG_CPE_ID:=cpe:/a:openvswitch:openvswitch

PKG_BUILD_FLAGS:=no-mips16 lto
PKG_BUILD_PARALLEL:=1
PKG_FIXUP:=autoreconf
PKG_INSTALL:=1
PYTHON3_PKG_BUILD:=0

PKG_MAINTAINER:=Yousong Zhou <yszhou4tech@gmail.com>

NATIVE_TOOL_DEPENDS += python3

NATIVE_DEV_DEPENDS:=libopenssl-dev libunwind-dev OPENVSWITCH_WITH_LIBUNBOUND:libunbound-dev

ifeq ($(NATIVE_USERSPACE_BUILD),1)
  PKG_BUILD_DIR:=$(BUILD_DIR)/$(PKG_NAME)-$(PKG_VERSION)
endif
include $(INCLUDE_DIR)/kernel.mk
include $(INCLUDE_DIR)/package.mk
include ../../lang/python/python3-package.mk

define Package/openvswitch/config
source "$(SOURCE)/Config.in"
endef

ovs_kmod_packages:=
ovs_kmod_upstream_dir:=$(LINUX_DIR)/net/openvswitch
ovs_kmod_package_name=$(if $(filter openvswitch,$(1)),openvswitch,$(1))
define OvsKmodPackageTemplate
  define KernelPackage/$(call ovs_kmod_package_name,$(1))
     SECTION:=kernel
     CATEGORY:=Kernel modules
     SUBMENU:=Network Support
     TITLE:=$(ovs_kmod_$(1)_title)
     DEPENDS:=$(ovs_kmod_$(1)_depends)
     KCONFIG:=$(ovs_kmod_$(1)_kconfig)
     FILES:=$(ovs_kmod_$(1)_files)
     AUTOLOAD:=$(call AutoProbe,$(foreach m,$(ovs_kmod_$(1)_files),$(notdir $(patsubst %.ko,%,$(basename $(m))))))
  endef

  ovs_kmod_packages+=$(call ovs_kmod_package_name,$(1))
endef

# NOTE depends
#
#  - kmod-ipt-conntrack-extra: required for nf_conncount.ko
#
ovs_kmod_openvswitch_title:=Open vSwitch kernel datapath (upstream)
ovs_kmod_openvswitch_kconfig:=CONFIG_OPENVSWITCH
ovs_kmod_openvswitch_depends:=\
	  +kmod-mpls \
	  +kmod-nf-nat \
	  +IPV6:kmod-nf-nat6 \
	  +kmod-nf-conntrack \
	  +kmod-nsh \
	  +kmod-ipt-conntrack-extra \
	  +kmod-sched-act-sample \

ovs_kmod_openvswitch_files:=$(ovs_kmod_upstream_dir)/openvswitch.ko
$(eval $(call OvsKmodPackageTemplate,openvswitch))

ovs_kmod_openvswitch-gre_title:=Open vSwitch GRE tunneling support (upstream)
ovs_kmod_openvswitch-gre_kconfig:= CONFIG_OPENVSWITCH_GRE
ovs_kmod_openvswitch-gre_depends:= +kmod-openvswitch +kmod-gre
ovs_kmod_openvswitch-gre_files:= $(ovs_kmod_upstream_dir)/vport-gre.ko
$(eval $(call OvsKmodPackageTemplate,openvswitch-gre))

ovs_kmod_openvswitch-vxlan_title:=Open vSwitch VXLAN tunneling support (upstream)
ovs_kmod_openvswitch-vxlan_kconfig:= CONFIG_OPENVSWITCH_VXLAN
ovs_kmod_openvswitch-vxlan_depends:= +kmod-openvswitch +kmod-vxlan
ovs_kmod_openvswitch-vxlan_files:= $(ovs_kmod_upstream_dir)/vport-vxlan.ko
$(eval $(call OvsKmodPackageTemplate,openvswitch-vxlan))

ovs_kmod_openvswitch-geneve_title:=Open vSwitch Geneve tunneling support (upstream)
ovs_kmod_openvswitch-geneve_kconfig:= CONFIG_OPENVSWITCH_GENEVE
ovs_kmod_openvswitch-geneve_depends:= +kmod-openvswitch +kmod-geneve
ovs_kmod_openvswitch-geneve_files:= $(ovs_kmod_upstream_dir)/vport-geneve.ko
$(eval $(call OvsKmodPackageTemplate,openvswitch-geneve))

# Dependency review
#
#	for f in sbin/*;   do echo $f; readelf -d $f | grep -i shared; done
#	for f in bin/*;    do echo $f; readelf -d $f | grep -i shared; done
#	for f in lib/*.so; do echo $f; readelf -d $f | grep -i shared; done
#
ovs_libopenvswitch_title:=Open vSwitch (libopenvswitch.so)
ovs_libopenvswitch_hidden:=1
ovs_libopenvswitch_depends:= \
	+libatomic +libopenssl +OPENVSWITCH_WITH_LIBUNBOUND:libunbound \
	+!(arc||arceb):libunwind
ovs_libopenvswitch_files:=usr/lib/libopenvswitch*.so.*
$(eval $(call OvsPackageTemplate,libopenvswitch))

ovs_libofproto_title:=Open vSwitch (libofproto.so libsflow.so)
ovs_libofproto_hidden:=1
ovs_libofproto_depends:= +libatomic +openvswitch-libopenvswitch
ovs_libofproto_files:=usr/lib/libofproto*.so.* usr/lib/libsflow*.so.*
$(eval $(call OvsPackageTemplate,libofproto))

ovs_libovsdb_title:=Open vSwitch (libovsdb.so)
ovs_libovsdb_hidden:=1
ovs_libovsdb_depends:= +libatomic +openvswitch-libopenvswitch
ovs_libovsdb_files:=usr/lib/libovsdb*.so.*
$(eval $(call OvsPackageTemplate,libovsdb))

ovs_vswitchd_title:=Open vSwitch (ovs-vswitchd)
ovs_vswitchd_hidden:=1
ovs_vswitchd_depends:= \
	+libatomic +openvswitch-libofproto +openvswitch-libopenvswitch
ovs_vswitchd_files:=usr/sbin/ovs-vswitchd
$(eval $(call OvsPackageTemplate,vswitchd))

ovs_ovsdb_title:=Open vSwitch (ovsdb-server)
ovs_ovsdb_hidden:=1
ovs_ovsdb_depends:= \
	+libatomic +openvswitch-libopenvswitch +openvswitch-libovsdb
ovs_ovsdb_files:=usr/sbin/ovsdb-server
$(eval $(call OvsPackageTemplate,ovsdb))

ovs_common_title:=Open vSwitch (common files)
ovs_common_hidden:=1
ovs_common_depends:= \
	+libatomic +openvswitch-libofproto +openvswitch-libopenvswitch \
	+openvswitch-libovsdb
ovs_common_files:= \
	usr/share/openvswitch/scripts/ovs-lib \
	usr/share/openvswitch/scripts/ovs-ctl \
	usr/share/openvswitch/scripts/ovs-kmod-ctl \
	usr/share/openvswitch/scripts/ovs-save \
	$(foreach b,ovs-appctl ovs-dpctl ovs-ofctl ovs-vsctl ovsdb-client ovsdb-tool,usr/bin/$(b))
define ovs_common_install
	$$(INSTALL_DIR) $$(1)/etc/openvswitch
	$$(INSTALL_DIR) $$(1)/etc/init.d
	$$(INSTALL_BIN) ./files/openvswitch.init $$(1)/etc/init.d/openvswitch
	$$(INSTALL_DIR) $$(1)/etc/config
	$$(INSTALL_DATA) ./files/openvswitch.config $$(1)/etc/config/openvswitch
	$$(INSTALL_DIR) $$(1)/usr/share/openvswitch/scripts
	$$(INSTALL_BIN) ./files/ovs-ctl-wrapper $$(1)/usr/share/openvswitch/scripts/
	$$(LN) /usr/share/openvswitch/scripts/ovs-ctl-wrapper $$(1)/usr/bin/ovs-ctl
	$$(LN) /usr/share/openvswitch/scripts/ovs-ctl-wrapper $$(1)/usr/bin/ovs-kmod-ctl
endef
define Package/openvswitch-common/conffiles
/etc/config/openvswitch
/etc/openvswitch
endef
$(eval $(call OvsPackageTemplate,common))

# ovs-lib uses GNU sleep for subsecond delays.
#
# uuidgen is required for generating system-id
ovs_openvswitch_title:=Open vSwitch
ovs_openvswitch_hidden:=
ovs_openvswitch_depends:= \
	+coreutils +kmod-openvswitch +libatomic +openvswitch-common \
	+openvswitch-ovsdb +openvswitch-vswitchd +uuidgen
ovs_openvswitch_files:= usr/share/openvswitch/vswitch.ovsschema
$(eval $(call OvsPackageTemplate,openvswitch))

ovs_python3_title:=Open vSwitch (Python3 library)
ovs_python3_hidden:=
ovs_python3_depends:=+PACKAGE_openvswitch-python3:python3
define ovs_python3_install
	$$(INSTALL_DIR) $$(1)$$(PYTHON3_PKG_DIR)
	$$(CP) $$(PKG_INSTALL_DIR)/usr/share/openvswitch/python/ovs $$(1)$$(PYTHON3_PKG_DIR)
endef
$(eval $(call OvsPackageTemplate,python3))

NATIVE_CONFIGURE_ARGS+= \
	--enable-ndebug \
	--enable-shared \
	--disable-libcapng \
	--disable-silent-rules

NATIVE_EXTRA_ENV += PYTHON3=/usr/bin/python3
NATIVE_EXTRA_CFLAGS += -std=gnu99

# OVN uses the matching private headers, IDL compiler and libtool metadata.
# Package the installed .la files so their libdir refers to /usr/lib.
define Package/openvswitch-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Open vSwitch headers and OVN build tools
  DEPENDS:=+openvswitch-libopenvswitch +openvswitch-libovsdb +openvswitch-libofproto \
	+libopenssl-dev +libunwind-dev +OPENVSWITCH_WITH_LIBUNBOUND:libunbound-dev +python3
endef

define Package/openvswitch-dev/install
	$(INSTALL_DIR) $(1)/usr/lib $(1)$(ovs_devdir)
	$(CP) $(PKG_INSTALL_DIR)/usr/include $(1)/usr/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/*.so $(PKG_INSTALL_DIR)/usr/lib/pkgconfig $(1)/usr/lib/
	(cd $(PKG_BUILD_DIR) && \
		find include lib ofproto ovsdb python build-aux vswitchd -type f \
			\( -name '*.h' -o -name '*.def' -o -name '*.inc' -o -name '*.py' \
			-o -name '*.ovsschema' -o -name '*.ovsidl' -o -name 'ovsdb-idlc' \) \
			-exec cp --parents -p -t $(1)$(ovs_devdir) {} +)
	$(CP) $(PKG_BUILD_DIR)/{config.h,configure.ac} $(1)$(ovs_devdir)/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libopenvswitch.la $(1)$(ovs_devdir)/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libovsdb.la $(1)$(ovs_devdir)/ovsdb/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libofproto.la $(1)$(ovs_devdir)/ofproto/
endef

$(foreach p,$(ovs_kmod_packages),\
  $(eval $(call KernelPackage,$(p)))\
)
$(foreach p,$(ovs_packages),\
  $(eval $(call BuildPackage,$(p)))\
)
$(eval $(call BuildPackage,openvswitch-dev))
