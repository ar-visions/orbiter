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
            [ "$mode" != shares ] || [ -z "$filter" ] || break
        done
    done
}

# Copy only the libraries used by the chosen ARM launchers.
embedded_lib() (
    lib=$1
    [ ! -e "$filter/$lib" ] || exit 0
    tag=${lib#lib}
    tag=${tag%.so}
    cp -a "$build/$lib" "$build/$tag.product" \
        "$build/$tag.source" "$filter/"
    needed=$("$share/../bin/llvm-readelf" --needed-libs "$build/$lib")
    for dep in $needed; do
        case "$dep" in
            lib*.so)
                if [ -f "$build/$dep" ]; then
                    embedded_lib "$dep"
                fi ;;
        esac
    done
)

case "$mode" in
    embedded)
        shift 5
        for tag in "$@"; do
            name=$(head -n 1 "$build/$tag.source")
            cp -a "$build/$(basename "$name" .ag)" "$filter/"
            embedded_lib "lib$tag.so"
        done ;;
    shares)
        build=${6:-$build}
        shares "$filter" | sort -u ;;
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
