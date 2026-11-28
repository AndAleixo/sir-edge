# Sir Edge

Shared **Caddy** edge for Sir products on one Droplet: TLS + reverse proxy by hostname.

```
Internet → sir-edge (Caddy :443)
              ├─ app.sirrelay.com      → sirrelay-app:3000
              ├─ analytics.sirrelay.com → sirrelay-umami:3000
              ├─ app.sirlearn.com       → slearn-app:3000
              └─ analytics.sirlearn.com → slearn-umami:3000
```

Apps join the external Docker network `sir_edge` with fixed aliases. They do **not** publish 80/443 when using the edge.

## Quick start (Droplet)

```bash
# once
docker network create sir_edge

cd ~/sir-edge
cp .env.example .env   # edit domains + CADDY_EMAIL
docker compose up -d

# then each app with its edge compose (see their docs):
#   ~/sir-relay  → docker compose -f docker-compose.yml -f docker-compose.edge.yml up -d
#   ~/slearn     → SHARED_WITH_EDGE=1 bash scripts/env/prod-vps.sh
```

## Layout

| File | Role |
| --- | --- |
| `Caddyfile` | Hostnames → container aliases |
| `docker-compose.yml` | Caddy only |
| `.env.example` | Domains + ACME email |

Secrets: none in this repo (only public hostnames). Keep `.env` on the server.

Deploy notes: [docs/DEPLOY.md](./docs/DEPLOY.md).
