# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=cargo-c
PKG_VERSION:=0.10.28
PKG_RELEASE:=1
PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION)-vendor.tar.zst
PKG_SOURCE_URL:=@OPENWRT
PKG_SOURCE_PROTO:=cargo-vendor-crate
PKG_VENDOR_CRATE_VERSION:=$(PKG_VERSION)+cargo-0.101.0
PKG_VENDOR_HASH:=489d4becd9fa75bf5b50af47267c88d2dcc6206a2850dc1f4f59d5e37d11e9c1
PKG_HASH:=a09cde43bbe613b9f33e01bb23b52b76456c8dc237a7f257dedbc9615de05e1a
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

# A feed merge can rewrite this recipe without changing its inputs.
PKG_PREPARE_CONTENT_HASH:=1

NATIVE_DEV_DEPENDS:=libopenssl-dev libcurl-dev zlib-dev libzstd-dev libsqlite3-dev libnghttp2-dev
NATIVE_EXTRA_ENV:=OPENSSL_NO_VENDOR=1 LIBSQLITE3_SYS_USE_PKG_CONFIG=1 LIBZ_SYS_STATIC=0

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/rust-package.mk

define Package/cargo-c
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Build and install C ABI libraries from Rust crates
  URL:=https://github.com/lu-zero/cargo-c
  DEPENDS:=$(RUST_PKG_DEPENDS) +cargo +libopenssl3 +libcurl +zlib +libzstd +libsqlite3
endef

$(eval $(call RustBinPackage,cargo-c))
$(eval $(call BuildPackage,cargo-c))
