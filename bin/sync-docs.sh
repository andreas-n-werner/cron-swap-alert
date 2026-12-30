#!/usr/bin/env bash
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
MAX_CONCURRENCY="${MAX_CONCURRENCY:-33452}"
