NATIVE_TOOL_DEPENDS += scons

define Build/Configure
endef

define Build/Compile
	$(NATIVE_PKG_RUN) --env DESTDIR=/work/destdir -- /usr/bin/scons \
		-j$(NATIVE_PKG_JOBS) prefix=/usr $(SCONS_OPTIONS) install
endef
