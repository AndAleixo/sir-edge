#!/usr/bin/env bash
# Reload Caddy after Caddyfile / .env domain changes (no full image rebuild).
set -euo pipefail
source "$(dirname "$0")/_common.sh"
require_edge_env

echo "→ sir-edge · git pull"
git pull

echo "→ recreate caddy (pick up Caddyfile + .env)"
"${COMPOSE[@]}" up -d --force-recreate --no-deps caddy
"${COMPOSE[@]}" ps
echo "→ done · logs: bash scripts/env/logs.sh"
