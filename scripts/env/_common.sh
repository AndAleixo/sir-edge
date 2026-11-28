#!/usr/bin/env bash
# Shared helpers for scripts/env/*.sh — source, do not execute.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$ROOT"

COMPOSE=(docker compose)

require_env() {
  if [[ ! -f .env ]]; then
    echo "error: missing .env — cp .env.example .env && edit" >&2
    exit 1
  fi
}

envfile_get() {
  local key=$1
  local line
  line="$(grep -E "^${key}=" .env | tail -n1 || true)"
  if [[ -z "$line" ]]; then
    printf '%s' ""
    return 0
  fi
  printf '%s' "${line#"${key}="}"
}

envfile_require() {
  local key=$1
  local value
  value="$(envfile_get "$key")"
  if [[ -z "$value" ]]; then
    echo "error: set ${key} in .env" >&2
    exit 1
  fi
  printf '%s' "$value"
}

require_edge_env() {
  require_env
  envfile_require CADDY_EMAIL >/dev/null
  envfile_require RELAY_APP_DOMAIN >/dev/null
  envfile_require RELAY_ROOT_DOMAIN >/dev/null
  envfile_require LEARN_APP_DOMAIN >/dev/null
  envfile_require LEARN_ROOT_DOMAIN >/dev/null
}

ensure_network() {
  docker network inspect sir_edge >/dev/null 2>&1 || docker network create sir_edge
}
