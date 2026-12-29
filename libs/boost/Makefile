#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

#
# Original Boost 1.51 Makefile by Mirko Vogt <mirko@openwrt.org>
# Dude, this "boost" is really one of the most crude stuff I ported yet.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=boost
PKG_VERSION:=1.92.0
PKG_SOURCE_VERSION:=1_92_0
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)_$(PKG_SOURCE_VERSION).tar.bz2
PKG_SOURCE_URL:=https://archives.boost.io/release/$(PKG_VERSION)/source @SF/$(PKG_NAME)/$(PKG_NAME)/$(PKG_VERSION)
PKG_HASH:=5c1d40cb8e19adbf740a4ec2da35b3e58f3f5804b1dce44deb53df72193cbc6c

PKG_MAINTAINER:=Carlos M. Ferreira <carlosmf.pt@gmail.com>
PKG_LICENSE:=BSL-1.0
PKG_LICENSE_FILES:=LICENSE_1_0.txt
PKG_CPE_ID:=cpe:/a:boost:boost

PKG_BUILD_DIR:=$(BUILD_DIR)/$(PKG_NAME)_$(PKG_SOURCE_VERSION)

PKG_BUILD_PARALLEL:=1
PKG_BUILD_FLAGS:=no-mips16 gc-sections lto

include $(INCLUDE_DIR)/package.mk

define Package/boost/Default
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=Boost C++ source library
  URL:=https://www.boost.org
  DEPENDS:=+libstdcpp +libpthread +librt
endef

define Package/boost/description
  This package provides the Boost v1.92.0 libraries.
  Boost is a set of free, peer-reviewed, portable C++ source libraries.

  This package provides the following run-time libraries:
   - atomic
   - charconv
   - chrono
   - cobalt
   - container
   - context
   - contract
   - coroutine and coroutine2 (Coroutine is deprecated - use Coroutine2)
   - date_time
   - exception
   - filesystem
   - fiber
   - graph
   - graph-parallel
   - iostreams
   - json
   - locale
   - log
   - math
   - mpi
   - nowide
   - program_options
   - python3
   - random
   - regex
   - serialization and wserialization
   - stackstrace
   - thread
   - timer
   - type_erasure
   - url
   - wave

  There are many more header-only libraries supported by Boost.
  See more at https://www.boost.org/libraries/1.92.0/grid/
endef

NATIVE_DEV_DEPENDS:=PACKAGE_boost-iostreams:zlib-dev PACKAGE_boost-iostreams:liblzma-dev \
	PACKAGE_boost-iostreams:libbz2-dev PACKAGE_boost-iostreams:libzstd-dev \
	PACKAGE_boost-locale:icu-dev PACKAGE_boost-regex:icu-dev \
	PACKAGE_boost-cobalt:libopenssl-dev PACKAGE_boost-python3:python3-dev \
	PACKAGE_boost-mpi:libmpich-dev
NATIVE_TOOL_DEPENDS:=PACKAGE_boost-python3:python3 \
	PACKAGE_boost-mpi:mpich-compiler PACKAGE_boost-mpi:mpich

include ../../lang/python/python3-version.mk
BOOST_PYTHON3_VER=$(PYTHON3_VERSION)

BOOST_LIBS =

define Package/boost-libs
$(call Package/boost/Default)
  TITLE+= (all libs)
  DEPENDS+= $(BOOST_DEPENDS)
  HIDDEN:=1
endef

define Package/boost-libs/description
 This meta package contains only dependencies to the other libraries from
 the boost libraries collection.
endef

# Create a meta-package of dependent libraries (for ALL)
define Package/boost-libs/install
  true
endef

define Package/boost/install
  true
endef

define Package/boost
  $(call Package/boost/Default)
  TITLE+= packages
endef

define Package/boost/config
	menu "Select Boost Options"
		depends on PACKAGE_boost
		comment "Boost compilation options."

		choice
			prompt "Compile Visibility."
				default boost-compile-visibility-hidden
				help
					Choose Boost symbols compilation visibility.
					-> Global:
						- a.k.a. "default" in gcc documentation. Global symbols are considered public,
						 they are exported from shared libraries and can be redefined by another
						 shared library or executable.
					-> Protected:
						- a.k.a. "symbolic". Protected symbols are exported from shared libraries but
						 cannot be redefined by another shared library or executable. This mode is
						 not supported on some platforms, for example OS X.
					-> Hidden:
						- Hidden symbols are not exported from shared libraries and cannot be
						 redefined by a different shared library or executable loaded in a process.
						 In this mode, public symbols have to be explicitly marked in the source code
						 to be exported from shared libraries. This is the recommended mode.

			config boost-compile-visibility-global
				bool "Global"

			config boost-compile-visibility-protected
				bool "Protected"

			config boost-compile-visibility-hidden
				bool "Hidden"
		endchoice

		choice
			prompt "Compile Boost libraries."
				default boost-static-and-shared-libs
				help
					Choose which version to compile.
					-> Shared:
						- Only Shared libs will be compiled.
					-> Static:
						- Only Static libs will be compiled.
					-> Both:
						- Both Static and Shared libs will be compiled.

			config boost-shared-libs
				bool "Shared"

			config boost-static-libs
				bool "Static"

			config boost-static-and-shared-libs
				bool "Both"
		endchoice

		choice
			prompt "Selects Boost Runtime linkage."
			default boost-runtime-shared
			help
				Choose which C and C++ runtimes to use:
				-> Use Shared runtimes.
				-> Use Static runtimes.
					- Not available if Shared libs are to be built.
				-> Use both runtimes.
					- Not available if Shared libs are to be built.
					- Two separate versions of Boost are built, linking each to a different runtime.
					- This option requires "Use tagged names" option to be active.

			config boost-runtime-shared
				bool "Shared"

			config boost-runtime-static
				depends on (!boost-shared-libs && !boost-static-and-shared-libs)
				bool "Static"

			config boost-runtime-static-and-shared
				depends on (boost-use-name-tags && !boost-shared-libs && !boost-static-and-shared-libs)
				bool "Both"
		endchoice

		choice
			prompt "Select a Variant."
			default boost-variant-release
			help
				Chooses which boost variant should be selected:
				-> Release: Optimizes Boost for release.
					- Optimization: Speed;  Debug Symbols: Off; Inlining: Full; Runtime Debugging: Off.
				-> Debug:
					- Optimization: Off; Debug Symbols: On; Inlining: Off; Runtime Debugging: On.
				-> Profile:
					- Profiling: On;  Debug Symbols: On.

			config boost-variant-release
				bool "Release"

			config boost-variant-debug
				bool "Debug"

			config boost-variant-profile
				bool "Profile"
		endchoice

		config boost-use-name-tags
			bool "Use tagged names."
			help
				Add name tags the lib files, to differentiate each library version:
				  "-mt" for multi-threading.
				  "-d" for debugging.
				  "-s" for runtime static link".
				Might break compatibility with libraries that expect boost libs with default names.
			default n

		config boost-single-thread
			depends on boost-use-name-tags
			bool "Single thread Support."
			help
				Compile Boost libraries in single-thread mode.
			default n

		config boost-build-type-complete
			depends on boost-use-name-tags
			bool "Complete Boost Build."
			help
				Builds both release and debug libs. It will take much longer to compile.
			default n
	endmenu

	menu "Select Boost libraries"
		depends on PACKAGE_boost
		comment "Libraries"

		config boost-libs-all
			bool "Include all Boost libraries."
			default m if ALL
			select PACKAGE_boost-libs
			select boost-test-pkg
			select boost-graph-parallel

		config boost-test-pkg
			bool "Boost test package."
			default m if ALL
			select PACKAGE_boost-test

		config boost-graph-parallel
			bool "Boost parallel graph support."
			select PACKAGE_boost-graph-parallel
			default m if ALL

		$(foreach lib,$(filter-out graph-parallel,$(BOOST_LIBS)),
		config PACKAGE_boost-$(lib)
			prompt "Boost $(lib) $(if $(findstring python3,$(lib)),$(paren_left)v$(BOOST_PYTHON3_VER)$(paren_right) ,)library."
			default m if ALL
		)
	endmenu
endef

PKG_CONFIG_DEPENDS+=CONFIG_PACKAGE_boost-test CONFIG_boost-graph-parallel \
	$(addprefix CONFIG_boost-,compile-visibility-global compile-visibility-protected \
		compile-visibility-hidden variant-release variant-debug variant-profile \
		use-name-tags build-type-complete shared-libs static-libs static-and-shared-libs \
		runtime-shared runtime-static runtime-static-and-shared single-thread)

define Package/boost-test
	$(call Package/boost/Default)
	TITLE+= (test)
	HIDDEN:=1
	DEPENDS+=+boost-timer +boost-regex
endef

# The serial graph SONAME is followed by a dot or a layout tag, never
# the underscore in libboost_graph_parallel.
BOOST_SONAME_graph:=libboost_graph[.-]*so.*

define Package/boost/Default/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/lib/$(or $(BOOST_SONAME_$(2)),libboost_$(subst -,_,$(2))*.so.*) $(1)/usr/lib/
endef

# 1: short name
# 2: dependencies on other boost libraries (short name)
# 3: dependencies on other packages
# 4: conditional/inward dependencies
# 5: dependencies compiled only when this package has been selected
define DefineBoostLibrary
  BOOST_DEPENDS+= +$(if $(4),$(4):boost-$(1),boost-$(1))
  PKG_CONFIG_DEPENDS+= CONFIG_PACKAGE_boost-$(1)

  BOOST_LIBS+= $(1)

  define Package/boost-$(1)
    $(call Package/boost/Default)
    TITLE+= ($(1))
    DEPENDS+= $(foreach lib,$(2),+boost-$(lib)) $(3) $(if $(4),@$(4),) $(patsubst %,+PACKAGE_boost-$(1):%,$(5))
    HIDDEN:=1
  endef

  define Package/boost-$(1)/description
   This package contains the Boost $(1) library.
  endef

  define Package/boost-$(1)/install
    $(if $(CONFIG_boost-static-libs),true,$(call Package/boost/Default/install,$$(1),$(1)))
  endef
endef

$(eval $(call DefineBoostLibrary,atomic))
$(eval $(call DefineBoostLibrary,charconv,,+TARGET_x86:libquadmath))
$(eval $(call DefineBoostLibrary,chrono))
$(eval $(call DefineBoostLibrary,cobalt,container context date_time,,,libopenssl))
$(eval $(call DefineBoostLibrary,container))
$(eval $(call DefineBoostLibrary,context,chrono))
$(eval $(call DefineBoostLibrary,contract,atomic chrono container date_time thread))
$(eval $(call DefineBoostLibrary,coroutine,chrono context thread))
$(eval $(call DefineBoostLibrary,date_time,container))
#$(eval $(call DefineBoostLibrary,exception,,))
$(eval $(call DefineBoostLibrary,fiber,coroutine filesystem regex))
$(eval $(call DefineBoostLibrary,filesystem,atomic))
$(eval $(call DefineBoostLibrary,graph,atomic chrono container date_time math random regex serialization thread))
$(eval $(call DefineBoostLibrary,graph-parallel,filesystem graph mpi serialization))
$(eval $(call DefineBoostLibrary,iostreams,random regex,,,zlib liblzma libbz2 libzstd))
$(eval $(call DefineBoostLibrary,json,container))
$(eval $(call DefineBoostLibrary,locale,chrono thread charconv,,,icu))
$(eval $(call DefineBoostLibrary,log,chrono date_time thread filesystem regex serialization))
$(eval $(call DefineBoostLibrary,math, container random))
$(eval $(call DefineBoostLibrary,mpi,graph serialization,+libmpich +PACKAGE_boost-python3:boost-python3))
$(eval $(call DefineBoostLibrary,nowide))
$(eval $(call DefineBoostLibrary,program_options,container))
$(eval $(call DefineBoostLibrary,python3,container graph,,,python3))
$(eval $(call DefineBoostLibrary,random))
$(eval $(call DefineBoostLibrary,regex,,,,icu))
$(eval $(call DefineBoostLibrary,serialization,atomic chrono container date_time thread))
$(eval $(call DefineBoostLibrary,wserialization,serialization))
$(eval $(call DefineBoostLibrary,stacktrace))
$(eval $(call DefineBoostLibrary,thread,chrono atomic container date_time))
$(eval $(call DefineBoostLibrary,timer,chrono))
$(eval $(call DefineBoostLibrary,type_erasure,chrono thread))
$(eval $(call DefineBoostLibrary,url))
$(eval $(call DefineBoostLibrary,wave,date_time thread filesystem container serialization regex))

# When Python and MPI are configured together the MPI Jamfile also builds
# libboost_mpi_python and the unprefixed boost.mpi extension. The latter
# lives in a layout-specific subdirectory, outside the linker-file glob.
BOOST_MPI_PYTHON_DIR:=/usr/lib/python$(BOOST_PYTHON3_VER)/site-packages/boost
define Package/boost-mpi/install
	$(if $(CONFIG_boost-static-libs),true,
		$(call Package/boost/Default/install,$(1),mpi)
		$(if $(CONFIG_PACKAGE_boost-python3),
			$(INSTALL_DIR) $(1)$(BOOST_MPI_PYTHON_DIR)
			$(INSTALL_DATA) $(PKG_BUILD_DIR)/libs/mpi/build/__init__.py $(1)$(BOOST_MPI_PYTHON_DIR)/
			set -- $(PKG_INSTALL_DIR)/lib/boost$(if $(CONFIG_boost-use-name-tags),-mt*)-python$(BOOST_PYTHON3_VER)/mpi*.so; \
			$(INSTALL_BIN) "$$$$1" $(1)$(BOOST_MPI_PYTHON_DIR)/
		)
	)
endef

comma := ,
BOOST_SELECTED_LIBS = $(foreach lib,$(filter-out python3 wserialization,$(BOOST_LIBS)),\
	$(if $(CONFIG_PACKAGE_boost-$(lib)),$(subst -,_,$(lib)))) \
	$(if $(CONFIG_PACKAGE_boost-python3),python) \
	$(if $(CONFIG_PACKAGE_boost-test),test)
# Without --with-* b2 would build every library for a headers-only request.
BOOST_BUILD_LIBS = $(or $(strip $(BOOST_SELECTED_LIBS)),headers)

define Build/Configure
	$(NATIVE_PKG_RUN) -- ./bootstrap.sh --with-toolset=gcc \
		--with-libraries=$(subst $(space),$(comma),$(BOOST_BUILD_LIBS)) \
		$(if $(CONFIG_PACKAGE_boost-python3),--with-python=/usr/bin/python3)
endef

define Build/Compile
	$(NATIVE_PKG_RUN) --script 'printf "%s\n" "using gcc : : g++ : <compileflags>\"$$$$CFLAGS\" <cxxflags>\"$$$$CXXFLAGS -std=gnu++23\" <linkflags>\"$$$$LDFLAGS\" ;" $(if $(CONFIG_PACKAGE_boost-mpi),"using mpi : /usr/bin/mpicxx : : /usr/bin/mpiexec -n ;") > native-user-config.jam'
	$(NATIVE_PKG_RUN) -- ./b2 -j$(NATIVE_PKG_JOBS) --user-config=/work/src/native-user-config.jam \
		--prefix=/work/destdir \
		--ignore-site-config \
		--toolset=gcc abi=sysv \
		--disable-long-double \
		$(if $(CONFIG_boost-compile-visibility-global), visibility=global,) \
		$(if $(CONFIG_boost-compile-visibility-protected), visibility=protected,) \
		$(if $(CONFIG_boost-compile-visibility-hidden), visibility=hidden,) \
		$(if $(CONFIG_boost-variant-release), variant=release,) \
		$(if $(CONFIG_boost-variant-debug), variant=debug,) \
		$(if $(CONFIG_boost-variant-profile), variant=profile,) \
		$(if $(CONFIG_boost-use-name-tags),--layout=tagged,--layout=system) \
		$(if $(CONFIG_boost-build-type-complete),--build-type=complete,--build-type=minimal) \
		$(if $(CONFIG_boost-shared-libs),link=shared,) \
		$(if $(CONFIG_boost-static-libs),link=static,) \
		$(if $(CONFIG_boost-static-and-shared-libs),link=static$(comma)shared,) \
		$(if $(CONFIG_boost-runtime-shared),runtime-link=shared,) \
		$(if $(CONFIG_boost-runtime-static),runtime-link=static,) \
		$(if $(CONFIG_boost-runtime-static-and-shared),runtime-link=shared$(comma)static,) \
		threading=$(if $(CONFIG_boost-single-thread),single$(comma))multi \
		$(addprefix --with-,$(BOOST_BUILD_LIBS)) \
		$(if $(CONFIG_PACKAGE_boost-locale),boost.locale.std=off boost.locale.posix=off) \
		install
endef

define Package/boost-dev
  $(call Package/boost/Default)
  TITLE+= development files
  DEPENDS:=$(foreach lib,$(BOOST_LIBS) test,+PACKAGE_boost-$(lib):boost-$(lib)) \
	+PACKAGE_boost-mpi:mpich-compiler +PACKAGE_boost-python3:python3-dev
endef

define Package/boost-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/include/boost $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/lib/cmake $(1)/usr/lib/
	for lib in $(PKG_INSTALL_DIR)/lib/libboost_*.so $(PKG_INSTALL_DIR)/lib/libboost_*.a; do \
		[ ! -e "$$$$lib" ] || $(CP) "$$$$lib" $(1)/usr/lib/; \
	done
	# Boost.Build produces both serialization libraries together. Only
	# publish the wide linker files and imported target with its runtime.
	$(if $(CONFIG_PACKAGE_boost-wserialization),,$(RM) -r \
		$(1)/usr/lib/libboost_wserialization*.so $(1)/usr/lib/libboost_wserialization*.a \
		$(1)/usr/lib/cmake/boost_wserialization-*)
endef

$(eval $(call BuildPackage,boost-dev))

define Package/boost-test/install
	$(if $(CONFIG_boost-static-libs),true,
		$(INSTALL_DIR) $(1)/usr/lib
		$(CP) $(PKG_INSTALL_DIR)/lib/libboost_{unit_test_framework,prg_exec_monitor}*.so.* $(1)/usr/lib/
	)
endef


$(foreach lib,$(BOOST_LIBS),$(eval $(call BuildPackage,boost-$(lib))))
$(eval $(call BuildPackage,boost-test))
$(eval $(call BuildPackage,boost-libs))
$(eval $(call BuildPackage,boost))
