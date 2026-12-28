#!/bin/sh
set -eu
name=$1
known=$2
[ -s "$known" ] || exit 1

# Only consider Ethernet with link-local addressing.
direct() {
    links=$(ip -o -6 addr show up scope link |
        awk '$2 ~ /^(en|eth)[a-zA-Z0-9_.-]+$/ { print $2 }' | sort -u)
    cable=
    for link in $links; do
        global=$(ip -o addr show dev "$link" scope global) || continue
        [ -z "$global" ] || continue
        [ -z "$cable" ] || return 1
        cable=$link
    done
    [ -n "$cable" ] || return 1
    peers=$(ip -6 neigh show dev "$cable" |
        awk '$1 ~ /^fe80:/ && $2 == "lladdr" &&
             $NF ~ /^(REACHABLE|STALE|DELAY|PROBE|PERMANENT)$/ {
                 print $1
             }')
    set -- $peers
    if [ "$#" = 0 ]; then
        # Populate the neighbour table for the next poll.
        ping -6 -I "$cable" -c 2 -w 1 ff02::1 \
            </dev/null >/dev/null 2>&1 &
        return 1
    fi
    [ "$#" = 1 ] || return 1
    printf '%s%%%s\n' "$1" "$cable"
}

if getent hosts -- "$name" >/dev/null; then
    host=$name
elif ! host=$(direct); then
    exit 1
fi
if [ "$#" = 2 ]; then
    printf '%s\n' "$host"
    exit 0
fi
[ "$3" = shell ] || exit 1
exec ssh -o "UserKnownHostsFile=\"$known\"" -o "HostKeyAlias=$name" \
    -o GlobalKnownHostsFile=/dev/null -o StrictHostKeyChecking=yes \
    -o UpdateHostKeys=no -- "${USER:-orbiter}@$host"
