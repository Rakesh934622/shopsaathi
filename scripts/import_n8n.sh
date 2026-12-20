#!/usr/bin/env bash
# Imports all ShopSaathi workflows into the running n8n container and activates them.
set -euo pipefail

docker compose exec -T n8n n8n import:workflow --separate --input=/workflows
docker compose exec -T n8n n8n update:workflow --all --active=true
docker compose restart n8n

echo "n8n workflows imported and activated. Open http://localhost:5678 to add credentials."
