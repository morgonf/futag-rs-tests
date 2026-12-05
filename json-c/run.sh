#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")" && pwd)
source_root="$root/json-c-json-c-0.18-20240915"
futag_bin=${FUTAG_BIN:-futag}
futag_llvm=${FUTAG_LLVM:-"$root/../.tools/futag-llvm"}
results="$root/../results/json-c"
mkdir -p "$results"
for backend in memcpy fdp; do
    output="futag-fuzz-drivers-$backend"
    if [ "$backend" = memcpy ]; then
        wrappers=${MAX_WRAPPERS:-1000}
    else
        wrappers=${MAX_WRAPPERS_FDP:-10}
    fi
    generate_args=(--library-root "$source_root" --backend "$backend" --output "$output" --max-wrappers "$wrappers")
    if [ -n "${FROM_LIST:-}" ]; then
        generate_args+=(--from-list "$FROM_LIST")
    fi
    "$futag_bin" generate "${generate_args[@]}" > "$results/$backend-generate.json"
    "$futag_bin" compile --library-root "$source_root" --futag-llvm "$futag_llvm" --output "$output" --workers "${PROCESSES:-16}" --keep-failed > "$results/$backend-compile.json"
done
printf 'backend\tsources\tcompiled\tfailed\n' > "$results/summary.tsv"
for backend in memcpy fdp; do
    base="$source_root/.futag-fuzz-drivers-$backend"
    sources=$(find "$base" -type f -name '*.cpp' | wc -l)
    compiled=$(find "$base" -type f -name '*.out' | wc -l)
    printf '%s\t%s\t%s\t%s\n' "$backend" "$sources" "$compiled" "$((sources-compiled))" >> "$results/summary.tsv"
done
