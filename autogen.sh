#!/bin/sh
#
# Run this to set up the build system: configure, makefiles, etc.
#
# Any arguments are passed on to configure.
# Set NOCONFIGURE=1 to skip running configure.
#

set -e

srcdir=$(dirname "$0")
test -z "$srcdir" && srcdir=.

echo "Running autoreconf in $srcdir ..."
(cd "$srcdir" && autoreconf --force --install)

if test -z "$NOCONFIGURE"; then
  "$srcdir/configure" "$@"
fi
