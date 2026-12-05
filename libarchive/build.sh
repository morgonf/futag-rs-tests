#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")" && pwd)
source_root="$root/libarchive-3.7.7"
futag_bin=${FUTAG_BIN:-futag}
futag_llvm=${FUTAG_LLVM:-"$root/../.tools/futag-llvm"}
results="$root/../results/libarchive"
mkdir -p "$results"
"$root/prepare.sh"
"$futag_bin" build --library-root "$source_root" --futag-llvm "$futag_llvm" --processes "${PROCESSES:-16}" --clean > "$results/build.json"
