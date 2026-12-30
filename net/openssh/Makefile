#
# Copyright (C) 2006-2014 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=openssh
PKG_REALVERSION:=10.7p2
PKG_VERSION:=10.7_p2
PKG_RELEASE:=1
PKG_CONFIG_DEPENDS:=CONFIG_OPENWRT_SYSTEMD

PKG_SOURCE:=$(PKG_NAME)-$(PKG_REALVERSION).tar.gz
PKG_SOURCE_URL:=https://cdn.openbsd.org/pub/OpenBSD/OpenSSH/portable/ \
		https://ftp.openbsd.org/pub/OpenBSD/OpenSSH/portable/
PKG_HASH:=16f91007ae0b9730bafaa2d5f2ecf085e03e815d2c4283c325b4bfbb20d12460
# The 10.7p2 tarball unpacks to openssh-10.7p1
PKG_BUILD_DIR:=$(BUILD_DIR)/$(if $(BUILD_VARIANT),$(PKG_NAME)-$(BUILD_VARIANT)/)$(PKG_NAME)-10.7p1

PKG_LICENSE:=BSD-2-Clause BSD-3-Clause ISC
PKG_LICENSE_FILES:=LICENCE
PKG_CPE_ID:=cpe:/a:openbsd:openssh

PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1
PKG_REMOVE_FILES:=

include $(INCLUDE_DIR)/package.mk

NATIVE_TOOL_DEPENDS:=shadow
NATIVE_DEV_DEPENDS:=libopenssl-dev zlib-dev libcrypt-compat-dev
PKG_CONFIG_DEPENDS += CONFIG_PACKAGE_openssh-sk-helper
NATIVE_DEV_DEPENDS/with-pam:=libpam-dev PACKAGE_openssh-sk-helper:libfido2-dev
NATIVE_DEV_DEPENDS/with-gssapi:=krb5-dev
NATIVE_DEV_DEPENDS/with-pam-gssapi:=libpam-dev krb5-dev

# Keep the shared APKs on their existing native producer when variants coexist.
define Package/openssh/Default
  SECTION:=net
  CATEGORY:=Network
  DEPENDS:=
  TITLE:=OpenSSH
  MAINTAINER:=John Audia <therealgraysky@proton.me>
  URL:=https://www.openssh.com/
  SUBMENU:=SSH
  VARIANT:=with-pam
endef

define Package/openssh-moduli
  $(call Package/openssh/Default)
  DEPENDS+= +openssh-keygen
  TITLE+= moduli file
endef

define Package/openssh-moduli/description
  OpenSSH server moduli file.
endef

define Package/openssh-client
  $(call Package/openssh/Default)
  DEPENDS+= +libopenssl +zlib
  TITLE+= client
  ALTERNATIVES:=\
  	200:/usr/bin/ssh:/usr/libexec/ssh-openssh \
  	200:/usr/bin/scp:/usr/libexec/scp-openssh
  DEFAULT_VARIANT:=1
  CONFLICTS:=openssh-client-gssapi
endef

define Package/openssh-client/description
  OpenSSH client.
endef

define Package/openssh-client/conffiles
/etc/ssh/ssh_config
/etc/ssh/ssh_config.d/
endef

define Package/openssh-client-gssapi
  $(call Package/openssh-client)
  DEPENDS+= +krb5-libs
  TITLE+= (with GSSAPI support)
  VARIANT:=with-gssapi
  DEFAULT_VARIANT:=
  CONFLICTS:=
  PROVIDES:=openssh-client
  ALTERNATIVES:=\
    200:/usr/bin/ssh:/usr/libexec/ssh-openssh-gssapi \
    200:/usr/bin/scp:/usr/libexec/scp-openssh-gssapi
endef

define Package/openssh-client-gssapi/description
  OpenSSH client (with GSSAPI support).
endef

define Package/openssh-client-gssapi/conffiles
$(Package/openssh-client/conffiles)
endef

define Package/openssh-client-utils
  $(call Package/openssh/Default)
  DEPENDS+= +libopenssl +zlib +openssh-client +openssh-keygen
  TITLE+= client utilities
endef

define Package/openssh-client-utils/description
  OpenSSH client utilities.
endef

define Package/openssh-keygen
  $(call Package/openssh/Default)
  DEPENDS+= +libopenssl +zlib
  TITLE+= keygen
  ALTERNATIVES:=200:/usr/bin/ssh-keygen:/usr/libexec/ssh-keygen-openssh
endef

define Package/openssh-keygen/description
  OpenSSH keygen.
endef

define Package/openssh-server
  $(call Package/openssh/Default)
  DEPENDS+= +USE_GLIBC:libcrypt-compat +libopenssl +zlib +openssh-keygen
  TITLE+= server
  USERID:=sshd=22:sshd=22
  VARIANT:=without-pam
  DEFAULT_VARIANT:=1
  CONFLICTS:=openssh-server-gssapi openssh-server-pam-gssapi
endef

define Package/openssh-server/description
  OpenSSH server.
endef

define Package/openssh-server/conffiles
/etc/ssh/sshd_config
/etc/ssh/sshd_config.d/
/etc/ssh/ssh_host_ed25519_key
/etc/ssh/ssh_host_ed25519_key.pub
/etc/ssh/ssh_host_mldsa44_ed25519_key
/etc/ssh/ssh_host_mldsa44_ed25519_key.pub
/etc/ssh/ssh_host_rsa_key
/etc/ssh/ssh_host_rsa_key.pub
/root/.ssh/authorized_keys
endef

define Package/openssh-server-pam
  $(call Package/openssh/Default)
  DEPENDS+= +USE_GLIBC:libcrypt-compat +libopenssl +zlib +libpthread +openssh-keygen +libpam
  TITLE+= server (with PAM support)
  VARIANT:=with-pam
  DEFAULT_VARIANT:=1
  CONFLICTS:=openssh-server openssh-server-gssapi openssh-server-pam-gssapi
  USERID:=sshd=22:sshd=22
endef

define Package/openssh-server-pam/description
  OpenSSH server (with PAM support).
endef

define Package/openssh-server-pam/conffiles
/etc/pam.d/sshd
/etc/security/access-sshd-local.conf
$(Package/openssh-server/conffiles)
endef

define Package/openssh-server-gssapi
  $(call Package/openssh-server)
  DEPENDS+= +krb5-libs +libcomerr
  TITLE+= (with GSSAPI support)
  VARIANT:=with-gssapi
  DEFAULT_VARIANT:=
  CONFLICTS:=openssh-server-pam-gssapi
  PROVIDES:=openssh-server
  ALTERNATIVES:=200:/usr/sbin/sshd:/usr/libexec/sshd-with-gssapi
endef

define Package/openssh-server-gssapi/description
  OpenSSH server (with GSSAPI support).
endef

define Package/openssh-server-gssapi/conffiles
$(Package/openssh-server/conffiles)
/root/.k5login
endef

define Package/openssh-server-pam-gssapi
  $(call Package/openssh-server-pam)
  DEPENDS+= +krb5-libs +libcomerr
  TITLE:=OpenSSH server (with PAM and GSSAPI support)
  VARIANT:=with-pam-gssapi
  DEFAULT_VARIANT:=
  CONFLICTS:=
  PROVIDES:=openssh-server-pam
  ALTERNATIVES:=200:/usr/sbin/sshd:/usr/libexec/sshd-with-pam-gssapi
endef

define Package/openssh-server-pam-gssapi/description
  OpenSSH server (with PAM and GSSAPI support).
endef

define Package/openssh-server-pam-gssapi/conffiles
$(Package/openssh-server-pam/conffiles)
/root/.k5login
endef

define Package/openssh-sftp-client
  $(call Package/openssh/Default)
  TITLE+= SFTP client
endef

define Package/openssh-sftp-client/description
  OpenSSH SFTP client.
endef

define Package/openssh-sftp-server
  $(call Package/openssh/Default)
  TITLE+= SFTP server
endef

define Package/openssh-sftp-server/description
  OpenSSH SFTP server.
endef

define Package/openssh-sftp-avahi-service
  $(call Package/openssh/Default)
  TITLE+= (SFTP Avahi service)
  DEPENDS:=+openssh-sftp-server +avahi-daemon
endef

define Package/openssh-sftp-avahi-service/description
  This package contains the service definition for announcing
  SFTP support via mDNS/DNS-SD.
endef

define Package/openssh-sftp-avahi-service/conffiles
/etc/avahi/services/sftp-ssh.service
endef

define Package/openssh-sk-helper
  $(call Package/openssh/Default)
  DEPENDS+= +libopenssl +zlib +PACKAGE_openssh-sk-helper:libfido2
  TITLE+= helper for FIDO U2F and FIDO2 hardware token support
endef

define Package/openssh-sk-helper/description
  OpenSSH helper that can be used by openssh-client, openssh-sftp-client,
  and openssh-keygen to access `ecdsa_sk` and `ed25519_sk keys
  provided by a FIDO U2F or FIDO2 hardware token over USB.
endef

NATIVE_CONFIGURE_ARGS += \
	--sysconfdir=/etc/ssh \
	--libexecdir=/usr/lib \
	--with-privsep-user=sshd \
	--with-privsep-path=/var/empty \
	--disable-strip \
	--disable-etc-default-login \
	--disable-lastlog \
	--disable-utmp \
	--disable-utmpx \
	--disable-wtmp \
	--disable-wtmpx \
	--without-bsd-auth \
	--with-stackprotect \
	--with-ssl-engine \
	$(if $(and $(filter with-pam,$(BUILD_VARIANT)),$(CONFIG_PACKAGE_openssh-sk-helper)),--with,--without)-security-key-builtin \
	--with-cflags-after=-fzero-call-used-regs=skip

ifneq ($(filter with-pam with-pam-gssapi,$(BUILD_VARIANT)),)
NATIVE_CONFIGURE_ARGS += --with-pam
NATIVE_EXTRA_LDFLAGS += -lpthread
else
NATIVE_CONFIGURE_ARGS += --without-pam
endif

# Kerberos-linked executables have distinct paths in the native ELF inventory.
OPENSSH_GSSAPI_SUFFIX := $(if $(filter %-gssapi,$(BUILD_VARIANT)),-$(BUILD_VARIANT))
OPENSSH_SSHD_PATH := $(if $(OPENSSH_GSSAPI_SUFFIX),/usr/libexec/sshd$(OPENSSH_GSSAPI_SUFFIX),/usr/sbin/sshd)
OPENSSH_SSHD_HELPERS := sshd-auth$(OPENSSH_GSSAPI_SUFFIX) sshd-session$(OPENSSH_GSSAPI_SUFFIX)

ifneq ($(OPENSSH_GSSAPI_SUFFIX),)
NATIVE_CONFIGURE_ARGS += --with-kerberos5=/usr
NATIVE_MAKE_FLAGS += \
	SSHD_AUTH=/usr/lib/sshd-auth$(OPENSSH_GSSAPI_SUFFIX) \
	SSHD_SESSION=/usr/lib/sshd-session$(OPENSSH_GSSAPI_SUFFIX)
else
NATIVE_CONFIGURE_ARGS += --without-kerberos5
endif

NATIVE_MAKE_INSTALL_FLAGS += STRIP_OPT= $(NATIVE_MAKE_FLAGS)

define Build/Install
	$(call Build/Install/Default,install-nokeys)
endef

define Package/openssh-moduli/install
	install -d -m0755 $(1)/etc/ssh
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/etc/ssh/moduli $(1)/etc/ssh/
endef

define Package/openssh-client/install
	install -d -m0755 $(1)/etc/ssh $(1)/etc/ssh/ssh_config.d
	$(CP) $(PKG_INSTALL_DIR)/etc/ssh/ssh_config $(1)/etc/ssh/
	$(INSTALL_DIR) $(1)/usr/libexec
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/ssh $(1)/usr/libexec/ssh-openssh$(2)
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/scp $(1)/usr/libexec/scp-openssh$(2)
endef

define Package/openssh-client-gssapi/install
	$(call Package/openssh-client/install,$(1),-gssapi)
	$(INSTALL_DATA) ./files/ssh_config-gssapi.conf $(1)/etc/ssh/ssh_config.d/50-gssapi.conf
endef

define Package/openssh-client-utils/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(foreach bin,add agent keyscan keysign,$(PKG_BUILD_DIR)/ssh-$(bin)) $(1)/usr/bin/
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/contrib/ssh-copy-id $(1)/usr/bin/
endef

define Package/openssh-keygen/install
	$(INSTALL_DIR) $(1)/usr/libexec
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/ssh-keygen $(1)/usr/libexec/ssh-keygen-openssh
endef

define Package/openssh-sk-helper/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/lib/ssh-sk-helper $(1)/usr/lib/
endef

define Package/openssh-server/install-systemd
	$(INSTALL_DIR) $(1)/usr/lib/systemd/system $(1)/usr/libexec
	$(INSTALL_DATA) ./files/sshd.service $(1)/usr/lib/systemd/system/
	$(INSTALL_BIN) ./files/sshd-prepare ./files/sshd-systemd $(1)/usr/libexec/
endef

define Package/openssh-server/install
	install -d -m0755 $(1)/etc/ssh $(1)/etc/ssh/sshd_config.d
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/etc/ssh/sshd_config $(1)/etc/ssh/
	sed -r -i 's,^#(HostKey /etc/ssh/ssh_host_(rsa|ed25519|mldsa44_ed25519)_key)$$$$,\1,' $(1)/etc/ssh/sshd_config
	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./files/$(if $(CONFIG_OPENWRT_SYSTEMD),sshd-native.init,sshd.init) $(1)/etc/init.d/sshd
	$(INSTALL_DIR) $(1)/lib/preinit
	$(INSTALL_BIN) ./files/sshd.failsafe $(1)/lib/preinit/99_10_failsafe_sshd
	$(INSTALL_DIR) $(1)$(dir $(OPENSSH_SSHD_PATH)) $(1)/usr/lib
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/sbin/sshd $(1)$(OPENSSH_SSHD_PATH)
	$(INSTALL_BIN) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/,$(OPENSSH_SSHD_HELPERS)) $(1)/usr/lib/
	$(if $(CONFIG_OPENWRT_SYSTEMD),$(call Package/openssh-server/install-systemd,$(1)))
endef

define Package/openssh-server/postinst
#!/bin/sh
if [ -x "$${IPKG_INSTROOT}/usr/libexec/sshd-systemd" ]; then
	"$${IPKG_INSTROOT}/usr/libexec/sshd-systemd" postinst
fi
endef

define Package/openssh-server/prerm
#!/bin/sh
if [ -x "$${IPKG_INSTROOT}/usr/libexec/sshd-systemd" ]; then
	"$${IPKG_INSTROOT}/usr/libexec/sshd-systemd" prerm
fi
endef

Package/openssh-server-pam/postinst = $(Package/openssh-server/postinst)
Package/openssh-server-pam/prerm = $(Package/openssh-server/prerm)
Package/openssh-server-gssapi/postinst = $(Package/openssh-server/postinst)
Package/openssh-server-gssapi/prerm = $(Package/openssh-server/prerm)
Package/openssh-server-pam-gssapi/postinst = $(Package/openssh-server/postinst)
Package/openssh-server-pam-gssapi/prerm = $(Package/openssh-server/prerm)

define Package/openssh-server-pam/install
	$(call Package/openssh-server/install,$(1))
	$(INSTALL_DATA) ./files/sshd_config-pam.conf $(1)/etc/ssh/sshd_config.d/50-pam.conf
	$(INSTALL_DIR) $(1)/etc/pam.d
	$(INSTALL_DATA) ./files/sshd.pam $(1)/etc/pam.d/sshd
	$(if $(CONFIG_OPENWRT_SYSTEMD),$(SED) '/^session.*include.*common-session/a session optional pam_systemd.so' $(1)/etc/pam.d/sshd)
	$(INSTALL_DIR) $(1)/etc/security
	$(INSTALL_DATA) ./files/sshd.pam-access $(1)/etc/security/access-sshd-local.conf
endef

Package/openssh-server-gssapi/install=$(Package/openssh-server/install)

Package/openssh-server-pam-gssapi/install=$(Package/openssh-server-pam/install)

define Package/openssh-sftp-client/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/sftp $(1)/usr/bin/
endef

define Package/openssh-sftp-server/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/sftp-server $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/libexec
	ln -sf ../lib/sftp-server $(1)/usr/libexec/sftp-server
endef

define Package/openssh-sftp-avahi-service/install
	$(INSTALL_DIR) $(1)/etc/avahi/services
	$(INSTALL_DATA) ./files/sftp-ssh.service $(1)/etc/avahi/services/
endef

$(eval $(call BuildPackage,openssh-client))
$(eval $(call BuildPackage,openssh-client-gssapi))
$(eval $(call BuildPackage,openssh-moduli))
$(eval $(call BuildPackage,openssh-client-utils))
$(eval $(call BuildPackage,openssh-keygen))
$(eval $(call BuildPackage,openssh-sk-helper))
$(eval $(call BuildPackage,openssh-server))
$(eval $(call BuildPackage,openssh-server-pam))
$(eval $(call BuildPackage,openssh-server-gssapi))
$(eval $(call BuildPackage,openssh-server-pam-gssapi))
$(eval $(call BuildPackage,openssh-sftp-client))
$(eval $(call BuildPackage,openssh-sftp-server))
$(eval $(call BuildPackage,openssh-sftp-avahi-service))
