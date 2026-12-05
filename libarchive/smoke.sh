#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")" && pwd)
target="$root/libarchive-3.7.7/.futag-fuzz-drivers-memcpy/archive_entry_set_pathname/archive_entry_set_pathname.1/archive_entry_set_pathname.1.out"
results="$root/../results/libarchive"
mkdir -p "$results"
tmp=$(mktemp -d /tmp/futag-rs-libarchive-smoke-XXXXXX)
trap 'rm -rf "$tmp"' EXIT
printf 'archive' > "$tmp/input.txt"
set +e
ASAN_OPTIONS=detect_leaks=0 "$target" "$tmp/input.txt" > "$results/smoke.log" 2>&1
code=$?
set -e
printf 'target\texit_code\narchive_entry_set_pathname\t%s\n' "$code" > "$results/smoke.tsv"
printf 'archive_entry_set_pathname: %s\n' "$code"
exit "$code"
