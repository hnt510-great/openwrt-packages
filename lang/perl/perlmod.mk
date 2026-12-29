# This makefile simplifies perl module builds.
#

ifeq ($(origin PERL_INCLUDE_DIR),undefined)
  PERL_INCLUDE_DIR:=$(dir $(lastword $(MAKEFILE_LIST)))
endif

include $(PERL_INCLUDE_DIR)/perlver.mk

ifneq ($(PKG_NAME),perl)
  PKG_VERSION:=$(PKG_VERSION).$(PERL_VERSION2)
endif

# The installed interpreter uses the full version for both CORE and @INC.
PERL_SITELIB:=/usr/lib/perl5/$(PERL_VERSION3)
PERL_TESTSDIR:=/usr/share/perl/perl-tests

ifneq ($(PKG_NAME),perl)
  NATIVE_TOOL_DEPENDS += perl
  PKG_CONFIG_DEPENDS += CONFIG_PERL_NOCOMMENT CONFIG_PERL_TESTS
  PKG_FILE_DEPENDS += $(PERL_INCLUDE_DIR)perlmod.mk $(PERL_INCLUDE_DIR)perlver.mk
endif

ifeq ($(PERL_BACKEND),Module::Build)
  # Module::Build uses its own lib/ for the initial installation.
  ifneq ($(PKG_NAME),perl-module-build)
    NATIVE_TOOL_DEPENDS += perl-module-build
  endif

define perlmod/Configure
	$(NATIVE_PKG_RUN) -- /usr/bin/perl Build.PL --installdirs vendor \
		--install_path lib=$(PERL_SITELIB) --install_path arch=$(PERL_SITELIB) \
		--install_path script=/usr/bin --install_path bin=/usr/bin
endef

define perlmod/Compile
	$(NATIVE_PKG_RUN) -- /usr/bin/perl ./Build
	$(NATIVE_PKG_RUN) -- /usr/bin/perl ./Build install --destdir /work/destdir
endef

else
# Recursive MakeMaker invocations must use the same installation paths.
perlmod_dir = $(if $(strip $(1)),$(patsubst $(PKG_BUILD_DIR)%,/work/src%,$(1)),/work/src)

define perlmod/Configure
	$(NATIVE_PKG_RUN) --chdir "$(call perlmod_dir,$(3))" \
		--env PERL_MM_USE_DEFAULT=1 $(if $(strip $(2)),--env-list '$(2)') -- \
		/usr/bin/perl -I. Makefile.PL $(1) \
			INSTALLDIRS=vendor INSTALLVENDORLIB=$(PERL_SITELIB) \
			INSTALLVENDORARCH=$(PERL_SITELIB) INSTALLVENDORBIN=/usr/bin \
			INSTALLVENDORSCRIPT=/usr/bin INSTALLVENDORMAN1DIR=none \
			INSTALLVENDORMAN3DIR=none DESTDIR=/work/destdir
endef

define perlmod/Compile
	$(NATIVE_PKG_RUN) --chdir "$(call perlmod_dir,$(3))" \
		$(if $(strip $(2)),--env-list '$(2)') -- \
		/usr/bin/make DESTDIR=/work/destdir $(if $(strip $(1)),$(1),install)
endef

endif

define perlmod/Install/NoStrip
	$(INSTALL_DIR) $(strip $(1))$(PERL_SITELIB)
	(cd $(PKG_INSTALL_DIR)$(PERL_SITELIB) && \
	rsync --relative -rlHp --itemize-changes \
		--exclude=\*.pod \
		--exclude=.packlist \
		$(addprefix --exclude=/,$(strip $(3))) \
		--prune-empty-dirs \
		$(strip $(2)) $(strip $(1))$(PERL_SITELIB))

	chmod -R u+w $(strip $(1))$(PERL_SITELIB)
endef


define perlmod/_DoStrip
	@echo "---> Stripping modules in: $(strip $(1))$(PERL_SITELIB)"
	find $(strip $(1))$(PERL_SITELIB) -name \*.pm -or -name \*.pl | \
	xargs -r sed -i \
		-e '/^=\(head\|pod\|item\|over\|back\|encoding\|begin\|end\|for\)/,/^=cut/d' \
		-e '/^=\(head\|pod\|item\|over\|back\|encoding\|begin\|end\|for\)/,$$$$d' \
		-e '/^#$$$$/d' \
		-e '/^#[^!"'"'"']/d'
endef

define perlmod/Install
	$(call perlmod/Install/NoStrip,$(1),$(2),$(3))

	$(if $(CONFIG_PERL_NOCOMMENT),$(if $(PKG_LEAVE_COMMENTS),,$(call perlmod/_DoStrip,$(1),$(2),$(3))))
endef

# You probably don't want to use this directly. Look at perlmod/InstallTests
define perlmod/_InstallTests
	$(INSTALL_DIR) $(strip $(1))
	(cd $(PKG_BUILD_DIR)/$(2) && \
	rsync --relative -rlHp --itemize-changes \
		--exclude=.packlist \
		--prune-empty-dirs \
		$(strip $(3)) $(strip $(1)))

	chmod -R u+w $(strip $(1))
endef

define perlmod/InstallTests
	$(if $(CONFIG_PERL_TESTS),$(call perlmod/_InstallTests,$(1)$(PERL_TESTSDIR),$(2),$(3)))
endef
