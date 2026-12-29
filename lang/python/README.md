# Native Python packages

The x86/64 build uses the signed Python interpreter and wheel tools in the native
sandbox. The python3 runtime includes the standard library and source files.
List third-party modules separately in DEPENDS. Python extension modules need
python3-dev and the development APKs for each library they compile against.

## Packaging a distribution

### Include pypi.mk (optional)

`pypi.mk` is an include file that makes downloading package source code from [pypi.org](https://pypi.org/) simpler.

To use `pypi.mk`, add this **before** `include $(INCLUDE_DIR)/package.mk`:
```
include ../pypi.mk
```

`pypi.mk` has several `PYPI_*` variables that can/must be set (see below); these should be set before `pypi.mk` is included, i.e. before the `include ../pypi.mk` line.

`pypi.mk` also provides default values for `PKG_SOURCE` and `PKG_SOURCE_URL`, so these variables may be omitted.

Required variables:

* `PYPI_NAME`: Package name on pypi.org. This should match the PyPI name exactly.

  For example (from the `python-yaml` package):
  ```
  PYPI_NAME:=PyYAML
  ```

Optional variables:

* `PYPI_SOURCE_NAME`: Package name component of the source tarball filename  
  Default: Same value as `PYPI_NAME`

* `PYPI_SOURCE_EXT`: File extension of the source tarball filename  
  Default: `tar.gz`

`pypi.mk` constructs the default `PKG_SOURCE` value from these variables (and `PKG_VERSION`):
```
PKG_SOURCE?=$(PYPI_SOURCE_NAME)-$(PKG_VERSION).$(PYPI_SOURCE_EXT)
```

### Building a wheel

Include python3-package.mk after package.mk. Use the path relative to the
recipe or $(TOPDIR)/feeds/packages/lang/python/ from another feed.

The default build runs python3 -m build --no-isolation --wheel in /work/src.
Declare the PEP 517 backend and its requirements in NATIVE_TOOL_DEPENDS.
The installer writes under /work/destdir and generates bytecode alongside
the Python source. The package includes its console scripts and metadata.

~~~make
NATIVE_TOOL_DEPENDS:=python3 python3-build python3-installer python3-setuptools python3-wheel
NATIVE_DEV_DEPENDS:=python3-dev libxml2-dev libxslt-dev

include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-example
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Example Python extension
  DEPENDS:=+python3 +libxml2 +libxslt
endef

$(eval $(call Py3Package,python3-example))
$(eval $(call BuildPackage,python3-example))
~~~

Set PYTHON3_PKG_BUILD_PATH for a project subdirectory. Pass backend settings
through PYTHON3_PKG_BUILD_CONFIG_SETTINGS and environment assignments through
PYTHON3_PKG_BUILD_VARS. Use PYTHON3_PKG_WHEEL_NAME or PYTHON3_PKG_WHEEL_VERSION
when an upstream wheel has a different normalized distribution name or version.

For a package that needs only a subset of site-packages, define its
Py3Package/<name>/filespec before calling Py3Package. Entries beginning with
+| include a path and entries beginning with -| subtract a path. Override
Py3Package/<name>/install to select console scripts or additional data files.
See python3-package.mk and python-package-install.sh for the default rules.

## Dependencies and bootstrap

Bootstrap recipes such as python-flit-core supply signed build inputs for
subsequent packages. Keep their explicit build order. The normal build has
no network access. For the optional developer package python3-packages, supply
all direct and transitive wheel sources as SHA256@https://.../name.whl. The
download stage verifies each wheel. The installer resolves the configured
requirements from that set using pip --no-index.
