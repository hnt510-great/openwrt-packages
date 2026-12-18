# Copyright (C) 2007-2026 OpenWrt.org
#
# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=protobuf
PKG_VERSION:=29.5
PKG_RELEASE:=2

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://github.com/google/protobuf/releases/download/v$(PKG_VERSION)
PKG_HASH:=a191d2afdd75997ba59f62019425016703daed356a9d92f7425f4741439ae544

PKG_MAINTAINER:=Alexandru Ardelean <ardeleanalex@gmail.com>
PKG_LICENSE:=BSD-3-Clause
PKG_LICENSE_FILES:=LICENSE
PKG_CPE_ID:=cpe:/a:google:protobuf

NATIVE_DEV_DEPENDS:=abseil-cpp-dev zlib-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

define Package/protobuf/Default
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=A structured data encoding library
  URL:=https://github.com/google/protobuf
  DEPENDS:=+libatomic +libstdcpp +zlib
endef

define Package/protobuf
  $(call Package/protobuf/Default)
  DEPENDS+=+libutf8-range
endef

define Package/protobuf-lite
  $(call Package/protobuf/Default)
  DEPENDS+=+libutf8-range
endef

define Package/libprotoc
  $(call Package/protobuf/Default)
  TITLE:=Protocol Buffers compiler library
  DEPENDS:=+libatomic +libstdcpp +protobuf
endef

define Package/libutf8-range
  $(call Package/protobuf/Default)
  TITLE:=UTF-8 validation libraries of Protocol Buffers
  DEPENDS:=+libatomic +libstdcpp
endef

define Package/protobuf/description/Default
  Protocol Buffers are a way of encoding structured data in an efficient
  yet extensible format. Google uses Protocol Buffers for almost all of its
  internal RPC protocols and file formats.
endef

define Package/protobuf/description
  $(call Package/protobuf/description/Default)

  This package provides the libprotobuf library. For a much smaller
  protobuf package, see "protobuf-lite". The libprotoc library is in the
  "libprotoc" package.
endef

define Package/protobuf-lite/description
 $(call Package/protobuf/description/Default)

 This package provides the libprotobuf-lite library.
endef

define Package/libprotoc/description
  $(call Package/protobuf/description/Default)

  This package provides the libprotoc library, which the protoc compiler
  and its plugins use. Programs that only read and write messages do not
  need it.
endef

define Package/libutf8-range/description
  This package provides the libutf8_range and libutf8_validity libraries,
  which are built with Protocol Buffers and used by libprotobuf and
  libprotobuf-lite.
endef

CMAKE_OPTIONS += \
	-DCMAKE_CXX_STANDARD=17 \
	-DBUILD_SHARED_LIBS=ON \
	-Dprotobuf_ABSL_PROVIDER="package" \
	-Dprotobuf_BUILD_EXAMPLES=OFF \
	-Dprotobuf_BUILD_PROTOC_BINARIES=ON \
	-Dprotobuf_BUILD_TESTS=OFF \
	-Dprotobuf_WITH_ZLIB=ON

NATIVE_EXTRA_LDFLAGS += -latomic

define Package/protobuf-lite/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libprotobuf-lite.so.* $(1)/usr/lib/
endef

define Package/protobuf/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libprotobuf.so.* $(1)/usr/lib/
endef

define Package/libprotoc/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libprotoc.so.* $(1)/usr/lib/
endef

define Package/libutf8-range/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libutf8_range.so* $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libutf8_validity.so* $(1)/usr/lib/
endef

define Package/protoc
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Tools
  TITLE:=Protocol Buffers compiler
  DEPENDS:=+libprotoc
endef

define Package/protoc/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/include/google
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/protoc $(1)/usr/bin/
	cd $(PKG_INSTALL_DIR)/usr/include && \
		find google -name '*.proto' -print0 | xargs -0 cp --parents -t $(1)/usr/include/
endef

$(eval $(call BuildPackage,protoc))
define Package/protobuf-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for protobuf
  DEPENDS:=+protobuf +protobuf-lite +libprotoc +protoc +abseil-cpp-dev +zlib-dev
endef

define Package/protobuf-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib
	cd $(PKG_INSTALL_DIR)/usr/include && \
		find . -type f ! -name '*.proto' -print0 | xargs -0 cp --parents -t $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/{*.so,*.a,cmake,pkgconfig} $(1)/usr/lib/
endef

$(eval $(call BuildPackage,protobuf))
$(eval $(call BuildPackage,protobuf-dev))
$(eval $(call BuildPackage,protobuf-lite))
$(eval $(call BuildPackage,libprotoc))
$(eval $(call BuildPackage,libutf8-range))
