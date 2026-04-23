#!/usr/bin/env bash
# capture.sh URL [OUT_DIR]
# Writes 5 retina PNGs (desktop/tablet/mobile full-page + desktop/mobile hero).
# Override settle time with WAIT_MS=4000 for slow / animated sites.
set -euo pipefail

URL="${1:?usage: capture.sh URL [OUT_DIR]}"
OUT_DIR="${2:-./captures}"
WAIT_MS="${WAIT_MS:-1500}"

mkdir -p "$OUT_DIR"

# filename-safe slug derived from host + path
SLUG=$(printf '%s' "$URL" \
  | sed -E 's#^https?://##; s#/+$##; s#[^A-Za-z0-9._-]+#_#g' \
  | cut -c1-60)
SLUG="${SLUG:-site}"

shot() {
  # $1 = label, remaining = shot-scraper flags
  local label="$1"; shift
  local out="$OUT_DIR/${SLUG}__${label}.png"
  echo "→ $out"
  shot-scraper "$URL" -o "$out" --retina --wait "$WAIT_MS" "$@"
}

shot desktop_full --width 1440
shot tablet_full  --width 768
shot mobile_full  --width 390
shot desktop_hero --width 1440 --height 900
shot mobile_hero  --width 390  --height 844

echo
echo "Done. Files:"
ls -1 "$OUT_DIR"/${SLUG}__*.png
