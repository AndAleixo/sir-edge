#!/usr/bin/env bash
# Stop edge Caddy (apps keep running; sites go 502 until edge is back).
set -euo pipefail
source "$(dirname "$0")/_common.sh"

echo "→ sir-edge · down"
"${COMPOSE[@]}" down
echo "→ done · network sir_edge and volume caddy_data kept"
