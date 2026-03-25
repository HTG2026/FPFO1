#!/usr/bin/env bash
# Populate shopify-source/01–04 from assets + ~/Downloads/files (run from anywhere).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEST="$ROOT/shopify-source"
DL="${HOME}/Downloads/files"

cp "$ROOT/assets/theme.css" "$DEST/01_theme_css.css"
echo "Wrote $DEST/01_theme_css.css"

for f in 02_homepage_sections.liquid 03_product_page.liquid 04_media_kit_page.html; do
  src="$DL/$f"
  if [[ -f "$src" ]]; then
    cp "$src" "$DEST/$f"
    echo "Copied $f from Downloads/files"
  else
    echo "Skip $f (not found at $src)"
  fi
done

echo "Done."
