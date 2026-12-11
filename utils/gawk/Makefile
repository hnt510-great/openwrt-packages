# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=gawk
PKG_VERSION:=5.4.2
PKG_RELEASE:=$(or $(NATIVE_PKG_RELEASE),1)
PKG_BUILD_DEPENDS:=ncurses readline mpfr gmp

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=@GNU/gawk
PKG_HASH:=b95e4909533b5f988c6b5e5539b3b3ddf76e7d7df02ca2e5b5b7d6f62db78e6a

PKG_MAINTAINER:=Daniel Golle <daniel@makrotopia.org>
PKG_LICENSE:=GPL-3.0-or-later
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:fossies:gawk

PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/package.mk

define Package/gawk
  SECTION:=utils
  CATEGORY:=Utilities
  URL:=https://www.gnu.org/software/gawk/
  TITLE:=GNU awk
  DEPENDS:=+libreadline $(if $(filter m1-host-tools,$(NATIVE_BOOTSTRAP_STAGE)),+libncurses,+libncursesw +libmpfr +libgmp)
  ALTERNATIVES:=200:/usr/bin/awk:/usr/bin/gawk
endef

NATIVE_DEV_DEPENDS:=libncurses-dev libreadline-dev $(if $(filter-out m1-host-tools,$(or $(NATIVE_BOOTSTRAP_STAGE),native)),libmpfr-dev libgmp-dev)
NATIVE_CONFIGURE_ARGS += \
	--libexecdir=/usr/lib \
	$(if $(filter m1-host-tools,$(NATIVE_BOOTSTRAP_STAGE)),--without-mpfr,--with-mpfr) \
	--disable-nls

CONFIGURE_ARGS+= --disable-mpfr

define Package/gawk/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(CP) $(PKG_INSTALL_DIR)/usr/bin/gawk $(1)/usr/bin/
	$(INSTALL_DIR) $(1)/usr/lib/gawk
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/gawk/* $(1)/usr/lib/gawk/
	$(INSTALL_DIR) $(1)/usr/lib/awk
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/awk/* $(1)/usr/lib/awk/
	$(INSTALL_DIR) $(1)/usr/share/awk
	$(CP) $(PKG_INSTALL_DIR)/usr/share/awk/* $(1)/usr/share/awk/
endef

$(eval $(call BuildPackage,gawk))
