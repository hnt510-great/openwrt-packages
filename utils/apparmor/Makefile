# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=apparmor
PKG_VERSION:=3.0.13
PKG_RELEASE:=3

PKG_SOURCE_PROTO:=git
PKG_SOURCE_VERSION:=v$(PKG_VERSION)
PKG_SOURCE_URL:=https://gitlab.com/apparmor/apparmor
PKG_MIRROR_HASH:=0f47852e1559607c2e62919a781d2f8226acbdb0df00b025be7ebc79e5c9bc8b

PKG_MAINTAINER:=Oskari Rauta <oskari.rauta@gmail.com>
PKG_LICENSE:=GPL-2.0-only
PKG_LICENSE_FILES:=LICENSE
PKG_CPE_ID:=cpe:/a:apparmor:apparmor

NATIVE_DEV_DEPENDS:=flex-dev python3-dev
NATIVE_TOOL_DEPENDS:=autoconf automake libtool bison flex gettext-tools perl \
	swig python3-setuptools-scm python3 python3-pip python3-setuptools python3-wheel

include $(INCLUDE_DIR)/package.mk
include ../../lang/python/python3-version.mk

define Package/apparmor/Default
  SECTION:=utils
  CATEGORY:=Utilities
  SUBMENU:=AppArmor
  URL:=https://apparmor.net
endef

define Package/libapparmor
  TITLE:=AppArmor library
  SECTION:=libs
  CATEGORY:=Libraries
  URL:=https://apparmor.net
endef

define Package/python3-apparmor
  TITLE:=AppArmor Python bindings
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  URL:=https://apparmor.net
  DEPENDS:=+libapparmor +python3
endef

define Package/apparmor-utils
  $(call Package/apparmor/Default)
  TITLE:=AppArmor utils
  DEPENDS:=+libstdcpp +libapparmor +python3-apparmor +python3 +python3-psutil +ss +findutils-xargs
endef

define Package/apparmor-profiles
  $(call Package/apparmor/Default)
  TITLE:=AppArmor default profiles
endef

define Package/libapparmor/description
  Library to support AppArmor userspace utilities
endef

define Package/apparmor-utils/description
  AppArmor application security system init script and
  userspace utils to assist with AppArmor profile management
endef

define Package/apparmor-profiles/description
  A collection of profiles for the AppArmor application security system
endef

NATIVE_EXTRA_ENV += \
	PYTHON=/usr/bin/python3 PYTHON_CONFIG=/usr/bin/python3-config \
	PYTHON_VERSION=$(PYTHON3_VERSION) PIP_NO_INDEX=1
NATIVE_CONFIGURE_ARGS += \
	--with-python \
	--without-perl \
	--without-ruby \
	--disable-man-pages \
	--enable-static

# Parser and binutils use their in-tree headers and library when USE_SYSTEM
# is unset. Link to the signed C++ runtime and the libapparmor built here.
APPARMOR_PARSER_FLAGS := AARE_LDFLAGS="-L. -L../libraries/libapparmor/src/.libs"
APPARMOR_LIBS := AALIB="-lapparmor -lpthread"

define Build/Configure
	$(NATIVE_PKG_RUN) --script 'cd libraries/libapparmor; autoreconf -fi; ./configure $(NATIVE_CONFIGURE_ARGS)'
endef

define Build/Compile
	$(call Build/Compile/Default,-C libraries/libapparmor)
	$(call Build/Compile/Default,-C parser $(APPARMOR_PARSER_FLAGS) $(APPARMOR_LIBS) apparmor_parser)
	$(call Build/Compile/Default,-C binutils $(APPARMOR_LIBS))
	$(call Build/Compile/Default,-C profiles local)
endef

define Build/Install
	$(NATIVE_PKG_RUN) -- make -C libraries/libapparmor DESTDIR=/work/destdir/libapparmor install
	$(NATIVE_PKG_RUN) -- make -C parser $(APPARMOR_PARSER_FLAGS) $(APPARMOR_LIBS) DESTDIR=/work/destdir/utils install
	$(NATIVE_PKG_RUN) -- make -C binutils $(APPARMOR_LIBS) DESTDIR=/work/destdir/utils install
	$(NATIVE_PKG_RUN) -- make -C utils DESTDIR=/work/destdir/utils install
	$(NATIVE_PKG_RUN) -- make -C profiles DESTDIR=/work/destdir/profiles install
endef

define Package/libapparmor-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=libapparmor development files
  DEPENDS:=+libapparmor
endef

define Package/libapparmor-dev/install
	$(INSTALL_DIR) $(1)/usr/include/sys $(1)/usr/lib $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/libapparmor/usr/include/sys/*.h $(1)/usr/include/sys/
	$(CP) $(PKG_INSTALL_DIR)/libapparmor/usr/lib/libapparmor.so $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/libapparmor/usr/lib/pkgconfig/libapparmor.pc $(1)/usr/lib/pkgconfig/
endef

define Package/libapparmor/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/libapparmor/usr/lib/libapparmor.so.* $(1)/usr/lib/
endef

define Package/python3-apparmor/install
	$(INSTALL_DIR) $(1)/usr/lib/python$(PYTHON3_VERSION)/site-packages
	$(CP) $(PKG_INSTALL_DIR)/libapparmor/usr/lib/python$(PYTHON3_VERSION)/site-packages/* $(1)/usr/lib/python$(PYTHON3_VERSION)/site-packages/
endef

define Package/apparmor-utils/install
	$(INSTALL_DIR) $(1)/etc/apparmor $(1)/usr/sbin $(1)/sbin
	$(INSTALL_CONF) $(PKG_INSTALL_DIR)/utils/etc/apparmor/*.conf $(1)/etc/apparmor/
	$(INSTALL_CONF) $(PKG_BUILD_DIR)/parser/parser.conf $(1)/etc/apparmor/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/utils/etc/apparmor/severity.db $(1)/etc/apparmor/
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/utils/sbin/apparmor_parser $(1)/sbin/
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/utils/usr/bin/{aa-exec,aa-easyprof,aa-enabled,aa-features-abi} $(1)/usr/sbin/
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/utils/usr/sbin/{aa-audit,aa-autodep,aa-cleanprof,aa-complain,aa-decode,aa-disable,aa-enforce,aa-genprof,aa-logprof,aa-mergeprof,aa-remove-unknown,aa-status,aa-unconfined} $(1)/usr/sbin/
	$(LN) aa-status $(1)/usr/sbin/apparmor_status
	$(INSTALL_DIR) $(1)/usr/share/apparmor/easyprof/templates $(1)/usr/share/apparmor/easyprof/policygroups
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/utils/usr/share/apparmor/easyprof/templates/* $(1)/usr/share/apparmor/easyprof/templates/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/utils/usr/share/apparmor/easyprof/policygroups/* $(1)/usr/share/apparmor/easyprof/policygroups/
	$(INSTALL_DIR) $(1)/usr/lib/python$(PYTHON3_VERSION)/site-packages
	$(CP) $(PKG_INSTALL_DIR)/utils/usr/lib/python$(PYTHON3_VERSION)/site-packages/* $(1)/usr/lib/python$(PYTHON3_VERSION)/site-packages/
	$(INSTALL_DIR) $(1)/etc/init.d $(1)/lib/functions
	$(INSTALL_BIN) ./files/apparmor.sh $(1)/lib/functions/
	$(INSTALL_BIN) ./files/apparmor.init $(1)/etc/init.d/apparmor
endef

define Package/apparmor-profiles/install
	$(INSTALL_DIR) $(1)/etc/apparmor.d $(1)/usr/share/apparmor/extra-profiles
	$(CP) -aR $(PKG_INSTALL_DIR)/profiles/etc/apparmor.d/** $(1)/etc/apparmor.d/
	$(INSTALL_CONF) $(PKG_INSTALL_DIR)/profiles/usr/share/apparmor/extra-profiles/** $(1)/usr/share/apparmor/extra-profiles/
endef

$(eval $(call BuildPackage,libapparmor))
$(eval $(call BuildPackage,libapparmor-dev))
$(eval $(call BuildPackage,python3-apparmor))
$(eval $(call BuildPackage,apparmor-utils))
$(eval $(call BuildPackage,apparmor-profiles))
