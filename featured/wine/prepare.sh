#!/bin/sh
set -eu
here=$(dirname "$0")
case "$1" in
    runtime)
        clang -target x86_64-windows --no-default-config -O2 \
            -isystem "$2/include/wine/msvcrt" \
            -isystem "$2/include/wine/windows" -D_UCRT \
            -c "$here/cxx/crt_cxx.c" -o "$2/build/libcxx-wine/crt_cxx.o"
        ;;
    display)
        set -- -d subprojects/libdisplay-info -p1 -f \
            -i "$here/libdisplay-info.diff"
        patch "$@" -R --dry-run -s || patch "$@"
        ;;
    *) exit 2 ;;
esac
