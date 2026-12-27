#!/bin/sh
# Match the Pi 5 boot ROM, then its own SD card.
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
        matches "$dev" 2712 || continue
        one "Pi boot devices" "$(basename "$dev")"
    done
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
