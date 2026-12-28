#!/bin/sh
# Accept one Pi boot ROM or a Pi exporting its SD card.
set -eu
sys=$1
usb=$sys/bus/usb/devices

matches() {
    [ "$(cat "$1/idVendor" 2>/dev/null)" = 0a5c ] &&
        [ "$(cat "$1/idProduct" 2>/dev/null)" = "$2" ]
}

one() {
    if [ -n "$found" ]; then
        echo "Found multiple $1. Disconnect the extra device." >&2
        exit 2
    fi
    found=$2
}

found=
if [ "$#" = 1 ]; then
    for dev in "$usb"/*; do
        if matches "$dev" 0104; then
            [ "$(cat "$dev/manufacturer" 2>/dev/null)" = \
                "Raspberry Pi" ] || continue
            [ "$(cat "$dev/product" 2>/dev/null)" = \
                "Raspberry Pi multi-function USB device" ] || continue
        else
            matches "$dev" 2712 || continue
        fi
        one "Pi USB devices" "$(basename "$dev")"
    done
    [ -n "$found" ] || exit 1
    if matches "$usb/$found" 0104; then
        sh "$0" "$sys" "$found" >/dev/null || exit "$?"
        printf '%s\n' "$found"
        exit 0
    fi
    # rpiboot sends bootcode only for index 0 or 3.
    desc=$usb/$found/descriptors
    index=$(od -An -tu1 -j16 -N1 "$desc" 2>/dev/null | tr -d ' ')
    case "$index" in
        0|3) ;;
        *) exit 1 ;;
    esac
else
    dev=$usb/$2
    matches "$dev" 0104 || exit 1
    base=$(readlink -f "$dev") || exit 1
    for disk in "$sys"/block/*; do
        case "$(readlink -f "$disk")" in
            "$base/$2:"*) ;;
            *) continue ;;
        esac
        # The gadget puts the media name in SCSI INQUIRY.
        id=$(cat "$disk/device/vendor" "$disk/device/model" \
            2>/dev/null | tr -d '[:space:]')
        [ "$id" = mmcblk0 ] || continue
        one "Pi SD cards" "$(basename "$disk")"
    done
fi
[ -n "$found" ] || exit 1
printf '%s\n' "$found"
