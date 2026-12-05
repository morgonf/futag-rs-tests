#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")" && pwd)
version=json-c-0.18-20240915
source_root="$root/json-c-$version"
futag_llvm=${FUTAG_LLVM:-"$root/../.tools/futag-llvm"}
archive="$root/$version.tar.gz"
if [ ! -f "$archive" ]; then
    wget -O "$archive" "https://github.com/json-c/json-c/archive/refs/tags/$version.tar.gz"
fi
if [ ! -d "$source_root" ]; then
    tar -xf "$archive" -C "$root"
fi
mkdir -p "$source_root/.futag-analysis" "$source_root/.futag-build" "$source_root/.futag-install"
if [ "${FUTAG_USE_UPSTREAM_ANALYSIS:-1}" = 1 ]; then
    cp "$root/futag-analysis-result.json" "$source_root/.futag-analysis/futag-analysis-result.json"
    original=/home/thientc/Futag-tests/json-c/json-c-json-c-0.18-20240915
    sed -i "s|$original|$source_root|g" "$source_root/.futag-analysis/futag-analysis-result.json"
    cmake -S "$source_root" -B "$source_root/.futag-build" -DCMAKE_C_COMPILER="$futag_llvm/bin/clang" -DCMAKE_EXPORT_COMPILE_COMMANDS=ON -DDISABLE_WERROR=ON
    cmake --build "$source_root/.futag-build" --parallel "${PROCESSES:-16}"
fi
