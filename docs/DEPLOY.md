# Deploy Sir Edge (DigitalOcean)

One Droplet, two products: **sir-edge** owns `80`/`443`. **sir-relay** and **sir-learn** attach to `sir_edge` and expose nothing public except via Caddy.

## 1. DNS

Same Droplet IP for both domains:

| Host | Product |
| --- | --- |
| `app.sirrelay.com`, `@`, `www`, `analytics` | SRelay |
| `app.sirlearn.com`, `@`, `www`, `analytics` | SLearn |

## 2. Network (once)

```bash
docker network create sir_edge
```

## 3. Edge

```bash
cd ~/sir-edge
git pull   # or clone
cp .env.example .env
# set CADDY_EMAIL, RELAY_*, LEARN_*
docker compose up -d
docker compose logs -f caddy
```

## 4. Apps

Each product: use `docker-compose.edge.yml` (no app Caddy on 80/443; aliases `sirrelay-*` / `slearn-*` on `sir_edge`).

Order: postgres/apps first is fine; Caddy returns 502 until upstreams exist, then recovers.

## 5. Updates

```bash
cd ~/sir-edge && git pull && docker compose up -d
```

Certificates live in the `sir-edge` volume `caddy_data`. Do not delete it casually.
