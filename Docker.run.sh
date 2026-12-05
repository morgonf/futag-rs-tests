#!/usr/bin/env bash
set -euo pipefail
docker run --rm --network=host futag-rs-tests:latest ./json-c/smoke.sh
docker run --rm --network=host futag-rs-tests:latest ./libarchive/smoke.sh
