#!/usr/bin/env bash
# extract_tokens.sh URL [OUT_FILE]
# Runs extract_tokens.js in the live page; writes JSON.
set -euo pipefail

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
URL="${1:?usage: extract_tokens.sh URL [OUT_FILE]}"
OUT="${2:-/dev/stdout}"

shot-scraper javascript "$URL" \
  -i "$SCRIPT_DIR/extract_tokens.js" \
  -o "$OUT"
