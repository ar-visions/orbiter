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

port=$(sh "$lookup" /sys) || {
    [ "$?" = 1 ] || exit 2
    echo "Unplug the Pi, hold power, plug in and release immediately."
    port=$(wait_for 1200) || {
        echo "Could not identify one Pi 5 or its SD card."
        exit 1
    }
}
if [ -n "${5-}" ] && [ "$port" != "$5" ]; then
    echo "Expected a Pi on USB port $5. No card was written."
    exit 1
fi
echo "Pi detected on USB port $port. Waiting for its SD card."
if [ "$(cat "/sys/bus/usb/devices/$port/idProduct")" = 2712 ]; then
    timeout 90 "$rb/rpiboot" -p "$port" -d "$rb/mass-storage-gadget64" || {
        rc=$?
        if [ "$rc" = 124 ]; then
            echo "Pi USB boot timed out after 90 seconds. No card was written."
        else
            echo "Pi USB boot failed (exit $rc). No card was written."
        fi
        exit "$rc"
    }
fi
disk=$(wait_for 900 "$port") || {
    echo "Could not identify the Pi SD card on USB port $port."
    exit 1
}

active || exit 1
exec /usr/bin/python3 -I -S "$(dirname "$0")/pi-copy.py" \
    "$port" "$disk" "$img" "$cancel" "$parent"
