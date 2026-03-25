#!/usr/bin/env bash
# Run in Terminal.app from this folder. Pushes to:
#   https://github.com/HTG2026/FPFO1
set -euo pipefail

ORIGIN_URL="${ORIGIN_URL:-https://github.com/HTG2026/FPFO1.git}"

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

DL="${HOME}/Downloads/files"
for f in 02_homepage_sections.liquid 04_media_kit_page.html; do
  if [[ -f "${DL}/${f}" ]]; then
    cp "${DL}/${f}" "${ROOT}/shopify-source/${f}"
    echo "Updated shopify-source/${f} from Downloads/files"
  else
    echo "Note: ${DL}/${f} not found (ok if those files are already in shopify-source)."
  fi
done

if [[ ! -d .git ]]; then
  git init -b main
fi

git add -A
if git diff --staged --quiet && git diff --quiet 2>/dev/null; then
  echo "Nothing new to commit."
else
  git commit -m "Initial commit: FPFO static preview and Shopify bundle" || true
fi

git branch -M main

if git remote get-url origin &>/dev/null; then
  git remote set-url origin "${ORIGIN_URL}"
  echo "Remote origin → ${ORIGIN_URL}"
else
  git remote add origin "${ORIGIN_URL}"
fi

echo "Pushing to ${ORIGIN_URL} (branch main)…"
git push -u origin main
