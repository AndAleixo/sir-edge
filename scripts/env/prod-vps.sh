#!/usr/bin/env bash
# Prod VPS — git pull + ensure network + up -d. Reads .env from disk.
set -euo pipefail
source "$(dirname "$0")/_common.sh"
require_edge_env

echo "→ sir-edge · git pull"
git pull

ensure_network

echo "→ docker compose up -d"
"${COMPOSE[@]}" up -d
"${COMPOSE[@]}" ps
echo "→ done · reload config: bash scripts/env/reload.sh · logs: bash scripts/env/logs.sh"
