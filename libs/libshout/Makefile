#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=libshout
PKG_VERSION:=2.4.6
PKG_RELEASE:=3

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://downloads.xiph.org/releases/libshout/
PKG_HASH:=39cbd4f0efdfddc9755d88217e47f8f2d7108fa767f9d58a2ba26a16d8f7c910

PKG_MAINTAINER:=Ted Hess <thess@kitschensync.net>
PKG_LICENSE:=LGPL-2.1-or-later
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:libshout:libshout

PKG_FIXUP:=autoreconf
PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1

NATIVE_DEV_DEPENDS += libogg-dev libvorbis-dev
NATIVE_DEV_DEPENDS/notheora += libopenssl-dev
NATIVE_DEV_DEPENDS/full += libopenssl-dev libtheora-dev

include $(INCLUDE_DIR)/package.mk

define Package/libshout/default
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=Shoutcast client library
  URL:=https://www.icecast.org
  DEPENDS:= +libogg +libvorbis +libpthread
endef

define Package/libshout
  $(call Package/libshout/default)
  TITLE+= (no theora)
  DEPENDS+= +libopenssl
  VARIANT:=notheora
  DEFAULT_VARIANT:=1
  CONFLICTS:=libshout-nossl libshout-full
endef

define Package/libshout-nossl
  $(call Package/libshout/default)
  TITLE+= (no ssl/theora)
  VARIANT:=nossl
  PROVIDES:=libshout
endef

define Package/libshout-full
  $(call Package/libshout/default)
  TITLE+=(full)
  DEPENDS+= +libtheora +libopenssl
  VARIANT:=full
  PROVIDES:=libshout
  CONFLICTS:=libshout-nossl
endef

define Package/libshout/description/default
 libshout allows applications to easily communicate and broadcast
 to an Icecast streaming media server. It handles the socket connections,
 metadata communication, and data streaming for the calling application,
 and lets developers focus on feature sets instead of implementation
 details.
endef

define Package/libshout/description
  $(call Package/libshout/description/default)
  .
  This package does not have Theora support.
endef

define Package/libshout-nossl/description
  $(call Package/libshout/description/default)
  .
  This package does not have OpenSSL or Theora support.
endef

Package/libshout-full/description=$(Package/libshout/description/default)

NATIVE_CONFIGURE_ARGS += \
	--enable-shared \
	--enable-static \
	--disable-speex \
	--without-pic

ifeq ($(BUILD_VARIANT),notheora)
  NATIVE_CONFIGURE_ARGS += --disable-theora
endif

ifeq ($(BUILD_VARIANT),nossl)
  NATIVE_CONFIGURE_ARGS += --disable-theora --without-openssl
endif

NATIVE_EXTRA_CFLAGS += $(FPIC)

define Package/libshout/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libshout.so.* $(1)/usr/lib/
endef

Package/libshout-full/install=$(Package/libshout/install)
Package/libshout-nossl/install=$(Package/libshout/install)

$(eval $(call BuildPackage,libshout))
$(eval $(call BuildPackage,libshout-nossl))
$(eval $(call BuildPackage,libshout-full))

define Package/libshout-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Development files for libshout (notheora)
  VARIANT:=notheora
  DEFAULT_VARIANT:=1
  DEPENDS:=+libshout +libogg-dev +libvorbis-dev +libopenssl-dev
  CONFLICTS:=libshout-nossl-dev libshout-full-dev
endef

define Package/libshout-nossl-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Development files for libshout (nossl)
  VARIANT:=nossl
  DEPENDS:=+libshout-nossl +libogg-dev +libvorbis-dev
  CONFLICTS:=libshout-dev libshout-full-dev
endef

define Package/libshout-full-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Development files for libshout (full)
  VARIANT:=full
  DEPENDS:=+libshout-full +libogg-dev +libvorbis-dev +libopenssl-dev +libtheora-dev
  CONFLICTS:=libshout-dev libshout-nossl-dev
endef

define Package/libshout/install-dev
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/shout $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libshout.{a,so} $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/shout.pc $(1)/usr/lib/pkgconfig/
endef

Package/libshout-dev/install = $(Package/libshout/install-dev)
Package/libshout-nossl-dev/install = $(Package/libshout/install-dev)
Package/libshout-full-dev/install = $(Package/libshout/install-dev)

$(eval $(call BuildPackage,libshout-dev))
$(eval $(call BuildPackage,libshout-nossl-dev))
$(eval $(call BuildPackage,libshout-full-dev))
