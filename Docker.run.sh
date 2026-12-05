#!/usr/bin/env bash
set -euo pipefail
docker run --rm --network=host futag-rs-tests:latest
