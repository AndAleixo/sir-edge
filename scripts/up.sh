#!/usr/bin/env bash
# Subir sir-edge (Caddy). Correr na VPS dentro do repo.
set -euo pipefail
cd "$(dirname "$0")/.."

echo "→ sir-edge · git pull"
git pull

if [[ ! -f .env ]]; then
  echo "error: missing .env — cp .env.example .env && edit" >&2
  exit 1
fi

set -a
# shellcheck disable=SC1091
source .env
set +a

: "${CADDY_EMAIL:?Set CADDY_EMAIL in .env}"
: "${RELAY_APP_DOMAIN:?Set RELAY_APP_DOMAIN in .env}"
: "${RELAY_ROOT_DOMAIN:?Set RELAY_ROOT_DOMAIN in .env}"
: "${LEARN_APP_DOMAIN:?Set LEARN_APP_DOMAIN in .env}"
: "${LEARN_ROOT_DOMAIN:?Set LEARN_ROOT_DOMAIN in .env}"

docker network inspect sir_edge >/dev/null 2>&1 || docker network create sir_edge

echo "→ docker compose up -d"
docker compose up -d
docker compose ps
echo "→ done · logs: docker compose logs -f caddy"
