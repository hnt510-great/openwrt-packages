include $(TOPDIR)/rules.mk

PKG_NAME:=zstd
PKG_VERSION:=1.6.0
ifeq ($(NATIVE_BUILD),1)
ifneq ($(filter m2%,$(NATIVE_STAGE)),)
PKG_RELEASE:=$(or $(NATIVE_PKG_RELEASE),4)
else
PKG_RELEASE:=$(or $(NATIVE_PKG_RELEASE),5)
PKG_BUILD_DEPENDS:=xz liblz4
endif
else
PKG_RELEASE:=3
endif

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://github.com/facebook/zstd/releases/download/v$(PKG_VERSION)
PKG_HASH:=2ba599ae2a257976278e7e71e998433a387bfd18aa7b78678229fd5d84f5e9b8

PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>
PKG_LICENSE:=GPL-2.0-or-later
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:facebook:zstandard

include $(INCLUDE_DIR)/package.mk
ifneq ($(NATIVE_BUILD),1)
include $(INCLUDE_DIR)/meson.mk
endif

MESON_BUILD_DIR:=$(BUILD_DIR)/$(PKG_NAME)-$(PKG_VERSION)/build/meson/openwrt-build

define Package/zstd/Default
  SUBMENU:=Compression
  URL:=https://github.com/facebook/zstd
endef

define Package/libzstd
$(call Package/zstd/Default)
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=zstd library.
  MENU:=1
endef

define Package/libzstd/description
  Zstandard - Fast real-time compression algorithm.
  This package provides libzstd library.
endef

define Package/libzstd/config
	config ZSTD_OPTIMIZE_O3
		bool "Use all optimizations (-O3)"
		depends on PACKAGE_libzstd
		default y
		help
			This enables additional optimizations using the -O3 compilation flag.
endef

define Package/libzstd-dev
$(call Package/zstd/Default)
  SECTION:=devel
  CATEGORY:=Development
  DEPENDS:=+libzstd
  TITLE:=zstd library development files
endef

define Package/libzstd-dev/description
  Zstandard - Fast real-time compression algorithm.
  This package provides headers and pkg-config files for libzstd.
endef

define Package/zstd
$(call Package/zstd/Default)
  SECTION:=utils
  CATEGORY:=Utilities
ifeq ($(NATIVE_BUILD),1)
  DEPENDS:=+libzstd +zlib +liblzma +liblz4
else
  DEPENDS:=+libzstd
endif
  TITLE:=Fast real-time compression algorithm.
endef

define Package/zstd/description
  Zstandard - Fast real-time compression algorithm.
  This package provides the zstd binaries.
endef

ifeq ($(CONFIG_ZSTD_OPTIMIZE_O3),y)
TARGET_CFLAGS:= $(filter-out -O%,$(TARGET_CFLAGS)) -O3
endif

MESON_ARGS += \
	-Dlegacy_level=7 \
	-Ddebug_level=0 \
	-Dzlib=disabled \
	-Dlzma=disabled \
	-Dlz4=disabled \
	-Db_lto=true

ifeq ($(NATIVE_BUILD),1)
NATIVE_FLAGS_PROFILE:=opt-o3
NATIVE_ZSTD_LTO:=$(if $(filter m2-final,$(NATIVE_STAGE)),-flto=auto,)

ifneq ($(filter m2%,$(NATIVE_STAGE)),)
define Build/Configure
	:
endef

define Build/Compile
	$(NATIVE_PKG_RUN) --script 'make -j$(NATIVE_JOBS) -C lib PREFIX=/usr LIBDIR=/usr/lib INCLUDEDIR=/usr/include ZSTD_LEGACY_SUPPORT=7 MOREFLAGS="$$$${CFLAGS} $(NATIVE_ZSTD_LTO) $$$${LDFLAGS}" libzstd-release libzstd.pc'
endef

define Build/Install
	$(NATIVE_PKG_RUN) --script 'make -C lib DESTDIR=/work/destdir PREFIX=/usr LIBDIR=/usr/lib INCLUDEDIR=/usr/include install-shared install-includes install-pc'
endef
else
NATIVE_DEV_DEPENDS:=libzstd-dev zlib-dev liblzma-dev liblz4-dev

define Build/Configure
	:
endef

define Build/Compile
	+$(NATIVE_PKG_RUN) $(if $(MAKE_JOBSERVER),--jobserver-auth="$(MAKE_JOBSERVER)") --script ' \
		/usr/bin/make $(NATIVE_MAKE_JOB_ARG) -C programs \
			PREFIX=/usr \
			ZSTD_LEGACY_SUPPORT=7 \
			HAVE_ZLIB=1 HAVE_LZMA=1 HAVE_LZ4=1 \
			MOREFLAGS="$$$${CFLAGS} $$$${LDFLAGS}" \
			zstd-noxz >/dev/null 2>&1 || true; \
		rm -f programs/zstd; \
		/usr/bin/make $(NATIVE_MAKE_JOB_ARG) -C programs \
			PREFIX=/usr \
			ZSTD_LEGACY_SUPPORT=7 \
			HAVE_ZLIB=1 HAVE_LZMA=1 HAVE_LZ4=1 \
			MOREFLAGS="$$$${CFLAGS} $$$${LDFLAGS}" \
			zstd \
	'
endef

define Build/Install
	$(NATIVE_PKG_RUN) --script '/usr/bin/make -C programs DESTDIR=/work/destdir PREFIX=/usr install'
endef
endif
endif

define Build/InstallDev
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/*.h $(1)/usr/include
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libzstd.so* $(1)/usr/lib
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libzstd.pc $(1)/usr/lib/pkgconfig
endef

define Package/libzstd/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libzstd.so* $(1)/usr/lib
endef

define Package/libzstd-dev/install
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/zstd.h \
		$(PKG_INSTALL_DIR)/usr/include/zdict.h \
		$(PKG_INSTALL_DIR)/usr/include/zstd_errors.h \
		$(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libzstd.pc $(1)/usr/lib/pkgconfig/
endef

define Package/zstd/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(CP) $(PKG_INSTALL_DIR)/usr/bin/{unzstd,zstd,zstdcat,zstdgrep,zstdless,zstdmt} $(1)/usr/bin
endef

ifeq ($(NATIVE_BUILD),1)
ifneq ($(filter m2%,$(NATIVE_STAGE)),)
$(eval $(call BuildPackage,libzstd))
$(eval $(call BuildPackage,libzstd-dev))
else
$(eval $(call BuildPackage,zstd))
endif
else
$(eval $(call BuildPackage,libzstd))
$(eval $(call BuildPackage,libzstd-dev))
$(eval $(call BuildPackage,zstd))
endif
