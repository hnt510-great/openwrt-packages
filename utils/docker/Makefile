include $(TOPDIR)/rules.mk

PKG_NAME:=docker
PKG_VERSION:=29.6.1
PKG_RELEASE:=1
PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=LICENSE

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_GIT_URL:=github.com/docker/cli
PKG_GIT_REF:=v$(PKG_VERSION)
PKG_SOURCE_URL:=https://codeload.$(PKG_GIT_URL)/tar.gz/$(PKG_GIT_REF)?
PKG_HASH:=74d14dd212b07cd3328989dc6a029dde2ebbe6a878199eaaafad54916f456194
PKG_GIT_SHORT_COMMIT:=8900f1d # SHA1 used within the docker executables

PKG_MAINTAINER:=Gerard Ryan <G.M0N3Y.2503@gmail.com>

PKG_BUILD_PARALLEL:=1

GO_PKG:=$(PKG_GIT_URL)

include $(INCLUDE_DIR)/package.mk
include ../../lang/golang/golang-package.mk

define Package/docker
  SECTION:=utils
  CATEGORY:=Utilities
  TITLE:=Docker Community Edition CLI
  URL:=https://www.docker.com/
  DEPENDS:=$(GO_ARCH_DEPENDS)
endef

define Package/docker/description
  The CLI used in the Docker CE and Docker EE products.
endef

GO_PKG_INSTALL_EXTRA:=\
	cli/compose/schema/data \
	vendor/google.golang.org/protobuf/internal/editiondefaults/editions_defaults.binpb

TAR_OPTIONS:=--strip-components 1 $(TAR_OPTIONS)
TAR_CMD=$(HOST_TAR) -C $(1) $(TAR_OPTIONS)

# Verify PKG_GIT_SHORT_COMMIT
define Build/Prepare
	$(Build/Prepare/Default)

	EXPECTED_PKG_GIT_SHORT_COMMIT=$$$$(gzip -dc "$(DL_DIR)/$(PKG_SOURCE)" | git get-tar-commit-id | cut -c1-7); \
	if [ "$$$${EXPECTED_PKG_GIT_SHORT_COMMIT}" != "$(strip $(PKG_GIT_SHORT_COMMIT))" ]; then \
		echo "ERROR: Expected 'PKG_GIT_SHORT_COMMIT:=$$$${EXPECTED_PKG_GIT_SHORT_COMMIT}', found 'PKG_GIT_SHORT_COMMIT:=$(strip $(PKG_GIT_SHORT_COMMIT))'"; \
		exit 1; \
	fi
endef

define Build/Compile
	$(NATIVE_GO_RUN) --env GO_LINKMODE=dynamic --env GITCOMMIT=$(PKG_GIT_SHORT_COMMIT) --env VERSION=$(PKG_VERSION) \
		--env TARGET=/work/src/build --env GOPATH=/work/build/gopath --script '\
		mkdir -p /work/build/gopath/src/github.com/docker && \
		ln -sfn /work/src /work/build/gopath/src/github.com/docker/cli && \
		cd /work/build/gopath/src/github.com/docker/cli && exec ./scripts/build/binary'
endef

define Package/docker/install
	$(INSTALL_DIR) $(1)/usr/bin/
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/build/docker $(1)/usr/bin/
endef

$(eval $(call BuildPackage,docker))
