# Based partially on (wongsyrone/hbl0307106015) versions
include $(TOPDIR)/rules.mk

PKG_NAME:=samba
PKG_VERSION:=4.24.5
PKG_RELEASE:=4

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:= \
		https://ftp.gwdg.de/pub/samba/stable/ \
		https://ftp.riken.jp/net/samba/samba/stable/ \
		https://www.nic.funet.fi/index/samba/pub/samba/stable/ \
		https://download.samba.org/pub/samba/stable/
PKG_HASH:=6d5d7ee82f5ce9da4135086c9b184e47a58b4b023565f58abbb1f8c8a922306b

PKG_BUILD_FLAGS:=gc-sections

PKG_LICENSE:=GPL-3.0-only
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:samba:samba

NATIVE_DEV_DEPENDS:=libcap-dev libgnutls-dev libopenssl-dev libpopt-dev \
	libreadline-dev libtasn1-dev libtirpc-dev util-linux-dev zlib-dev libcrypt-compat-dev \
	KERNEL_IO_URING:liburing-dev PACKAGE_icu:icu-dev \
	SAMBA4_SERVER_AVAHI:avahi-dev SAMBA4_SERVER_AD_DC:python3-dev \
	SAMBA4_SERVER_AD_DC:libarchive-dev SAMBA4_SERVER_AD_DC:libopenldap-dev
NATIVE_TOOL_DEPENDS:=python3 perl perl-parse-yapp rpcsvc-proto
NATIVE_EXTRA_CFLAGS:=-fPIC -std=gnu17
NATIVE_EXTRA_LDFLAGS:=-Wl,--as-needed
NATIVE_EXTRA_ENV:=PYTHONHASHSEED=1 WAF_NO_PREFORK=1 XSLTPROC=false

PKG_CONFIG_DEPENDS:= \
	CONFIG_OPENWRT_SYSTEMD \
	CONFIG_SAMBA4_SERVER_NETBIOS \
	CONFIG_SAMBA4_SERVER_AVAHI \
	CONFIG_SAMBA4_SERVER_QUOTAS \
	CONFIG_SAMBA4_SERVER_VFS \
	CONFIG_SAMBA4_SERVER_VFSX \
	CONFIG_SAMBA4_SERVER_AD_DC \
	CONFIG_NATIVE_AMD64_KERNEL \
	CONFIG_PACKAGE_kmod-fs-btrfs \
	CONFIG_PACKAGE_kmod-fs-xfs \
	CONFIG_KERNEL_IO_URING

PYTHON3_PKG_BUILD:=0

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/kernel.mk
include $(INCLUDE_DIR)/version.mk
include ../../lang/python/python3-package.mk
include ../../lang/perl/perlver.mk

define Package/samba4/Default
  SECTION:=net
  CATEGORY:=Network
  TITLE:=Samba $(PKG_VERSION)
  URL:=https://www.samba.org/
endef

define Package/samba4/Default/description
  The Samba software suite is a collection of programs that implements the
  SMB/CIFS protocol for UNIX systems, allowing you to serve files and printers.

  Samba 4 implements up-to protocol version SMB v3.1.1 (Win10), supports mDNS via AVAHI and a AD-DC setup via krb5.
  NOTE: No cluster and printer support.
endef

define Package/samba4-libs
  $(call Package/samba4/Default)
  TITLE+= libs
  DEPENDS:= \
	+(arm||armeb||mips||mipsel||powerpc):libatomic \
	+libcap \
	+libgnutls \
	+libopenssl \
	+libpopt \
	+libreadline \
	+libtasn1 \
	+libtirpc \
	+libuuid \
	+zlib \
	+KERNEL_IO_URING:liburing \
	+PACKAGE_icu:icu \
	+PACKAGE_libpam:libpam \
	+SAMBA4_SERVER_AD_DC:acl \
	+(SAMBA4_SERVER_AD_DC||SAMBA4_SERVER_VFS):attr \
	+SAMBA4_SERVER_AD_DC:jansson \
	+SAMBA4_SERVER_AD_DC:libarchive \
	+SAMBA4_SERVER_AVAHI:libavahi-client \
	+SAMBA4_SERVER_AD_DC:libopenldap \
	+SAMBA4_SERVER_AD_DC:python3-cryptodome \
	+SAMBA4_SERVER_AD_DC:python3-dns \
	+SAMBA4_SERVER_AD_DC:python3-markdown \
	+USE_GLIBC:libcrypt-compat
endef

define Package/samba4-server
  $(call Package/samba4/Default)
  TITLE+= server
  DEPENDS:= +samba4-libs
  CONFLICTS:=samba36-server
endef

define Package/samba4-server/description
  installs: smbd (nmbd) smbpasswd pdbedit testparm (nmblookup) (smbcacls sharesec)
            (samba samba-tool ntlm_auth samba-gpupdate samba_dnsupdate samba_kcc samba_spnupdate samba_upgradedns samba_downgrade_db)

  This provides the basic fileserver service and is the minimum needed to serve file shares.
  HINT: https://fitzcarraldoblog.wordpress.com/2016/10/17/a-correct-method-of-configuring-samba-for-browsing-smb-shares-in-a-home-network/
endef

define Package/samba4-server/config
  source "$(SOURCE)/Config.in"
endef

define Package/samba4-client
  $(call Package/samba4/Default)
  TITLE+= client
  DEPENDS:= +samba4-libs
endef

define Package/samba4-client/description
  installs: cifsdd smbclient smbget

  The smbclient program implements a simple ftp-like client for accessing SMB shares
endef

define Package/samba4-admin
  $(call Package/samba4/Default)
  TITLE+= admin tools
  DEPENDS:=+samba4-libs +tdb
endef

define Package/samba4-admin/description
  installs: net smbcontrol profiles rpcclient dbwrap_tool eventlogadm
            ldbadd ldbdel ldbedit ldbmodify ldbrename ldbsearch

  Administration tools collection
endef

define Package/samba4-utils
  $(call Package/samba4/Default)
  TITLE+= utils
  DEPENDS:= +samba4-libs
endef

define Package/samba4-utils/description
  installs: smbstatus smbtree mvxattr smbtar (smbcquotas)

  Utilities collection
endef

SAMBA_CONFIGURE_ARGS := \
	--prefix=/usr --libdir=/usr/lib --sysconfdir=/etc --localstatedir=/var \
	--disable-cephfs --disable-cups --disable-fault-handling --disable-glusterfs \
	--disable-iprint --disable-spotlight --enable-fhs \
	--with-lockdir=/var/lock --with-logfilebase=/var/log --with-piddir=/var/run \
	--with-privatedir=/etc/samba --without-automount --without-dmapi --without-fam \
	--without-gettext --without-gpgme --without-iconv --without-kernel-keyring \
	--without-lttng --without-pam --without-regedit --without-systemd --without-utmp

# features
ifeq ($(CONFIG_SAMBA4_SERVER_QUOTAS),y)
	SAMBA_CONFIGURE_ARGS += --with-quotas
else
	SAMBA_CONFIGURE_ARGS += --without-quotas
endif
ifeq ($(CONFIG_SAMBA4_SERVER_AVAHI),y)
	SAMBA_CONFIGURE_ARGS += --enable-avahi
else
	SAMBA_CONFIGURE_ARGS += --disable-avahi
endif

ifeq ($(CONFIG_SAMBA4_SERVER_AD_DC),y)
	SAMBA_CONFIGURE_ARGS += \
		--with-acl-support \
		--without-ldb-lmdb \
		--without-winbind
else
	SAMBA_CONFIGURE_ARGS += \
		--disable-python \
		--nopyc \
		--nopyo \
		--without-acl-support \
		--without-ads \
		--without-ad-dc \
		--without-json \
		--without-ldap \
		--without-ldb-lmdb \
		--without-libarchive \
		--without-winbind
endif

SAMBA4_PDB_MODULES :=pdb_smbpasswd,pdb_tdbsam,
SAMBA4_AUTH_MODULES :=auth_builtin,auth_sam,auth_unix,
SAMBA4_VFS_MODULES :=vfs_default,
SAMBA4_VFS_MODULES_SHARED :=auth_script,
# always build if kernel supports io_uring
ifdef CONFIG_KERNEL_IO_URING
	SAMBA4_VFS_MODULES_SHARED :=$(SAMBA4_VFS_MODULES_SHARED)vfs_io_uring,
endif
ifeq ($(CONFIG_SAMBA4_SERVER_VFS),y)
	SAMBA4_VFS_MODULES_SHARED :=$(SAMBA4_VFS_MODULES_SHARED)vfs_fruit,vfs_shadow_copy2,vfs_recycle,vfs_fake_perms,vfs_readonly,vfs_cap,vfs_offline,vfs_crossrename,vfs_catia,vfs_streams_xattr,vfs_xattr_tdb,vfs_widelinks,
ifeq ($(CONFIG_SAMBA4_SERVER_QUOTAS),y)
	SAMBA4_VFS_MODULES_SHARED :=$(SAMBA4_VFS_MODULES_SHARED)vfs_default_quota,
endif
ifneq ($(CONFIG_NATIVE_AMD64_KERNEL)$(CONFIG_PACKAGE_kmod-fs-btrfs),)
	SAMBA4_VFS_MODULES_SHARED :=$(SAMBA4_VFS_MODULES_SHARED)vfs_btrfs,
endif
endif
ifeq ($(CONFIG_SAMBA4_SERVER_VFSX),y)
	SAMBA4_VFS_MODULES_SHARED :=$(SAMBA4_VFS_MODULES_SHARED)vfs_virusfilter,vfs_shell_snap,vfs_commit,vfs_worm,vfs_netatalk,vfs_dirsort,vfs_fileid,
ifneq ($(CONFIG_NATIVE_AMD64_KERNEL)$(CONFIG_PACKAGE_kmod-fs-xfs),)
	SAMBA4_VFS_MODULES_SHARED :=$(SAMBA4_VFS_MODULES_SHARED)vfs_linux_xfs_sgid,
endif
endif
ifeq ($(CONFIG_SAMBA4_SERVER_AD_DC),y)
	SAMBA4_PDB_MODULES :=$(SAMBA4_PDB_MODULES)pdb_samba_dsdb,pdb_ldapsam,
	SAMBA4_AUTH_MODULES :=$(SAMBA4_AUTH_MODULES)auth_samba4,
	SAMBA4_VFS_MODULES :=$(SAMBA4_VFS_MODULES)vfs_posixacl,
	SAMBA4_VFS_MODULES_SHARED :=$(SAMBA4_VFS_MODULES_SHARED)vfs_audit,vfs_extd_audit,vfs_full_audit,vfs_acl_xattr,vfs_acl_tdb,
	# vfs_zfsacl needs https://github.com/zfsonlinux/zfs/tree/master/include/sys/zfs_acl.h
	# vfs_nfs4acl_xattr needs https://github.com/notriddle/libdrpc/blob/master/rpc/xdr.h
endif

SAMBA4_MODULES :=${SAMBA4_VFS_MODULES}${SAMBA4_AUTH_MODULES}${SAMBA4_PDB_MODULES}
SAMBA4_MODULES_SHARDED :=${SAMBA4_VFS_MODULES_SHARED}

SAMBA_CONFIGURE_ARGS += \
		--with-static-modules=$(SAMBA4_MODULES)!DEFAULT,!FORCED \
		--with-shared-modules=$(SAMBA4_MODULES_SHARDED)!DEFAULT,!FORCED


# lib bundling
PY_VER:=$(PYTHON3_VERSION_MAJOR)$(PYTHON3_VERSION_MINOR)
# NOTE: bundle + make private, we want to avoid version configuration (build, link) conflicts
SYSTEM_PRIVATE_BUNDLED_LIBS:=talloc,tevent,tevent-util,texpect,tdb,ldb,tdr,cmocka,replace,com_err
SYSTEM_BUNDLED_LIBS:=
PYTHON_BUNDLED_LIBS:=pytalloc-util.cpython-$(PY_VER),pyldb-util.cpython-$(PY_VER)
# CONFIGURE_ARGS += --builtin-libraries=talloc,tevent,tevent-util,texpect,tdb,ldb,tdr,cmocka,com_err
ifdef CONFIG_KERNEL_IO_URING
	SYSTEM_BUNDLED_LIBS:=,uring
endif
ifeq ($(CONFIG_SAMBA4_SERVER_AD_DC),y)
	SAMBA_CONFIGURE_ARGS += --bundled-libraries=$(SYSTEM_PRIVATE_BUNDLED_LIBS)$(SYSTEM_BUNDLED_LIBS),$(PYTHON_BUNDLED_LIBS)
else
	SAMBA_CONFIGURE_ARGS += --bundled-libraries=$(SYSTEM_PRIVATE_BUNDLED_LIBS)$(SYSTEM_BUNDLED_LIBS)
endif
SAMBA_CONFIGURE_ARGS += --private-libraries=$(SYSTEM_PRIVATE_BUNDLED_LIBS)

define Build/Prepare
	$(Build/Prepare/Default)
ifeq ($(CONFIG_SAMBA4_SERVER_AD_DC),)
	# un-bundle dnspython
	$(SED) '/"dns.resolver":/d' $(PKG_BUILD_DIR)/third_party/wscript
	# unbundle iso8601
	$(SED) '/"iso8601":/d' $(PKG_BUILD_DIR)/third_party/wscript
endif
ifeq ($(CONFIG_HOST_OS_MACOS),y)
	$(SED) "/^VERSION=/i sys.platform='linux'" $(PKG_BUILD_DIR)/buildtools/bin/waf
endif
endef

define Build/Configure
	$(NATIVE_PKG_RUN) -- ./buildtools/bin/waf configure $(SAMBA_CONFIGURE_ARGS)
endef

define Build/Compile
	$(NATIVE_PKG_RUN) -- ./buildtools/bin/waf install --jobs=$(NATIVE_PKG_JOBS) --destdir=/work/destdir
endef

define Build/Install
endef

define Package/samba4-dev
  $(call Package/samba4/Default)
  TITLE+= libsmbclient development files
  DEPENDS:=+samba4-libs
endef

define Package/samba4-dev/install
	$(INSTALL_DIR) $(1)/usr/include/samba-4.0 $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/include/samba-4.0/libsmbclient.h $(1)/usr/include/samba-4.0/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libsmbclient.so $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/smbclient.pc $(1)/usr/lib/pkgconfig/
	$(SED) 's|-Wl,-rpath,/usr/lib ||g' $(1)/usr/lib/pkgconfig/smbclient.pc
endef

define Package/samba4-libs/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/*.so.* $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/samba $(1)/usr/lib/
	$(if $(filter --without-winbind,$(SAMBA_CONFIGURE_ARGS)),rm -f $(1)/usr/lib/samba/libidmap-private-samba.so)
endef

define Package/samba4-client/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/{cifsdd,smbclient,smbget} $(1)/usr/bin/
endef

define Package/samba4-admin/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/{net,smbcontrol,profiles,rpcclient,dbwrap_tool} $(1)/usr/bin/
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/{ldbadd,ldbdel,ldbedit,ldbmodify,ldbrename,ldbsearch} $(1)/usr/bin/
	$(INSTALL_DIR) $(1)/usr/sbin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/sbin/eventlogadm $(1)/usr/sbin/
endef

define Package/samba4-utils/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/{smbstatus,smbtree,mvxattr,smbtar} $(1)/usr/bin/
ifeq ($(CONFIG_SAMBA4_SERVER_QUOTAS),y)
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/smbcquotas $(1)/usr/bin/
endif
endef

define Package/samba4-server/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/{smbpasswd,pdbedit,testparm} $(1)/usr/bin/
	$(INSTALL_DIR) $(1)/usr/sbin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/sbin/smbd $(1)/usr/sbin/
	$(INSTALL_DIR) $(1)/usr/libexec/samba
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/libexec/samba/samba-dcerpcd \
		$(PKG_INSTALL_DIR)/usr/libexec/samba/rpcd_* $(1)/usr/libexec/samba/
ifeq ($(CONFIG_SAMBA4_SERVER_NETBIOS),y)
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/sbin/nmbd $(1)/usr/sbin/
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/nmblookup $(1)/usr/bin/
endif
ifeq ($(CONFIG_SAMBA4_SERVER_AD_DC),y)
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/$(PYTHON3) $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/share/
	$(CP) $(PKG_INSTALL_DIR)/usr/share/samba $(1)/usr/share/
	# fix wrong hardcoded python3 location
	$(SED) '1s,^#!/.*python3.*,#!/usr/bin/python3,' $(PKG_INSTALL_DIR)/usr/bin/samba-tool
	$(SED) '1s,^#!/.*python3.*,#!/usr/bin/python3,' $(PKG_INSTALL_DIR)/usr/sbin/{samba-gpupdate,samba_dnsupdate,samba_kcc,samba_spnupdate,samba_upgradedns,samba_downgrade_db}
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/{samba-tool,ntlm_auth,oLschema2ldif} $(1)/usr/bin/
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/{sharesec,smbcacls} $(1)/usr/bin/
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/sbin/{samba,samba-gpupdate,samba_dnsupdate,samba_kcc,samba_spnupdate,samba_upgradedns,samba_downgrade_db} $(1)/usr/sbin/
endif
	$(INSTALL_DIR) $(1)/etc/config $(1)/etc/samba $(1)/etc/init.d
	$(INSTALL_CONF) ./files/samba.config $(1)/etc/config/samba4
	$(INSTALL_DATA) ./files/smb.conf.template $(1)/etc/samba
	$(INSTALL_BIN) ./files/$(if $(CONFIG_OPENWRT_SYSTEMD),samba4-native.init,samba.init) $(1)/etc/init.d/samba4
	$(INSTALL_DIR) $(1)/usr/libexec
	$(INSTALL_DATA) ./files/samba-config.sh $(1)/usr/libexec/samba4-config.sh
	$(if $(CONFIG_OPENWRT_SYSTEMD),$(call Package/samba4-server/install-systemd,$(1)))
endef

define Package/samba4-server/install-systemd
	$(INSTALL_DIR) $(1)/usr/lib/systemd/system $(1)/usr/libexec $(1)/etc/hotplug.d/iface
	$(INSTALL_DATA) ./files/*.service ./files/*.path ./files/nas.slice $(1)/usr/lib/systemd/system/
	$(INSTALL_BIN) ./files/samba4-systemd ./files/samba4-package $(1)/usr/libexec/
	$(INSTALL_DATA) ./files/samba4.hotplug $(1)/etc/hotplug.d/iface/60-samba4
endef

define Package/samba4-server/postinst
#!/bin/sh
[ ! -x "$${IPKG_INSTROOT}/usr/libexec/samba4-package" ] || "$${IPKG_INSTROOT}/usr/libexec/samba4-package" postinst
endef

define Package/samba4-server/prerm
#!/bin/sh
[ ! -x "$${IPKG_INSTROOT}/usr/libexec/samba4-package" ] || "$${IPKG_INSTROOT}/usr/libexec/samba4-package" prerm
endef

define Package/samba4-server/conffiles
/etc/config/samba4
/etc/samba/smb.conf.template
/etc/samba/smb.conf
/etc/samba/smbpasswd
/etc/samba/secrets.tdb
/etc/samba/passdb.tdb
/etc/samba/lmhosts
/etc/nsswitch.conf
/etc/krb5.conf
endef

$(eval $(call BuildPackage,samba4-libs))
$(eval $(call BuildPackage,samba4-server))
$(eval $(call BuildPackage,samba4-client))
$(eval $(call BuildPackage,samba4-admin))
$(eval $(call BuildPackage,samba4-utils))

$(eval $(call BuildPackage,samba4-dev))
