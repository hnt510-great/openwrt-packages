#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

define Package/php8-pecl/Default
  SUBMENU:=PHP8
  SECTION:=lang
  CATEGORY:=Languages
  URL:=https://pecl.php.net/
  DEPENDS:=php8
endef

NATIVE_DEV_DEPENDS+=php8-dev
NATIVE_TOOL_DEPENDS+=autoconf automake libtool
NATIVE_CONFIGURE_ARGS+=--with-php-config=/usr/bin/php8-config

define Build/Configure
	$(NATIVE_PKG_RUN) -- /usr/bin/phpize8
	$(call Build/Configure/Default)
endef

define PHP8PECLPackage

  define Package/php8-pecl-$(1)
    $(call Package/php8-pecl/Default)
    TITLE:=$(2)

    ifneq ($(3),)
      DEPENDS+=$(3)
    endif
  endef

  define Package/php8-pecl-$(1)/install
	$(INSTALL_DIR) $$(1)/usr/lib/php8
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/modules/$(subst -,_,$(1)).so $$(1)/usr/lib/php8/
	$(INSTALL_DIR) $$(1)/etc/php8
    ifeq ($(5),zend)
	echo "zend_extension=/usr/lib/php8/$(subst -,_,$(1)).so" > $$(1)/etc/php8/$(if $(4),$(4),20)_$(subst -,_,$(1)).ini
    else
	echo "extension=$(subst -,_,$(1)).so" > $$(1)/etc/php8/$(if $(4),$(4),20)_$(subst -,_,$(1)).ini
    endif
  endef

endef
