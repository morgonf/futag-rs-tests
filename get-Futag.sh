#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")" && pwd)
version=v3.1.0
target=x86_64-unknown-linux-gnu
mkdir -p "$root/.tools"
cd "$root/.tools"
if [ -n "${FUTAG_RS_BINARY:-}" ] || [ -n "${FUTAG_RS_SOURCE:-}" ]; then
    if [ -L futag-bin ]; then
        rm futag-bin
    fi
fi
if [ -n "${FUTAG_RS_BINARY:-}" ]; then
    mkdir -p futag-bin
    if [ "$FUTAG_RS_BINARY" != "$root/.tools/futag-bin/futag" ]; then
        cp "$FUTAG_RS_BINARY" futag-bin/futag
    fi
elif [ -n "${FUTAG_RS_SOURCE:-}" ]; then
    "${CARGO:-cargo}" build --release --locked --manifest-path "$FUTAG_RS_SOURCE/Cargo.toml"
    mkdir -p futag-bin
    cp "$FUTAG_RS_SOURCE/target/release/futag" futag-bin/futag
else
    base="futag-${version}-${target}"
    curl -fLO "https://github.com/morgonf/futag-rs/releases/download/${version}/${base}.tar.gz"
    curl -fLO "https://github.com/morgonf/futag-rs/releases/download/${version}/${base}.tar.gz.sha256"
    sha256sum -c "${base}.tar.gz.sha256"
    tar -xzf "${base}.tar.gz"
    ln -sfn "$base" futag-bin
fi
curl -fLO "https://github.com/ispras/Futag/releases/download/v3.0.0/futag-llvm18.u24.latest.tar.xz"
tar -tf futag-llvm18.u24.latest.tar.xz >/dev/null
tar -xf futag-llvm18.u24.latest.tar.xz
printf 'export FUTAG_BIN="%s/futag-bin/futag"\n' "$root/.tools"
printf 'export FUTAG_LLVM="%s/futag-llvm"\n' "$root/.tools"
