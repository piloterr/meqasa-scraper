#!/usr/bin/env bash
# Meqasa Property API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./property.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/meqasa/property" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://meqasa.com/house-for-sale-at-East-Legon-Hills-472067
