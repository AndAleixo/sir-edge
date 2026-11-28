#!/usr/bin/env bash
# Subir sir-edge (Caddy). Correr na VPS dentro do repo.
# Reads .env from disk — Compose loads it; no shell exports.
set -euo pipefail
cd "$(dirname "$0")/.."

echo "→ sir-edge · git pull"
git pull

if [[ ! -f .env ]]; then
  echo "error: missing .env — cp .env.example .env && edit" >&2
  exit 1
fi

envfile_require() {
  local key=$1
  local line value
  line="$(grep -E "^${key}=" .env | tail -n1 || true)"
  value="${line#"${key}="}"
  if [[ -z "$line" || -z "$value" ]]; then
    echo "error: set ${key} in .env" >&2
    exit 1
  fi
}

envfile_require CADDY_EMAIL
envfile_require RELAY_APP_DOMAIN
envfile_require RELAY_ROOT_DOMAIN
envfile_require LEARN_APP_DOMAIN
envfile_require LEARN_ROOT_DOMAIN

docker network inspect sir_edge >/dev/null 2>&1 || docker network create sir_edge

echo "→ docker compose up -d"
docker compose up -d
docker compose ps
echo "→ done · logs: docker compose logs -f caddy"
