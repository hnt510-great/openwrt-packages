include $(TOPDIR)/rules.mk

PKG_NAME:=linux-utils
PKG_RELEASE:=3

PKG_MAINTAINER:=John Audia <therealgraysky@proton.me>
PKG_LICENSE:=GPL-2.0-only
PKG_LICENSE_FILES:=COPYING

NATIVE_DEV_DEPENDS:=libpci-dev libcap-dev
LINUX_TOOLS_FILES:=Makefile COPYING tools/include tools/power/cpupower \
	tools/power/x86/turbostat arch/x86/include/asm/msr-index.h \
	arch/x86/include/asm/intel-family.h include/linux/build_bug.h
include $(TOPDIR)/package/devel/linux-tools.mk
include $(INCLUDE_DIR)/package.mk

define Package/linux-utils/Default
  SECTION:=utils
  CATEGORY:=Utilities
  URL:=https://www.kernel.org
endef

define Package/cpupower
  $(call Package/linux-utils/Default)
  TITLE:=Shows and sets processor power related values
  DEPENDS:=+libpci
endef

define Package/cpupower/description
  Linux kernel tool to examine and to tune power saving related features of the processor
endef

define Package/turbostat
  $(call Package/linux-utils/Default)
  TITLE:=Report processor frequency and idle statistics
  DEPENDS:=@(TARGET_x86_64||TARGET_x86) +libpci +libcap
endef

define Package/turbostat/description
  Turbostat reports processor topology, frequency, idle power-state statistics,
  temperature and power on X86 processors.
endef

CPUPOWER_FLAGS:=-C tools/power/cpupower ARCH=x86 LD=gcc CPUFREQ_BENCH=false NLS=false
TURBOSTAT_FLAGS:=-C tools/power/x86/turbostat

define Build/Compile
	$(call Build/Compile/Default,$(CPUPOWER_FLAGS))
	$(call Build/Compile/Default,$(TURBOSTAT_FLAGS))
endef

define Build/Install
	$(call Build/Install/Default,$(CPUPOWER_FLAGS) install-tools install-lib)
	$(call Build/Install/Default,$(TURBOSTAT_FLAGS) install)
endef

define Package/cpupower/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_DIR) $(1)/usr/lib
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/cpupower $(1)/usr/bin/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libcpupower.so* $(1)/usr/lib
endef

define Package/turbostat/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/turbostat $(1)/usr/bin/
endef

$(eval $(call BuildPackage,cpupower))
$(eval $(call BuildPackage,turbostat))
