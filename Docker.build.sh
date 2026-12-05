#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")" && pwd)
docker build --network=host -t futag-rs-tests:latest "$root"
