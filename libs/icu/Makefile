#
# Copyright (C) 2006-2016 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=icu4c
MAJOR_VERSION:=79
MINOR_VERSION:=1
PKG_VERSION:=$(MAJOR_VERSION).$(MINOR_VERSION)
PKG_RELEASE:=2

PKG_SOURCE:=$(PKG_NAME)-$(MAJOR_VERSION).$(MINOR_VERSION)-sources.tgz
PKG_SOURCE_URL:=https://github.com/unicode-org/icu/releases/download/release-$(MAJOR_VERSION).$(MINOR_VERSION)
PKG_HASH:=06fa63ecb521048f8082f12ad988f6b678d90cbd88aafce24cbc94902b191d99

PKG_LICENSE:=ICU
PKG_LICENSE_FILES:=LICENSE
PKG_CPE_ID:=cpe:/a:icu-project:international_components_for_unicode

PKG_MAINTAINER:=Hirokazu MORIKAWA <morikw2@gmail.com>

PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1


include $(INCLUDE_DIR)/package.mk

TAR_OPTIONS+= icu/source --strip-components 2
TAR_CMD=$(HOST_TAR) -C $(1) $(TAR_OPTIONS)

define Package/icu
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=International Components for Unicode
  URL:=https://icu.unicode.org/
  DEPENDS:=+libstdcpp +libpthread
  ABI_VERSION:=$(MAJOR_VERSION)
endef

define Package/icu/description
  ICU is a mature, widely used set of C/C++ and Java libraries providing Unicode and Globalization support for software applications. ICU is widely portable and gives applications the same results on all platforms and between C/C++ and Java software.
  This package supports C/C++.
endef

define Package/icu-full-data
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=Full ICU Data
  URL:=https://icu.unicode.org/
  DEPENDS:=+icu
  ABI_VERSION:=$(MAJOR_VERSION)
endef

define Package/icu-full-data/description
  ICU makes use of a wide variety of data tables to provide many of its services. Examples include converter mapping tables, collation rules, transliteration rules, break iterator rules and dictionaries, and other locale data.
  This package contains the complete data library provided by ICU.
A custom data library can be generated at https://unicode-org.github.io/icu/userguide/icu_data/
endef

define Package/icu-data-tools
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=ICU Data manipulation tools
  URL:=https://icu.unicode.org/
  DEPENDS:=+icu
endef

define Package/icu-data-tools/description
 This package provides tools for manipulating ICU data.
endef

CONFIGURE_CMD:= ./runConfigureICU
NATIVE_TOOL_DEPENDS:=python3
NATIVE_CONFIGURE_ARGS += \
	--disable-debug --enable-release --enable-shared --disable-static \
	--enable-draft --enable-renaming --disable-tracing --disable-extras \
	--enable-dyload --with-data-packaging=archive --disable-tests --disable-samples

define Build/Prepare
	$(call Build/Prepare/Default)
	mkdir -p $(PKG_BUILD_DIR)/data/out
endef

define Build/Compile
	mkdir -p $(PKG_BUILD_DIR)/data/out/tmp
	$(call Build/Compile/Default)
endef

define Package/icu-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for icu
  DEPENDS:=+icu +icu-full-data
endef

define Package/icu-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/include/,unicode) $(1)/usr/include/
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/,libicu*.so) $(1)/usr/lib/
	$(INSTALL_DATA) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/,icu-*.pc) $(1)/usr/lib/pkgconfig/
endef

define Package/icu/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/*.so.* $(1)/usr/lib/
endef

define Package/icu-full-data/install
	$(INSTALL_DIR)  $(1)/usr/share/icu/$(PKG_VERSION)
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/share/icu/$(PKG_VERSION)/icudt*.dat \
		$(1)/usr/share/icu/$(PKG_VERSION)/
endef

define Package/icu-data-tools/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_DIR) $(1)/usr/sbin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/* $(1)/usr/bin/
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/sbin/* $(1)/usr/sbin/
endef

$(eval $(call BuildPackage,icu))
$(eval $(call BuildPackage,icu-dev))
$(eval $(call BuildPackage,icu-full-data))
$(eval $(call BuildPackage,icu-data-tools))
