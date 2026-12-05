#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")" && pwd)
libs=${LIBS:-json-c}
for lib in $libs; do
    case "$lib" in
        json-c)
            if [ "${BUILD_ANALYSIS:-0}" = 1 ]; then
                "$root/json-c/build.sh"
            else
                "$root/json-c/prepare.sh"
            fi
            "$root/json-c/run.sh"
            ;;
        libarchive)
            if [ "${BUILD_ANALYSIS:-0}" = 1 ]; then
                "$root/libarchive/build.sh"
            else
                "$root/libarchive/prepare.sh"
            fi
            "$root/libarchive/run.sh"
            ;;
        *)
            printf 'Unsupported library: %s\n' "$lib" >&2
            exit 1
            ;;
    esac
done
