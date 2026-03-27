#!/usr/bin/env bash
set -euo pipefail

BASE_URL="${1:-http://localhost:3000}"

echo "[smoke] GET $BASE_URL/health"
curl -fsS "$BASE_URL/health" | head -c 300

echo
echo "[smoke] GET $BASE_URL/version"
curl -fsS "$BASE_URL/version" | head -c 300

echo
echo "Smoke test done."
