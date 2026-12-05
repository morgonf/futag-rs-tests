#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")" && pwd)
version=libarchive-3.7.7
source_root="$root/$version"
archive="$root/$version.tar.gz"
if [ ! -f "$archive" ]; then
    wget -O "$archive" "https://github.com/libarchive/libarchive/archive/refs/tags/v3.7.7.tar.gz"
fi
if [ ! -d "$source_root" ]; then
    tar -xf "$archive" -C "$root"
fi
