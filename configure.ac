dnl Require autoconf version >= 2.69
AC_PREREQ([2.69])


dnl ############# Initialization

AC_INIT([jackmeter], [0.4], [njh@aelius.com])
AC_CONFIG_SRCDIR([jack_meter.c])
AC_CONFIG_AUX_DIR([build-aux])
AC_CONFIG_HEADERS([config.h])

AM_INIT_AUTOMAKE([1.11 foreign -Wall])
AM_SILENT_RULES([yes])


dnl ############# Compiler and tools Checks

AC_PROG_CC


dnl ############## Library Checks

AC_SEARCH_LIBS([log10f], [m], [],
  [AC_MSG_ERROR([log10f() from the maths library is required])])

m4_ifndef([PKG_CHECK_MODULES],
  [m4_fatal([pkg-config autoconf macros (pkg.m4) not found - please install pkg-config])])

# Need JACK 0.100.0 or later for jack_client_open()
PKG_CHECK_MODULES([JACK], [jack >= 0.100.0])


dnl ############## Final Output

AC_CONFIG_FILES([Makefile])
AC_OUTPUT
