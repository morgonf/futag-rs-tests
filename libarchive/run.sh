#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")" && pwd)
source_root="$root/libarchive-3.7.7"
futag_bin=${FUTAG_BIN:-futag}
futag_llvm=${FUTAG_LLVM:-"$root/../.tools/futag-llvm"}
results="$root/../results/libarchive"
mkdir -p "$results"
output="futag-fuzz-drivers-memcpy"
"$futag_bin" generate --library-root "$source_root" --backend memcpy --output "$output" --from-list "$root/targets.json" --max-wrappers "${MAX_WRAPPERS:-1}" > "$results/memcpy-generate.json"
"$futag_bin" compile --library-root "$source_root" --futag-llvm "$futag_llvm" --output "$output" --workers "${PROCESSES:-16}" --keep-failed --extra-include "$source_root/libarchive" > "$results/memcpy-compile.json"
base="$source_root/.futag-fuzz-drivers-memcpy"
sources=$(find "$base" -type f -name '*.cpp' | wc -l)
compiled=$(find "$base" -type f -name '*.out' | wc -l)
printf 'backend\tsources\tcompiled\tfailed\nmemcpy\t%s\t%s\t%s\n' "$sources" "$compiled" "$((sources-compiled))" > "$results/summary.tsv"
