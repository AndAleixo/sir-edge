# Deploy Sir Edge (DigitalOcean)

One Droplet, two products: **sir-edge** owns `80`/`443`. **sir-relay** and **sir-learn** attach to `sir_edge` and expose nothing public except via Caddy.

## 1. DNS

Same Droplet IP for both domains:

| Host | Product |
| --- | --- |
| `app.sirrelay.com`, `@`, `www`, `analytics` | SRelay |
| `app.sirlearn.com`, `@`, `www`, `analytics` | SLearn |

## 2. Edge

```bash
cd ~/sir-edge   # clone once if missing
cp .env.example .env
# set CADDY_EMAIL, RELAY_*, LEARN_*
bash scripts/env/prod-vps.sh
```

Creates `sir_edge` if missing, pulls, `up -d`.

## 3. Apps

Each product: `bash scripts/env/prod-vps.sh` (applies `docker-compose.edge.yml`).

Order: postgres/apps first is fine; Caddy returns 502 until upstreams exist, then recovers.

## 4. Day-to-day

| Script | When |
| --- | --- |
| `bash scripts/env/prod-vps.sh` | Deploy / ensure running (git pull + up -d) |
| `bash scripts/env/reload.sh` | After `Caddyfile` or domain `.env` changes |
| `bash scripts/env/logs.sh` | Follow Caddy logs |
| `bash scripts/env/down.sh` | Stop edge (keeps `caddy_data` + `sir_edge`) |

Certificates live in the volume `caddy_data`. Do not delete it casually.
