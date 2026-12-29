include $(TOPDIR)/rules.mk

PKG_NAME:=cpupower
PKG_RELEASE:=2

PKG_MAINTAINER:=John Audia <therealgraysky@proton.me>
PKG_LICENSE:=GPL-2.0-only

NATIVE_DEV_DEPENDS:=libpci-dev
LINUX_TOOLS_FILES:=Makefile tools/power/cpupower tools/include
include $(TOPDIR)/package/devel/linux-tools.mk
include $(INCLUDE_DIR)/package.mk

define Package/cpupower
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=Shows and sets processor power related values
  URL:=https://www.kernel.org
  DEPENDS:=+libpci
endef

define Package/cpupower/description
  Linux kernel tool to examine and to tune power saving related features of the processor
endef

NATIVE_MAKE_FLAGS += -C tools/power/cpupower ARCH=x86 LD=gcc CPUFREQ_BENCH=false NLS=false
NATIVE_MAKE_INSTALL_FLAGS += $(NATIVE_MAKE_FLAGS)

define Build/Install
	$(call Build/Install/Default,install-tools install-lib)
endef

define Package/cpupower/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_DIR) $(1)/usr/lib
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/cpupower $(1)/usr/bin/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libcpupower.so* $(1)/usr/lib
endef

$(eval $(call BuildPackage,cpupower))
