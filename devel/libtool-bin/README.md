# GNU Libtool on the native branch

The main tree's `package/libs/libtool` installs `/usr/bin/libtoolize`,
`/usr/share/aclocal/*.m4` and `/usr/share/libtool/build-aux` in the signed
`libtool` package. Use `NATIVE_TOOL_DEPENDS += libtool` for those tools.
The runtime and development libraries come from `libltdl` and `libltdl-dev`
in the same recipe.

Import fixes there when syncing upstream. The old 2.4.6 package installed
a second copy of the generator and macros in the same paths.
