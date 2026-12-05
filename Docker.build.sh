#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")" && pwd)
"$root/get-Futag.sh"
docker build --network=host -t futag-rs-tests:latest "$@" "$root"
