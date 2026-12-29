# SPDX-License-Identifier: GPL-2.0-only
# Set NPM_LOCK_SOURCE to a package-lock.json or a verified source archive.
# For archives also set NPM_ARCHIVE_HASH and unpack the lockfile in Build/Prepare.

NPM_LOCK_MEMBER?=package-lock.json
NPM_LOCK_OPTIONS=--member "$(NPM_LOCK_MEMBER)" $(foreach item,$(YARN_SNAPSHOTS),--snapshot "$(item)")
NPM_LOCK_SCRIPT:=$(dir $(lastword $(MAKEFILE_LIST)))npm-lock.py
NPM_TARBALLS:=$(DL_DIR)/npm/$(PKG_NAME)-$(PKG_VERSION)
PKG_FILE_DEPENDS+=$(NPM_LOCK_SCRIPT)
NATIVE_EXTRA_RO_BINDS+=$(NPM_TARBALLS):/work/npm-tarballs
NATIVE_TOOL_DEPENDS+=node

ifndef DUMP
.PHONY: npm-sources
download: npm-sources
$(STAMP_PREPARED): | npm-sources
npm-sources: $(NPM_LOCK_SOURCE)
	python3 "$(NPM_LOCK_SCRIPT)" fetch "$<" "$(NPM_TARBALLS)" $(NPM_LOCK_OPTIONS) $(if $(NPM_ARCHIVE_HASH),--archive-hash "$(NPM_ARCHIVE_HASH)")
endif

define Npm/Prepare
	python3 "$(NPM_LOCK_SCRIPT)" prepare "$(1)/$(NPM_LOCK_MEMBER)" "$(NPM_TARBALLS)" $(NPM_LOCK_OPTIONS)
endef

define Npm/Install
	$(NATIVE_PKG_RUN) --chdir /work/src/$(1) -- /usr/bin/npm ci \
		--offline --no-fund --no-audit --cache=/work/build/npm-cache $(2)
endef
