#
# Copyright (C) 2009-2016 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=gitolite
PKG_VERSION:=3.6.13
PKG_RELEASE:=1

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://github.com/sitaramc/gitolite.git
PKG_SOURCE_VERSION:=v$(PKG_VERSION)
PKG_MIRROR_HASH:=3907ac38cfc1225ed3391ad473cb5b19920797250496df8f8c1b65f3e8ce0900

PKG_CPE_ID:=cpe:/a:sitaram_chamarty:gitolite

NATIVE_TOOL_DEPENDS:=git perl

include $(INCLUDE_DIR)/package.mk

define Package/gitolite
  SECTION:=net
  CATEGORY:=Network
  SUBMENU:=Version Control Systems
  DEPENDS:= \
	+git \
	+perl
  TITLE:=Easy administration of git repositories
  URL:=https://gitolite.com/gitolite/
  USERID:=git=382:git=382
endef

define Package/gitolite/description
  Gitolite is a system for managing access to git repositories.
  See https://openwrt.org/docs/guide-user/services/gitolite for a guide
  to installation.
  NB: You will need an SSH server to use gitolite: dropbear is now sufficient
  for gitolite purposes.
endef

define Package/gitolite/postinst
sed -i -e 's,/var/run/git,/srv/git,' $${IPKG_INSTROOT}/etc/passwd
sed -i -e 's,git:\(.*\):/bin/false,git:\1:/bin/ash,' $${IPKG_INSTROOT}/etc/passwd
sed -i -e 's,git:x:0:\(.*\)$$,git:x:99999:\1,' $${IPKG_INSTROOT}/etc/shadow
endef

define Build/Compile
	$(NATIVE_PKG_RUN) --script 'mkdir -p /work/destdir/usr/{bin,libexec/gitolite} && \
		./install -to /work/destdir/usr/libexec/gitolite && \
		ln -s ../libexec/gitolite/gitolite /work/destdir/usr/bin/gitolite'
endef

define Package/gitolite/install
	$(INSTALL_DIR) $(1)
	$(CP) $(PKG_INSTALL_DIR)/* $(1)/
endef

$(eval $(call BuildPackage,gitolite))
