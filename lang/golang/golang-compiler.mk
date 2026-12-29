#
# Copyright (C) 2018, 2020-2021, 2023 Jeffery To
# Copyright (C) 2025-2026 George Sapkin
#
# SPDX-License-Identifier: GPL-2.0-only

# The native release has one bin/ directory and linux_amd64 tools.
GO_LIBDIR:=/lib/go-$(GO_VERSION_MAJOR_MINOR)
GO_TARGET_SRC_FILTERS:=! -ipath '*/testdata/*' -a ! -name '*_test.go' -a ! -name '*.bat' -a ! -name '*.rc'
GO_TARGET_TEST_FILTERS:=-ipath '*/testdata/*' -o -name '*_test.go'

# 1: destination prefix, 2: find expression
define GoCompiler/InstallSources
	$(INSTALL_DIR) "$(1)$(GO_LIBDIR)/src"
	cd "$(PKG_BUILD_DIR)/src" && \
		$(FIND) . ! -type d -a \( $(2) \) -print0 | \
		cpio --make-directories --null --pass-through --unconditional "$(1)$(GO_LIBDIR)/src/"
endef

define GoCompiler/Package/Install/Bin
	$(INSTALL_DIR) "$(1)$(GO_LIBDIR)/bin" "$(1)$(GO_LIBDIR)/pkg/tool/linux_amd64"
	$(INSTALL_BIN) -p $(PKG_BUILD_DIR)/bin/{go,gofmt} "$(1)$(GO_LIBDIR)/bin/"
	$(INSTALL_BIN) -p $(PKG_BUILD_DIR)/pkg/tool/linux_amd64/* "$(1)$(GO_LIBDIR)/pkg/tool/linux_amd64/"
	$(INSTALL_DATA) -p $(PKG_BUILD_DIR)/{go.env,VERSION,LICENSE,PATENTS,README.md,CONTRIBUTING.md,SECURITY.md} "$(1)$(GO_LIBDIR)/"
	$(CP) $(PKG_BUILD_DIR)/api "$(1)$(GO_LIBDIR)/"
endef

define GoCompiler/Package/Install/Doc
	$(INSTALL_DIR) "$(1)$(GO_LIBDIR)"
	$(CP) $(PKG_BUILD_DIR)/doc "$(1)$(GO_LIBDIR)/"
endef

define GoCompiler/Package/Install/Misc
	$(INSTALL_DIR) "$(1)$(GO_LIBDIR)"
	$(CP) $(PKG_BUILD_DIR)/misc "$(1)$(GO_LIBDIR)/"
endef

define GoCompiler/Package/Install/Src
	$(call GoCompiler/InstallSources,$(1),$(GO_TARGET_SRC_FILTERS))
	$(INSTALL_DIR) "$(1)$(GO_LIBDIR)/pkg"
	$(CP) $(PKG_BUILD_DIR)/pkg/include "$(1)$(GO_LIBDIR)/pkg/"
	$(CP) $(PKG_BUILD_DIR)/lib "$(1)$(GO_LIBDIR)/"
endef

define GoCompiler/Package/Install/Tests
	$(call GoCompiler/InstallSources,$(1),$(GO_TARGET_TEST_FILTERS))
	$(CP) $(PKG_BUILD_DIR)/test "$(1)$(GO_LIBDIR)/"
endef
