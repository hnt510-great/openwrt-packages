include $(TOPDIR)/rules.mk

PKG_NAME:=containerd
PKG_VERSION:=2.2.5
PKG_RELEASE:=1
PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=LICENSE
PKG_CPE_ID:=cpe:/a:linuxfoundation:containerd

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/containerd/containerd/tar.gz/v${PKG_VERSION}?
PKG_HASH:=ca9c2084ab92b3ce073fa4e43f29a0cad33c2ea71d4e09777acfc082b90049db

PKG_MAINTAINER:=Gerard Ryan <G.M0N3Y.2503@gmail.com>

PKG_BUILD_PARALLEL:=1
PKG_INSTALL:=1

GO_PKG:=github.com/containerd/containerd

include $(INCLUDE_DIR)/package.mk
include ../../lang/golang/golang-package.mk

define Package/containerd
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=containerd container runtime
  URL:=https://containerd.io/
  DEPENDS:=$(GO_ARCH_DEPENDS) +btrfs-progs +runc
  MENU:=1
endef

define Package/containerd/description
  An industry-standard container runtime with an emphasis on simplicity,
  robustness and portability.
endef

NATIVE_DEV_DEPENDS+=btrfs-progs-dev
NATIVE_MAKE_FLAGS+=VERSION=$(PKG_VERSION) REVISION=e53c7c1516c3b2bff98eb76f1f4117477e6f4e66 PREFIX=/usr \
	GO_BUILDTAGS="$(if $(CONFIG_SELINUX),selinux)"
PKG_CONFIG_DEPENDS+=CONFIG_SELINUX

define Build/Compile
	$(NATIVE_GO_RUN) -- /usr/bin/make $(NATIVE_MAKE_FLAGS)
endef

define Build/Install
	$(NATIVE_GO_RUN) -- /usr/bin/make $(NATIVE_MAKE_FLAGS) DESTDIR=/work/destdir install
endef

define Package/containerd/install
	$(INSTALL_DIR) $(1)/usr/bin/
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/{ctr,containerd,containerd-stress,containerd-shim-runc-v2} $(1)/usr/bin/
endef

$(eval $(call BuildPackage,containerd))
