# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/rust-values.mk

PKG_NAME:=rust
PKG_VERSION:=$(RUST_VERSION)
PKG_RELEASE:=1
PKG_SOURCE:=rustc-$(PKG_VERSION)-src.tar.xz
PKG_SOURCE_URL:=https://static.rust-lang.org/dist/
PKG_HASH:=$(RUST_SRC_TARBALL_HASH)
PKG_BUILD_DIR:=$(BUILD_DIR)/rustc-$(PKG_VERSION)-src
PKG_LICENSE:=Apache-2.0 MIT
PKG_LICENSE_FILES:=LICENSE-APACHE LICENSE-MIT
PKG_CPE_ID:=cpe:/a:rust-lang:rust

PKG_BUILD_PARALLEL:=1
PKG_PREPARE_CONTENT_HASH:=1
PKG_CONFIG_DEPENDS:=CONFIG_RUST_USE_SYSTEM_LLVM CONFIG_RUST_LLVM_TARGETS \
	CONFIG_RUST_BUILD_CLIPPY CONFIG_RUST_BUILD_RUSTFMT CONFIG_RUST_BUILD_LLVM_TOOLS \
	CONFIG_LLVM_PARALLEL_LINK_JOBS CONFIG_RUST_PANIC_IMMEDIATE_ABORT

NATIVE_DEV_DEPENDS:=libopenssl-dev libcurl-dev zlib-dev libzstd-dev libsqlite3-dev \
	libnghttp2-dev RUST_USE_SYSTEM_LLVM:llvm-dev
NATIVE_TOOL_DEPENDS:=cmake ninja python3

include $(INCLUDE_DIR)/package.mk

RUST_STAGE0_DATE:=2026-08-20
RUST_STAGE0_VERSION:=1.98.0
RUST_STAGE0_URL:=https://static.rust-lang.org/dist/$(RUST_STAGE0_DATE)
RUST_STAGE0_TARGET:=x86_64-unknown-linux-gnu
RUST_STAGE0_CACHE:=$(PKG_BUILD_DIR)/stage0-cache/$(RUST_STAGE0_DATE)
rust_stage0_file = $(1)-$(RUST_STAGE0_VERSION)-$(RUST_STAGE0_TARGET).tar.xz

RUST_STAGE0_HASH_rustc:=0e37cb339f447fc44d6d781073bacacebfdc5612f2600e4c7e84c266f5f3aced
RUST_STAGE0_HASH_rust-std:=f5022e6c95a5ad23cca2513dc8281200f585fa188de6370aa37b128a43f876a3
RUST_STAGE0_HASH_cargo:=2f512d170d3dd23e16ababcda32ee2e6d5172d861a7af1f504e0b1e270cafab9
RUST_STAGE0_COMPONENTS:=rustc rust-std cargo

define RustStage0Download
  define Download/stage0-$(1)
    FILE:=$(call rust_stage0_file,$(1))
    URL:=$(RUST_STAGE0_URL)
    HASH:=$(RUST_STAGE0_HASH_$(1))
  endef
  $$(eval $$(call Download,stage0-$(1)))
endef
$(foreach component,$(RUST_STAGE0_COMPONENTS),$(eval $(call RustStage0Download,$(component))))

define Build/Prepare
	printf '%s  %s\n' "$(PKG_HASH)" "$(DL_DIR)/$(PKG_SOURCE)" | sha256sum --check
	$(Build/Prepare/Default)
	$(INSTALL_DIR) "$(RUST_STAGE0_CACHE)"
	printf '%s  %s\n' $(foreach c,$(RUST_STAGE0_COMPONENTS),$(RUST_STAGE0_HASH_$(c)) "$(DL_DIR)/$(call rust_stage0_file,$(c))") | sha256sum --check
	$(CP) $(foreach c,$(RUST_STAGE0_COMPONENTS),"$(DL_DIR)/$(call rust_stage0_file,$(c))") "$(RUST_STAGE0_CACHE)/"
endef

RUST_COMPONENTS:=compiler/rustc library/std cargo src \
	$(if $(CONFIG_RUST_BUILD_CLIPPY),clippy) $(if $(CONFIG_RUST_BUILD_RUSTFMT),rustfmt) \
	$(if $(and $(CONFIG_RUST_BUILD_LLVM_TOOLS),$(if $(CONFIG_RUST_USE_SYSTEM_LLVM),,y)),llvm-tools)
RUST_LIBDIR:=/usr/lib/rustlib/$(RUST_STAGE0_TARGET)/lib
RUST_ABORT_LIBDIR:=$(RUST_ABORT_SYSROOT)/lib/rustlib/$(RUST_STAGE0_TARGET)/lib
RUST_ABORT_BUILD:=/work/src/build/immediate-abort
RUST_ABORT_STD:=libstd-immediate-abort-$(RUST_VERSION)
RUST_SYSTEM_LLVM_TOOLS:=llvm-cov llvm-nm llvm-objcopy llvm-objdump llvm-profdata \
	llvm-readobj llvm-size llvm-strip llvm-ar llvm-as llvm-dis llvm-link llc opt

RUST_SANDBOX = $(NATIVE_PKG_RUN) \
	$(if $(MAKE_JOBSERVER),--jobserver-auth="$(MAKE_JOBSERVER)") \
	--env CARGO_HOME=/work/src/.cargo-home --env CARGO_NET_OFFLINE=true \
	--env OPENSSL_NO_VENDOR=1 --env LIBSQLITE3_SYS_USE_PKG_CONFIG=1 \
	--env LIBZ_SYS_STATIC=0

define Build/Configure
	rm -f "$(PKG_BUILD_DIR)/bootstrap.toml"
	+$(RUST_SANDBOX) -- /usr/bin/bash -ec '\
		./configure --build=$(RUST_STAGE0_TARGET) --host=$(RUST_STAGE0_TARGET) \
			--target=$(RUST_STAGE0_TARGET) --prefix=/usr --libdir=/usr/lib \
			--sysconfdir=/etc --datadir=/usr/share --mandir=/usr/share/man \
			--release-channel=stable --disable-sanitizers --tools="rustdoc,$(subst $(space),$(comma),$(strip $(filter-out compiler/rustc library/std,$(RUST_COMPONENTS))))" \
			--set=build.bootstrap-cache-path=/work/src/stage0-cache \
			--set=build.vendor=true --set=build.docs=false --set=build.extended=true \
			--set=llvm.download-ci-llvm=false --set=llvm.link-shared=true \
			--set=llvm.ninja=true --experimental-targets= \
			--set=rust.download-rustc=false \
			--set=target.$(RUST_STAGE0_TARGET).default-linker-linux-override=off \
			--set=rust.default-linker=/usr/bin/gcc \
			--set=llvm.link-jobs=$(or $(CONFIG_LLVM_PARALLEL_LINK_JOBS),2) \
			$(if $(CONFIG_RUST_USE_SYSTEM_LLVM),\
				--set=target.$(RUST_STAGE0_TARGET).llvm-config=/usr/bin/llvm-config,\
				--set=llvm.targets="$(or $(call qstrip,$(CONFIG_RUST_LLVM_TARGETS)),X86)") \
			--set=rust.remap-debuginfo=true --set=rust.lld=$(if $(filter llvm-tools,$(RUST_COMPONENTS)),true,false) \
			--set=rust.llvm-tools=$(if $(filter llvm-tools,$(RUST_COMPONENTS)),true,false) \
			--set=target.$(RUST_STAGE0_TARGET).cc=/usr/bin/gcc \
			--set=target.$(RUST_STAGE0_TARGET).cxx=/usr/bin/g++ \
			--set=target.$(RUST_STAGE0_TARGET).ar=/usr/bin/ar \
			--set=target.$(RUST_STAGE0_TARGET).ranlib=/usr/bin/ranlib \
			--set=target.$(RUST_STAGE0_TARGET).linker=/usr/bin/gcc \
			--set=target.$(RUST_STAGE0_TARGET).crt-static=false; \
		python3 ./x.py build --help >/dev/null; \
		stage0=build/$(RUST_STAGE0_TARGET)/stage0/bin; \
		"$$$$stage0/rustc" --version --verbose; \
		"$$$$stage0/cargo" --version; \
		printf "%s\n" "fn main() { println!(\"stage0 OK\"); }" | \
			"$$$$stage0/rustc" - -o /work/src/build/stage0-probe; \
		/work/src/build/stage0-probe'
endef

# Build an additional std with the stage2 compiler for panic=immediate-abort.
# The ordinary sysroot must continue to support unwinding and the test harness.
define Rust/BuildAbortStd
	+$(RUST_SANDBOX) --env RUSTC=/work/destdir/usr/bin/rustc --env RUSTC_BOOTSTRAP=1 \
		--env LD_LIBRARY_PATH=/work/destdir/usr/lib:/work/destdir$(RUST_LIBDIR) \
		--env 'RUSTFLAGS=-Zforce-unstable-if-unmarked -Zunstable-options -Cpanic=immediate-abort -Cembed-bitcode=yes -Clink-arg=-Wl,-soname,$(RUST_ABORT_STD).so' \
		-- /work/destdir/usr/bin/cargo build --release --offline --locked \
			--target $(RUST_STAGE0_TARGET) --target-dir $(RUST_ABORT_BUILD) \
			--manifest-path library/sysroot/Cargo.toml --no-default-features --features optimize_for_size \
			$(if $(MAKE_JOBSERVER),,-j$(NATIVE_PKG_JOBS))
endef

RUST_ABORT_DEPS:=$(PKG_BUILD_DIR)/build/immediate-abort/$(RUST_STAGE0_TARGET)/release/deps
define Rust/InstallAbortStd
	$(INSTALL_DIR) $(1)$(RUST_ABORT_LIBDIR)
	for lib in $(RUST_ABORT_DEPS)/lib*.rlib $(RUST_ABORT_DEPS)/lib*.rmeta; do \
		case "$$$$lib" in */libsysroot-*|*/libstd.rlib) continue ;; esac; \
		$(CP) "$$$$lib" $(1)$(RUST_ABORT_LIBDIR)/ || exit; \
	done
	$(INSTALL_DATA) $(RUST_ABORT_DEPS)/libstd.rlib $(1)$(RUST_ABORT_LIBDIR)/$(RUST_ABORT_STD).rlib
endef

define Rust/InstallAbortRuntime
	$(INSTALL_DIR) $(1)$(RUST_ABORT_LIBDIR)
	$(INSTALL_BIN) $(RUST_ABORT_DEPS)/libstd.so $(1)/usr/lib/$(RUST_ABORT_STD).so
	ln -s /usr/lib/$(RUST_ABORT_STD).so $(1)$(RUST_ABORT_LIBDIR)/$(RUST_ABORT_STD).so
endef

define Build/Compile
	+$(RUST_SANDBOX) --env DESTDIR=/work/destdir -- /usr/bin/python3 /work/src/x.py \
		install --stage 2 $(if $(MAKE_JOBSERVER),,-j$(NATIVE_PKG_JOBS)) $(RUST_COMPONENTS)
	$(if $(CONFIG_RUST_PANIC_IMMEDIATE_ABORT),$(call Rust/BuildAbortStd))
endef

define Package/rust/common
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Rust
  URL:=https://www.rust-lang.org/
  DEPENDS:=@TARGET_x86_64 @USE_GLIBC
endef

define Package/rust
  $(call Package/rust/common)
  TITLE:=Rust compiler and documentation generator
  DEPENDS+=+rust-std +gcc +binutils +libc-dev +libstdcpp +zlib +libzstd +RUST_USE_SYSTEM_LLVM:libllvm
endef

define Package/cargo
  $(call Package/rust/common)
  TITLE:=Rust package manager and build driver
  DEPENDS+=+rust +libopenssl3 +libcurl +zlib +libzstd +libsqlite3 +ca-bundle
endef

define Package/rust-std
  $(call Package/rust/common)
  TITLE:=Rust standard library and sysroot
  DEPENDS+=+libstd-rust
endef

define Package/libstd-rust
  $(call Package/rust/common)
  TITLE:=Rust shared standard library
  DEPENDS+=+libgcc
endef

define Package/rust-src
  $(call Package/rust/common)
  TITLE:=Rust standard library source
  PKGARCH:=all
endef

define Package/rust-clippy
  $(call Package/rust/common)
  TITLE:=Rust Clippy linting tools
  DEPENDS+=@RUST_BUILD_CLIPPY +cargo
endef

define Package/rustfmt
  $(call Package/rust/common)
  TITLE:=Rust source code formatter
  DEPENDS+=@RUST_BUILD_RUSTFMT +cargo
endef

define Package/rust-llvm-tools
  $(call Package/rust/common)
  TITLE:=Rust LLVM tools
  DEPENDS+=@RUST_BUILD_LLVM_TOOLS +rust +RUST_USE_SYSTEM_LLVM:llvm-tools +RUST_USE_SYSTEM_LLVM:lld
endef

define Package/rust/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/lib
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/rustc $(PKG_INSTALL_DIR)/usr/bin/rustdoc $(1)/usr/bin/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/librustc_driver-*.so $(1)/usr/lib/
	$(if $(CONFIG_RUST_USE_SYSTEM_LLVM),,$(CP) $(PKG_INSTALL_DIR)/usr/lib/libLLVM*.so* $(1)/usr/lib/)
endef

define Package/cargo/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/share/bash-completion/completions $(1)/usr/share/zsh/site-functions
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/cargo $(1)/usr/bin/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/etc/bash_completion.d/cargo $(1)/usr/share/bash-completion/completions/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/share/zsh/site-functions/_cargo $(1)/usr/share/zsh/site-functions/
endef

define Package/rust-std/install
	$(INSTALL_DIR) $(1)$(RUST_LIBDIR)
	$(CP) $(PKG_INSTALL_DIR)$(RUST_LIBDIR)/. $(1)$(RUST_LIBDIR)/
	rm -f $(1)$(RUST_LIBDIR)/libstd-*.so $(1)$(RUST_LIBDIR)/libLLVM*.so*
	$(if $(CONFIG_RUST_PANIC_IMMEDIATE_ABORT),$(call Rust/InstallAbortStd,$(1)))
endef

define Package/libstd-rust/install
	$(INSTALL_DIR) $(1)/usr/lib $(1)$(RUST_LIBDIR)
	for lib in $(PKG_INSTALL_DIR)$(RUST_LIBDIR)/libstd-*.so; do \
		$(INSTALL_BIN) "$$$$lib" $(1)/usr/lib/ || exit; \
		ln -s "../../../$$$$(basename "$$$$lib")" $(1)$(RUST_LIBDIR)/ || exit; \
	done
	$(if $(CONFIG_RUST_PANIC_IMMEDIATE_ABORT),$(call Rust/InstallAbortRuntime,$(1)))
endef

define Package/rust-src/install
	$(INSTALL_DIR) $(1)/usr/lib/rustlib/src
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/rustlib/src/rust $(1)/usr/lib/rustlib/src/
endef

define Package/rust-clippy/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/cargo-clippy $(PKG_INSTALL_DIR)/usr/bin/clippy-driver $(1)/usr/bin/
endef

define Package/rustfmt/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/cargo-fmt $(PKG_INSTALL_DIR)/usr/bin/rustfmt $(1)/usr/bin/
endef

define Package/rust-llvm-tools/install
	$(INSTALL_DIR) $(1)/usr/lib/rustlib/$(RUST_STAGE0_TARGET)/bin
	$(if $(CONFIG_RUST_USE_SYSTEM_LLVM), \
		ln -s /usr/bin/lld $(1)/usr/lib/rustlib/$(RUST_STAGE0_TARGET)/bin/rust-lld && \
		$(foreach tool,$(RUST_SYSTEM_LLVM_TOOLS), \
			ln -s /usr/bin/$(tool) $(1)/usr/lib/rustlib/$(RUST_STAGE0_TARGET)/bin/$(tool) &&) :, \
		$(CP) $(PKG_INSTALL_DIR)/usr/lib/rustlib/$(RUST_STAGE0_TARGET)/bin/. \
			$(1)/usr/lib/rustlib/$(RUST_STAGE0_TARGET)/bin/)
endef

$(foreach pkg,rust cargo rust-std libstd-rust rust-src rust-clippy rustfmt rust-llvm-tools,\
	$(eval $(call BuildPackage,$(pkg))))
