#!/bin/sh
set -eu
mode=$1
build=$2
share=$3
root=$4
filter=${5-}

shares() {
    for record in "$build"/*.product; do
        [ -L "$record" ] || continue
        tag=$(basename "$record" .product)
        src="$build/$tag.source"
        [ -f "$src" ] || continue
        name=$(head -n 1 "$src")
        name=$(basename "$name" .ag)
        case "$name" in ''|os-bootstrap) continue ;; esac
        case " $1 " in *" $name "*) continue ;; esac
        for item in "$tag" "$name"; do
            [ -d "$share/$item" ] || continue
            printf '%s\n' "$item"
        done
    done
}

case "$mode" in
    shares) shares "$filter" | sort -u ;;
    sources)
        # Share links on the phone keep their absolute targets.
        {
            cat "$build"/*.source
            shares "" | sort -u | while read -r item; do
                find "$share/$item" -type l -print0
            done | xargs -0 -r readlink -f
        } | sort -u | while IFS= read -r file; do
            case "$file" in
                */reference/*) continue ;;
                "$root"/*) ;;
                *) continue ;;
            esac
            [ -f "$file" ] || continue
            [ -z "$filter" ] || [ "$file" -nt "$filter" ] || continue
            printf '%s\0' "${file#/}"
        done ;;
    *) exit 1 ;;
esac
