#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")" && pwd)
libs=${LIBS:-json-c}
for lib in $libs; do
    case "$lib" in
        json-c)
            "$root/json-c/prepare.sh"
            "$root/json-c/run.sh"
            ;;
        *)
            printf 'Unsupported library: %s\n' "$lib" >&2
            exit 1
            ;;
    esac
done
