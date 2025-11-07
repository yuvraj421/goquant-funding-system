#!/usr/bin/env bash
set -euo pipefail

echo "[post-create] Installing Solana + Anchor (lightweight for demo)"
# Solana (minimal for building clients; validator not required for mock demo)
sh -c "$(curl -sSfL https://release.solana.com/stable/install)"
export PATH="$HOME/.local/share/solana/install/active_release/bin:$PATH"

# Anchor (cargo)
cargo install --locked anchor-cli --version 0.29.0 || true

echo "[post-create] Creating default solana keypair (if missing)"
mkdir -p ~/.config/solana
if [ ! -f ~/.config/solana/id.json ]; then
  solana-keygen new --no-bip39-passphrase -s -o ~/.config/solana/id.json
fi

echo "[post-create] Done. You can now run docker compose for Postgres/Redis and `cargo run` in service/."
