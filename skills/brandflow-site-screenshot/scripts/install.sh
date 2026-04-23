#!/usr/bin/env bash
# One-time install of shot-scraper + headless Chromium.
set -euo pipefail

if ! command -v shot-scraper >/dev/null 2>&1; then
  if command -v pipx >/dev/null 2>&1; then
    pipx install shot-scraper
  elif command -v uv >/dev/null 2>&1; then
    uv tool install shot-scraper
  else
    python3 -m pip install --user shot-scraper
  fi
fi

shot-scraper install
echo "shot-scraper ready: $(shot-scraper --version)"
