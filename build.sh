#!/usr/bin/env bash
# Build Paseo desktop for Linux arm64 in Docker; artifacts land in ./out
set -euo pipefail
cd "$(dirname "$0")"
DOCKER_BUILDKIT=1 docker build --progress=plain --target artifacts --output type=local,dest=./out "$@" .
ls -la out
