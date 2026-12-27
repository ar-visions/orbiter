#!/bin/sh
set -eu
rb=$1
img=$2
cancel=$3
parent=$4
lookup=$(dirname "$0")/pi-target.sh

active() {
    [ ! -e "$cancel" ] && kill -0 "$parent" 2>/dev/null
}

wait_for() {
    tries=$1
    shift
    while active && [ "$tries" -gt 0 ]; do
        sh "$lookup" /sys "$@" && return 0
        [ "$?" = 1 ] || return 2
        sleep 0.1
        tries=$((tries - 1))
    done
    return 1
}

if ! port=$(sh "$lookup" /sys); then
    echo "Unplug the Pi, hold power, plug in and release immediately."
    port=$(wait_for 1200) || {
        echo "Could not identify one Pi 5 in USB boot mode."
        exit 1
    }
fi
if [ -n "${5-}" ] && [ "$port" != "$5" ]; then
    echo "Expected a Pi on USB port $5. No card was written."
    exit 1
fi
echo "Pi detected on USB port $port. Waiting for its SD card."
timeout 90 "$rb/rpiboot" -p "$port" -d "$rb/mass-storage-gadget64"
disk=$(wait_for 900 "$port") || {
    echo "Could not identify the Pi SD card on USB port $port."
    exit 1
}

dev=/dev/$disk
[ -b "$dev" ] || exit 1
exec 3<>"$dev"
[ "$(sh "$lookup" /sys "$port")" = "$disk" ] || exit 1
[ "$(cat "/sys/block/$disk/ro")" = 0 ] || exit 1
if [ "$(blockdev --getsize64 "$dev")" -lt "$(stat -c %s "$img")" ]; then
    echo "The Pi SD card is too small for this image."
    exit 1
fi
for part in "$dev" "$dev"[0-9]*; do
    if findmnt -rn -S "$part" >/dev/null; then
        umount "$part"
    fi
done
active || exit 1
[ "$(sh "$lookup" /sys "$port")" = "$disk" ] || exit 1
echo "The Pi SD card is $dev"
dd if="$img" bs=4M oflag=direct conv=fsync status=progress >&3 &
writer=$!
while kill -0 "$writer" 2>/dev/null; do
    active || { kill "$writer" 2>/dev/null || true; break; }
    sleep 0.5
done
wait "$writer"
echo "Checking the SD card against the image. Leave it connected."
[ "$(sh "$lookup" /sys "$port")" = "$disk" ] || exit 1
cmp -n "$(stat -c %s "$img")" "$img" "$dev"
echo "All image bytes match the SD card."
