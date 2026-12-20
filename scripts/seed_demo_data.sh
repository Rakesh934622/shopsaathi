#!/usr/bin/env bash
set -euo pipefail

API_URL="${API_URL:-http://localhost:8080}"

echo "Seeding Sri Lakshmi Kirana Store (Raju garu)..."
curl -sS -X POST "${API_URL}/onboarding/loadStarterPack" \
  -H "Content-Type: application/json" \
  -d '{"shopName":"Sri Lakshmi Kirana Store","ownerName":"Raju garu","language":"te"}' || true

echo ""
echo "Demo seed complete."
