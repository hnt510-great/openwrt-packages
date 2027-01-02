include $(TOPDIR)/rules.mk

PKG_NAME:=tvheadend
PKG_RELEASE:=2

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://github.com/tvheadend/tvheadend
PKG_MIRROR_HASH:=1c82a8af9966f40bc83cb049b7dee9490fe6c76cf8f5d8ee6c82cc39983acfcf
PKG_SOURCE_VERSION:=cd95a7b44d28ba0dd74b37a233ff778e71a0ee58
PKG_SOURCE_DATE:=2026-12-21

PKG_LICENSE:=GPL-3.0-only
PKG_LICENSE_FILES:=LICENSE.md

PKG_BUILD_PARALLEL:=1
PKG_BUILD_FLAGS:=no-mips16

NATIVE_DEV_DEPENDS:=libffi-dev libopenssl-dev zlib-dev TVHEADEND_AVAHI_SUPPORT:avahi-dev \
	TVHEADEND_REGEX_PCRE2:libpcre2-dev TVHEADEND_CSA:libdvbcsa-dev \
	TVHEADEND_HDHOMERUN_CLIENT:libhdhomerun-dev
NATIVE_TOOL_DEPENDS:=gettext-tools python3

include $(INCLUDE_DIR)/package.mk
NPM_LOCK_SOURCE:=$(DL_DIR)/$(PKG_SOURCE)
NPM_ARCHIVE_HASH:=$(PKG_MIRROR_HASH)
NPM_LOCK_MEMBER:=src/webui/static-vue/package-lock.json
include ../../lang/node/npm-lock.mk

ifneq ($(CONFIG_TVHEADEND_DVBSCAN_SUPPORT),)
  DVB_SCAN_REV:=fdaa8671d55231a7b960a4c0432f1680860e9cd1
  DVB_SCAN_FILE:=dtv-scan-tables-$(DVB_SCAN_REV).tar.gz
  define Download/tvheadend-dvb-scan
    FILE:=$(DVB_SCAN_FILE)
    URL:=https://codeload.github.com/tvheadend/dtv-scan-tables/tar.gz/$(DVB_SCAN_REV)?
    HASH:=a8a5a6f6b63dad27cbcdb2c1dd8f05b52513f0f1cd9395ecbf5d6d40e40482d3
  endef
  $(eval $(call Download,tvheadend-dvb-scan))
  $(STAMP_PREPARED): $(DL_DIR)/$(DVB_SCAN_FILE)
  NATIVE_EXTRA_RO_BINDS += $(DL_DIR)/$(DVB_SCAN_FILE):/work/dvb-scan.tar.gz
endif

define Build/Prepare
	$(call Build/Prepare/Default)
	$(call Npm/Prepare,$(PKG_BUILD_DIR))
endef

# Upstream builds the Vue bundle after its own npm ci step.
NATIVE_EXTRA_ENV += PYTHON=/usr/bin/python3 npm_config_offline=true npm_config_cache=/work/build/npm-cache
NATIVE_CONFIGURE_ARGS := --prefix=/usr --libdir=/usr/lib --disable-hdhomerun_static

define Build/Configure
ifneq ($(CONFIG_TVHEADEND_DVBSCAN_SUPPORT),)
	$(NATIVE_PKG_RUN) --script 'mkdir -p data/dvb-scan; tar -xzf /work/dvb-scan.tar.gz --strip-components=1 -C data/dvb-scan'
endif
	$(call Build/Configure/Default)
endef

define Package/tvheadend
  SECTION:=multimedia
  CATEGORY:=Multimedia
  TITLE:=TV streaming server
  MENU:=1
  USERID:=tvheadend:dvb=49
  URL:=https://tvheadend.org
  MAINTAINER:=Marius Dinu <m95d+git@psihoexpert.ro>
  DEPENDS:= \
	dvb-support \
	+librt \
	+libffi \
	+libopenssl \
	+zlib \
	+TVHEADEND_AVAHI_SUPPORT:libavahi-client \
	+TVHEADEND_REGEX_PCRE2:libpcre2 \
	+TVHEADEND_HDHOMERUN_CLIENT:libhdhomerun \
	+TVHEADEND_CSA:libdvbcsa

## Transcoding | Add these to DEPENDS.
##	+TVHEADEND_LIBFFMPEG:libffmpeg-full \
##	+TVHEADEND_LIBVPX:libvpx \
##	+TVHEADEND_LIBTHEORA:libtheora \
##	+TVHEADEND_LIBVORBIS:libvorbis \
##	+TVHEADEND_LIBOPUS:libopusenc \
##	+TVHEADEND_LIBFDKAAC:fdk-aac \
##	+BUILD_PATENTED&&TVHEADEND_LIBX264:libx264 \

endef

define Package/tvheadend/description
  Tvheadend is a TV streaming server and recorder for Linux, FreeBSD and Android
  supporting DVB-S, DVB-S2, DVB-C, DVB-T, ATSC, IPTV, SAT>IP and HDHomeRun as input sources.
  Tvheadend supports streaming to clients via HTTP (VLC, MPlayer), HTSP (Kodi, Movian), SAT>IP and TVHeadEnd emulation.
endef

define Package/tvheadend/config
  source "$(SOURCE)/Config.in"
endef

## Generic OpenWrt options
ifneq ($(CONFIG_PKG_ASLR_PIE_NONE),)
	NATIVE_CONFIGURE_ARGS += --disable-pie
endif

## Generic tvheadend options
ifneq ($(CONFIG_TVHEADEND_OPTIMIZE_SPEED),)
	NATIVE_EXTRA_CFLAGS += -O3 -flto
	NATIVE_EXTRA_CXXFLAGS += -O3 -flto
	NATIVE_EXTRA_LDFLAGS += -flto
endif

ifeq ($(CONFIG_TVHEADEND_TRACE),)
	NATIVE_CONFIGURE_ARGS += --disable-trace
endif
ifneq ($(CONFIG_TVHEADEND_MEMORYINFO),)
	NATIVE_CONFIGURE_ARGS += --enable-slow_memoryinfo
endif

ifeq ($(CONFIG_TVHEADEND_REGEX_PCRE2),)
	NATIVE_CONFIGURE_ARGS += --disable-pcre2
else
	NATIVE_CONFIGURE_ARGS += --enable-pcre2
endif

ifeq ($(CONFIG_TVHEADEND_TIMESHIFT),)
	NATIVE_CONFIGURE_ARGS += --disable-timeshift
endif

ifeq ($(CONFIG_TVHEADEND_AVAHI_SUPPORT),)
	NATIVE_CONFIGURE_ARGS += --disable-avahi
else
	NATIVE_CONFIGURE_ARGS += --enable-avahi
endif

## TV sources

# Bug in tvheadend. Can't be disabled.
#ifeq ($(CONFIG_TVHEADEND_TSFILE),)
#	CONFIGURE_ARGS += --disable-tsfile
#endif

ifeq ($(CONFIG_TVHEADEND_LINUXDVB_SUPPORT),)
	NATIVE_CONFIGURE_ARGS += --disable-linuxdvb
endif

ifeq ($(CONFIG_TVHEADEND_DVBSCAN_SUPPORT),)
	NATIVE_CONFIGURE_ARGS += --disable-dvbscan
endif

ifeq ($(CONFIG_TVHEADEND_IPTV),)
	NATIVE_CONFIGURE_ARGS += --disable-iptv
endif

ifeq ($(CONFIG_TVHEADEND_SATIP_SERVER),)
	NATIVE_CONFIGURE_ARGS += --disable-satip_server
endif

ifeq ($(CONFIG_TVHEADEND_SATIP_CLIENT),)
	NATIVE_CONFIGURE_ARGS += --disable-satip_client
endif

NATIVE_CONFIGURE_ARGS += \
	--$(if $(CONFIG_TVHEADEND_HDHOMERUN_CLIENT),enable,disable)-hdhomerun_client \
	--$(if $(CONFIG_TVHEADEND_HDHOMERUN_SERVER),enable,disable)-hdhomerun_server

## Descrambling
ifeq ($(CONFIG_TVHEADEND_LINUXDVB_SUPPORT),)
	NATIVE_CONFIGURE_ARGS += --disable-ddci
else
ifeq ($(CONFIG_TVHEADEND_DVB_DDCI),)
	NATIVE_CONFIGURE_ARGS += --disable-ddci
endif
endif

ifeq ($(CONFIG_TVHEADEND_CSA),)
	NATIVE_CONFIGURE_ARGS += --disable-tvhcsa --disable-dvbcsa --disable-constcw --disable-cwc --disable-capmt --disable-cccam
else
	NATIVE_CONFIGURE_ARGS += --enable-tvhcsa --enable-dvbcsa
ifeq ($(CONFIG_TVHEADEND_CONSTCW),)
	NATIVE_CONFIGURE_ARGS += --disable-constcw
endif
ifeq ($(CONFIG_TVHEADEND_NEWCAMD),)
	NATIVE_CONFIGURE_ARGS += --disable-cwc
endif
ifeq ($(CONFIG_TVHEADEND_CAPMT),)
	NATIVE_CONFIGURE_ARGS += --disable-capmt
endif
ifeq ($(CONFIG_TVHEADEND_CCCAM),)
	NATIVE_CONFIGURE_ARGS += --disable-cccam
endif
endif

## Transcoding | Uncomment these.
##ifeq ($(CONFIG_BUILD_PATENTED),)
##	CONFIGURE_ARGS += --disable-libav --disable-libx264 --disable-libx265 --disable-libx265_static
##else
##ifeq ($(CONFIG_TVHEADEND_LIBFFMPEG),)
##	CONFIGURE_ARGS += --disable-libav
##else
##	CONFIGURE_ARGS += --enable-libav
##endif
##ifeq ($(CONFIG_TVHEADEND_LIBX264),)
##	CONFIGURE_ARGS += --disable-libx264
##endif
##ifeq ($(CONFIG_TVHEADEND_LIBX265),)
##	CONFIGURE_ARGS += --disable-libx265 --disable-libx265_static
##endif
##ifneq ($(CONFIG_TVHEADEND_LIBFDKAAC),)
##	CONFIGURE_ARGS += --enable-libfdkaac
##endif
##endif
##
##ifeq ($(CONFIG_TVHEADEND_LIBVPX),)
##	CONFIGURE_ARGS += --disable-libvpx
##endif
##
##ifeq ($(CONFIG_TVHEADEND_LIBlibtheora),)
##	CONFIGURE_ARGS += --disable-libtheora
##endif
##
##ifeq ($(CONFIG_TVHEADEND_LIBVORBIS),)
##	CONFIGURE_ARGS += --disable-libvorbis
##endif
##
##ifeq ($(CONFIG_TVHEADEND_LIBOPUS),)
##	CONFIGURE_ARGS += --disable-libopus
##endif

NATIVE_CONFIGURE_ARGS += \
	--disable-libsystemd_daemon \
	--disable-dbus_1 \
	--disable-pcre \
	--disable-libav \
	--disable-ffmpeg_static \
	--disable-libx264 \
	--disable-libx264_static \
	--disable-libx265 \
	--disable-libx265_static \
	--disable-libvpx \
	--disable-libvpx_static \
	--disable-libtheora \
	--disable-libtheora_static \
	--disable-libvorbis \
	--disable-libvorbis_static \
	--disable-libopus \
	--disable-libopus_static \
	--disable-libfdkaac \
	--disable-libfdkaac_static \
	--disable-pcloud_cache \
	--enable-vue_build \
	--enable-bundle \
	--disable-uriparser \
	--disable-execinfo \
	--nowerror=unused-variable

## Transcoding | Remove these from CONFIGURE_ARGS.
##	--disable-libav \
##	--disable-libx265 \
##	--disable-libx265_static \
##	--disable-libx264_static \
##	--disable-libvpx_static \
##	--disable-libtheora_static \
##	--disable-libvorbis_static \
##	--disable-libopus_static \
##	--disable-libfdkaac_static \
##	--disable-pcloud_cache \

define Package/tvheadend/conffiles
/etc/config/tvheadend
/etc/tvheadend
endef

define Package/tvheadend/install
	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./files/tvheadend.init $(1)/etc/init.d/tvheadend
	$(INSTALL_DIR) $(1)/etc/config
	$(INSTALL_CONF) ./files/tvheadend.config $(1)/etc/config/tvheadend
	$(INSTALL_DIR) $(1)/etc/hotplug.d/dvb
	$(INSTALL_BIN) ./files/dvb.hotplug $(1)/etc/hotplug.d/dvb/50-dvb
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/build.linux/tvheadend $(1)/usr/bin/
endef

$(eval $(call BuildPackage,tvheadend))
