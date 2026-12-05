#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")" && pwd)
version=v3.0.2
target=x86_64-unknown-linux-gnu
mkdir -p "$root/.tools"
cd "$root/.tools"
base="futag-${version}-${target}"
curl -fLO "https://github.com/morgonf/futag-rs/releases/download/${version}/${base}.tar.gz"
curl -fLO "https://github.com/morgonf/futag-rs/releases/download/${version}/${base}.tar.gz.sha256"
sha256sum -c "${base}.tar.gz.sha256"
tar -xzf "${base}.tar.gz"
ln -sfn "$base" futag-bin
curl -fLO "https://github.com/ispras/Futag/releases/download/v3.0.0/futag-llvm18.u24.latest.tar.xz"
tar -tf futag-llvm18.u24.latest.tar.xz >/dev/null
tar -xf futag-llvm18.u24.latest.tar.xz
printf 'export FUTAG_BIN="%s/futag-bin/futag"\n' "$root/.tools"
printf 'export FUTAG_LLVM="%s/futag-llvm"\n' "$root/.tools"
