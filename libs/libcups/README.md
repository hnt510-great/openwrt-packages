# CUPS on the native branch

The main tree's `package/custom/libcups-runtime` builds `libcups-runtime`,
`libcupsimage` and `libcups-dev` together. The latter supplies the CUPS headers,
linker symlinks, cups-config and cups.pc for consumers such as HPLIP.

This replaces the former build-only recipe. CUPS 2.4.21 includes both the
non-DNS-SD destination fields and the printer response validation from its
2.4.20 patches. When merging upstream, carry later fixes into that single
producer so that the link and runtime libraries stay on the same release.
