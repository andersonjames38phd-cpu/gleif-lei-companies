#!/usr/bin/env bash
# LEI Company Lookup - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~gleif-lei-companies"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. New UK funds this month (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \
  -H "Content-Type: application/json" \
  -d '{
    "countries": [
      "GB"
    ],
    "category": "FUND",
    "registeredWithinDays": 30,
    "maxResults": 200
  }'

# 2. New US entities this week (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \
  -H "Content-Type: application/json" \
  -d '{
    "countries": [
      "US"
    ],
    "registeredWithinDays": 7,
    "maxResults": 500
  }'

# 3. Look up LEI codes (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \
  -H "Content-Type: application/json" \
  -d '{
    "leis": [
      "5493001KJTIIGC8Y1R12"
    ],
    "registeredWithinDays": 0
  }'
