#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")" && pwd)
source_root="$root/json-c-json-c-0.18-20240915"
futag_bin=${FUTAG_BIN:-futag}
futag_llvm=${FUTAG_LLVM:-"$root/../.tools/futag-llvm"}
results="$root/../results/json-c"
mkdir -p "$results"
FUTAG_USE_UPSTREAM_ANALYSIS=0 "$root/prepare.sh"
"$futag_bin" build --library-root "$source_root" --futag-llvm "$futag_llvm" --processes "${PROCESSES:-16}" --clean > "$results/build.json"
