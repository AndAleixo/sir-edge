#!/usr/bin/env bash
# Follow Caddy logs.
set -euo pipefail
source "$(dirname "$0")/_common.sh"
require_env

"${COMPOSE[@]}" logs -f caddy
