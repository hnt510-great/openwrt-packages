include $(TOPDIR)/rules.mk

PKG_NAME:=runc
PKG_VERSION:=1.3.6
PKG_RELEASE:=1
PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=LICENSE
PKG_CPE_ID:=cpe:/a:linuxfoundation:runc

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/opencontainers/runc/tar.gz/v${PKG_VERSION}?
PKG_HASH:=8816e8d4181d13012d16733e837425f5f67df57dfac28bc58a68f7dfcd54291b

PKG_MAINTAINER:=Gerard Ryan <G.M0N3Y.2503@gmail.com>

PKG_BUILD_PARALLEL:=1
PKG_INSTALL:=1

GO_PKG:=github.com/opencontainers/runc

include $(INCLUDE_DIR)/package.mk
include ../../lang/golang/golang-package.mk

define Package/runc
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=runc container runtime
  URL:=https://www.opencontainers.org/
  DEPENDS:=$(GO_ARCH_DEPENDS) +KERNEL_SECCOMP_FILTER:libseccomp
endef

define Package/runc/description
  runc is a CLI tool for spawning and running containers according to the OCI
  specification.
endef

NATIVE_DEV_DEPENDS+=KERNEL_SECCOMP_FILTER:libseccomp-dev
NATIVE_MAKE_FLAGS+=COMMIT=491b69bab9fa206b984fb26ba07d3110d62e671f PREFIX=/usr \
	BUILDTAGS="$(strip $(if $(CONFIG_KERNEL_SECCOMP_FILTER),seccomp) $(if $(CONFIG_SELINUX),selinux))"
PKG_CONFIG_DEPENDS+=CONFIG_SELINUX

define Build/Compile
	$(NATIVE_GO_RUN) -- /usr/bin/make $(NATIVE_MAKE_FLAGS)
endef

define Build/Install
	$(NATIVE_GO_RUN) -- /usr/bin/make $(NATIVE_MAKE_FLAGS) DESTDIR=/work/destdir install
endef

define Package/runc/install
	$(INSTALL_DIR) $(1)/usr/sbin/
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/sbin/runc $(1)/usr/sbin/
endef

$(eval $(call BuildPackage,runc))
