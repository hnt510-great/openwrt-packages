#
# Copyright (C) 2007-2020 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=curl
PKG_VERSION:=8.24.0
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=https://github.com/curl/curl/releases/download/curl-$(subst .,_,$(PKG_VERSION))/ \
	https://curl.se/download/
PKG_HASH:=fc2186817a3966cc99567da5d7284bcd5ed0538d654a634f666ebeeeebe4b174

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:haxx:libcurl
PKG_ABI_VERSION:=4

ifneq ($(BUILD_VARIANT),gnutls)
PKG_FIXUP:=autoreconf
endif
PKG_INSTALL:=1
PKG_BUILD_PARALLEL:=1

PKG_CONFIG_DEPENDS:= \
  CONFIG_IPV6 \
  \
  CONFIG_LIBCURL_WOLFSSL \
  CONFIG_LIBCURL_GNUTLS \
  CONFIG_LIBCURL_OPENSSL \
  CONFIG_LIBCURL_MBEDTLS \
  CONFIG_LIBCURL_NOSSL \
  \
  CONFIG_LIBCURL_LIBIDN2 \
  CONFIG_LIBCURL_SSH2 \
  CONFIG_LIBCURL_ZLIB \
  CONFIG_LIBCURL_ZSTD \
  \
  CONFIG_LIBCURL_DICT \
  CONFIG_LIBCURL_FILE \
  CONFIG_LIBCURL_FTP \
  CONFIG_LIBCURL_GOPHER \
  CONFIG_LIBCURL_HTTP \
  CONFIG_LIBCURL_WEBSOCKETS \
  CONFIG_LIBCURL_IMAP \
  CONFIG_LIBCURL_LDAP \
  CONFIG_LIBCURL_LDAPS \
  CONFIG_LIBCURL_POP3 \
  CONFIG_LIBCURL_RTSP \
  CONFIG_LIBCURL_NO_RTSP \
  CONFIG_LIBCURL_SMTP \
  CONFIG_LIBCURL_TELNET \
  CONFIG_LIBCURL_TFTP \
  CONFIG_LIBCURL_HTTP2 \
  CONFIG_LIBCURL_HTTP3 \
  \
  CONFIG_LIBCURL_COOKIES \
  CONFIG_LIBCURL_CRYPTO_AUTH \
  CONFIG_LIBCURL_HTTP_AUTH \
  CONFIG_LIBCURL_KERBEROS_AUTH \
  CONFIG_LIBCURL_LIBCURL_OPTION \
  CONFIG_LIBCURL_PROXY \
  CONFIG_LIBCURL_THREADED_RESOLVER \
  CONFIG_LIBCURL_UNIX_SOCKETS \
  CONFIG_LIBCURL_VERBOSE \
  $(if $(CONFIG_LIBCURL_OPENSSL), \
	CONFIG_OPENSSL_ENGINE \
	CONFIG_OPENSSL_WITH_COMPRESSION \
	CONFIG_OPENSSL_WITH_NPN)

include $(INCLUDE_DIR)/package.mk

NATIVE_TOOL_DEPENDS:=autoconf automake libtool pkgconf
NATIVE_DEV_DEPENDS/default:= \
	LIBCURL_OPENSSL:libopenssl-dev \
	LIBCURL_ZLIB:zlib-dev \
	LIBCURL_ZSTD:libzstd-dev \
	LIBCURL_HTTP2:libnghttp2-dev \
	LIBCURL_WOLFSSL:libwolfssl-dev LIBCURL_MBEDTLS:libmbedtls-dev \
	LIBCURL_GNUTLS:libgnutls-dev LIBCURL_LIBIDN2:libidn2-dev \
	LIBCURL_SSH2:libssh2-dev LIBCURL_LDAP:libopenldap-dev \
	LIBCURL_HTTP3:libnghttp3-dev LIBCURL_HTTP3:libngtcp2-dev \
	LIBCURL_KERBEROS_AUTH:krb5-dev
NATIVE_DEV_DEPENDS/gnutls:=libgnutls-dev libnettle-dev libidn2-dev zlib-dev

define Package/curl/Default
  SECTION:=net
  CATEGORY:=Network
  URL:=https://curl.se/
  MAINTAINER:=
  TITLE:=A client-side URL transfer
endef

define Package/curl
  $(call Package/curl/Default)
  SUBMENU:=File Transfer
  DEPENDS:=+libcurl
  TITLE+= utility
  VARIANT:=default
endef

define Package/libcurl
  $(call Package/curl/Default)
  SECTION:=libs
  CATEGORY:=Libraries
  DEPENDS:= +LIBCURL_WOLFSSL:libwolfssl +LIBCURL_OPENSSL:libopenssl +LIBCURL_GNUTLS:libgnutls +LIBCURL_MBEDTLS:libmbedtls
  DEPENDS += +LIBCURL_ZLIB:zlib +LIBCURL_ZSTD:libzstd +LIBCURL_THREADED_RESOLVER:libpthread +LIBCURL_LDAP:libopenldap
  DEPENDS += +LIBCURL_LIBIDN2:libidn2 +LIBCURL_SSH2:libssh2 +LIBCURL_HTTP2:libnghttp2 +LIBCURL_HTTP3:libnghttp3 +LIBCURL_HTTP3:libngtcp2 +ca-bundle
  DEPENDS += +LIBCURL_KERBEROS_AUTH:krb5-libs
  TITLE+= library
  MENU:=1
  ABI_VERSION:=$(PKG_ABI_VERSION)
  VARIANT:=default
endef

define Package/libcurl/config
  source "$(SOURCE)/Config.in"
endef

define Package/libcurl-dev
  $(call Package/curl/Default)
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE+= development files
  CONFLICTS:=libcurl-gnutls-dev
  DEPENDS:=+libcurl $(addprefix +,$(NATIVE_DEV_DEPENDS/default))
  VARIANT:=default
endef

define Package/libcurl-gnutls
  $(call Package/curl/Default)
  SECTION:=libs
  CATEGORY:=Libraries
  DEPENDS:=+libgnutls +libnettle +libidn2 +zlib
  TITLE+= library (GnuTLS)
  ABI_VERSION:=$(PKG_ABI_VERSION)
  VARIANT:=gnutls
endef

define Package/libcurl-gnutls-dev
  $(call Package/curl/Default)
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE+= development files (GnuTLS)
  DEPENDS:=+libcurl-gnutls $(addprefix +,$(NATIVE_DEV_DEPENDS/gnutls))
  CONFLICTS:=libcurl-dev
  VARIANT:=gnutls
endef

ifeq ($(BUILD_VARIANT),gnutls)
include $(INCLUDE_DIR)/cmake.mk

# This separately installable ABI has fixed options. Use curl's output
# name at link time so the library itself carries the correct SONAME.
CMAKE_OPTIONS += \
	-DLIBCURL_OUTPUT_NAME=libcurl-gnutls \
	-DBUILD_SHARED_LIBS=ON -DBUILD_STATIC_LIBS=OFF -DBUILD_CURL_EXE=OFF \
	-DBUILD_LIBCURL_DOCS=OFF -DBUILD_MISC_DOCS=OFF -DENABLE_CURL_MANUAL=OFF \
	-DCURL_USE_GNUTLS=ON -DCURL_USE_OPENSSL=OFF -DCURL_USE_WOLFSSL=OFF \
	-DCURL_USE_MBEDTLS=OFF -DCURL_USE_GSSAPI=OFF -DCURL_USE_LIBSSH2=OFF \
	-DCURL_CA_PATH=/etc/ssl/certs/ -DCURL_CA_BUNDLE=none \
	-DUSE_LIBIDN2=ON -DCURL_USE_LIBPSL=OFF -DENABLE_ARES=OFF \
	-DCURL_ZLIB=ON -DCURL_BROTLI=OFF -DCURL_ZSTD=OFF \
	-DUSE_NGHTTP2=OFF -DUSE_NGTCP2=OFF \
	$(call cmake_bool,CONFIG_IPV6,ENABLE_IPV6) \
	$(foreach feature,LIBCURL_OPTION BASIC_AUTH BEARER_AUTH DIGEST_AUTH \
		KERBEROS_AUTH NEGOTIATE_AUTH AWS LDAP LDAPS MQTT RTSP DICT TELNET TFTP \
		POP3 IMAP SMTP GOPHER FILE FTP VERBOSE_STRINGS,-DCURL_DISABLE_$(feature)=ON)

define Package/libcurl-gnutls/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libcurl-gnutls.so.* $(1)/usr/lib/
endef

define Package/libcurl-gnutls-dev/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/curl-config $(1)/usr/bin/
	$(CP) $(PKG_INSTALL_DIR)/usr/include/curl $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libcurl-gnutls.so $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libcurl.pc $(1)/usr/lib/pkgconfig/libcurl-gnutls.pc
	# Both upstream templates use the literal linker option -lcurl.
	$(SED) 's/-lcurl\>/-lcurl-gnutls/g' $(1)/usr/bin/curl-config $(1)/usr/lib/pkgconfig/libcurl-gnutls.pc
endef

else

NATIVE_CONFIGURE_ARGS += \
	--disable-debug \
	--disable-docs \
	--disable-manual \
	--disable-ares \
	--disable-ipfs \
	--enable-shared \
	--disable-static \
	--without-nss \
	--without-librtmp \
	--without-ca-path \
	--without-libpsl \
	--with-ca-bundle=/etc/ssl/certs/ca-certificates.crt \
	\
	$(call autoconf_bool,CONFIG_IPV6,ipv6) \
	\
	$(if $(CONFIG_LIBCURL_WOLFSSL)$(CONFIG_LIBCURL_GNUTLS)$(CONFIG_LIBCURL_OPENSSL)$(CONFIG_LIBCURL_MBEDTLS),,--without-ssl) \
	$(if $(CONFIG_LIBCURL_WOLFSSL),--with-wolfssl,--without-wolfssl) \
	$(if $(CONFIG_LIBCURL_GNUTLS),--with-gnutls,--without-gnutls) \
	$(if $(CONFIG_LIBCURL_OPENSSL),--with-openssl,--without-openssl) \
	$(if $(CONFIG_LIBCURL_MBEDTLS),--with-mbedtls,--without-mbedtls) \
	\
	$(if $(CONFIG_LIBCURL_LIBIDN2),--with-libidn2,--without-libidn2) \
	$(if $(CONFIG_LIBCURL_SSH2),--with-libssh2,--without-libssh2) \
	$(if $(CONFIG_LIBCURL_ZLIB),--with-zlib,--without-zlib) \
	$(if $(CONFIG_LIBCURL_ZSTD),--with-zstd,--without-zstd) \
	$(if $(CONFIG_LIBCURL_HTTP2),--with-nghttp2,--without-nghttp2) \
	$(if $(CONFIG_LIBCURL_HTTP3),--with-nghttp3 --with-ngtcp2,--without-nghttp3 --without-ngtcp2) \
	$(if $(CONFIG_LIBCURL_KERBEROS_AUTH),--with-gssapi,--without-gssapi) \
	\
	$(call autoconf_bool,CONFIG_LIBCURL_DICT,dict) \
	$(call autoconf_bool,CONFIG_LIBCURL_FILE,file) \
	$(call autoconf_bool,CONFIG_LIBCURL_FTP,ftp) \
	$(call autoconf_bool,CONFIG_LIBCURL_GOPHER,gopher) \
	$(call autoconf_bool,CONFIG_LIBCURL_HTTP,http) \
	$(call autoconf_bool,CONFIG_LIBCURL_IMAP,imap) \
	$(call autoconf_bool,CONFIG_LIBCURL_LDAP,ldap) \
	$(call autoconf_bool,CONFIG_LIBCURL_LDAPS,ldaps) \
	$(call autoconf_bool,CONFIG_LIBCURL_POP3,pop3) \
	$(call autoconf_bool,CONFIG_LIBCURL_RTSP,rtsp) \
	$(call autoconf_bool,CONFIG_LIBCURL_SMTP,smtp) \
	$(call autoconf_bool,CONFIG_LIBCURL_TELNET,telnet) \
	$(call autoconf_bool,CONFIG_LIBCURL_TFTP,tftp) \
	$(call autoconf_bool,CONFIG_LIBCURL_WEBSOCKETS,websockets) \
	\
	$(call autoconf_bool,CONFIG_LIBCURL_COOKIES,cookies) \
	$(call autoconf_bool,CONFIG_LIBCURL_CRYPTO_AUTH,digest-auth) \
	$(call autoconf_bool,CONFIG_LIBCURL_CRYPTO_AUTH,aws) \
	$(call autoconf_bool,CONFIG_LIBCURL_KERBEROS_AUTH,kerberos-auth) \
	$(call autoconf_bool,CONFIG_LIBCURL_KERBEROS_AUTH,negotiate-auth) \
	$(call autoconf_bool,CONFIG_LIBCURL_HTTP_AUTH,http-auth) \
	$(call autoconf_bool,CONFIG_LIBCURL_LIBCURL_OPTION,libcurl-option) \
	$(call autoconf_bool,CONFIG_LIBCURL_PROXY,proxy) \
	$(call autoconf_bool,CONFIG_LIBCURL_THREADED_RESOLVER,threaded-resolver) \
	$(call autoconf_bool,CONFIG_LIBCURL_UNIX_SOCKETS,unix-sockets) \
	$(call autoconf_bool,CONFIG_LIBCURL_VERBOSE,verbose)

define Package/curl/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/curl $(1)/usr/bin/
endef

define Package/libcurl/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libcurl.so.* $(1)/usr/lib/
endef

define Package/libcurl-dev/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/curl-config $(1)/usr/bin/
	$(CP) $(PKG_INSTALL_DIR)/usr/include/curl $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libcurl.so $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libcurl.pc $(1)/usr/lib/pkgconfig/
endef

endif

$(eval $(call BuildPackage,libcurl))
$(eval $(call BuildPackage,curl))
$(eval $(call BuildPackage,libcurl-dev))
$(eval $(call BuildPackage,libcurl-gnutls))
$(eval $(call BuildPackage,libcurl-gnutls-dev))
