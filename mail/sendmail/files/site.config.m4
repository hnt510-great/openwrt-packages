dnl Keep the upstream Linux platform settings and use the native compiler.
define(`confCC', esyscmd(`printf "%s" "$CC"'))
define(`confCCOPTS', esyscmd(`printf "%s" "$CPPFLAGS $CFLAGS"'))
define(`confLDOPTS', esyscmd(`printf "%s" "$LDFLAGS"'))
define(`confMKDIR', `mkdir')
define(`confSONAME', `-Wl,-soname')
APPENDDEF(`confENVDEF', `-DSTARTTLS -DHASFLOCK')
APPENDDEF(`confLIBS', `-lssl -lcrypto')
