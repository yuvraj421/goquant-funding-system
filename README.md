# GoQuant Funding Rate System (Online-ready)

> One-click online dev via **GitHub Codespaces** or **Gitpod** — no local installs needed.

## Quick Start (GitHub Codespaces)
1. Push this folder to a GitHub repo (or upload the provided ZIP).
2. Click **Code → Codespaces → Create codespace on main**.
3. Wait for the devcontainer to build (installs Rust, Solana, Anchor).
4. Inside the Codespace terminal:
   ```bash
   docker compose up -d    # starts Postgres & Redis
   cd service && cargo run
   ```
5. Open the forwarded port **8080** in the browser.

## Quick Start (Gitpod)
1. Create a GitHub repo with this code.
2. Open `https://gitpod.io/#<your-repo-url>`
3. Gitpod will automatically run migrations and start the service.

## Endpoints
- REST: `GET /funding/current/:symbol`
- REST: `GET /funding/next-payment`
- WS:   `GET /ws` (JSON array every second)

## Demo data
- Set `ORACLE_MODE=mock` (default). The calculator updates every second for symbols in `SYMBOLS` env.

## Notes
- This bundle is designed for online environments. You can also run locally if you want.
- Generated on 2025-11-06T10:43:49.387283 UTC.
