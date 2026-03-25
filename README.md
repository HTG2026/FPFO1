# FPFO site (For Panthers Fans Only)

Static HTML preview of the storefront styling plus Shopify paste-in assets (Liquid, CSS, media kit HTML).

## Layout

- **`index.html`**, **`product.html`**, **`media-kit.html`** — open locally in a browser to preview layout (add images under `images/` per `images/PHOTOS.txt`).
- **`assets/`** — `theme.css` (Shopify global CSS twin) and `site.css` for the static pages.
- **`shopify-source/`** — files meant to be pasted or adapted in Shopify Admin (see `00_INSTRUCTIONS.txt`). Run `bash shopify-source/sync-shopify-files.sh` once if `01`–`04` are missing; it copies from `assets/theme.css` and `~/Downloads/files/`.
- **`shopify-bundle/`** — go-live checklist and notes.

## GitHub

Repository: **[HTG2026/FPFO1](https://github.com/HTG2026/FPFO1)** (`https://github.com/HTG2026/FPFO1.git`). See **`GITHUB_SETUP.txt`** or run **`./push-to-github-FPFO.sh`** from **Terminal.app** to commit and push (GitHub login required on your machine).

## Shopify reminder

Upload **`fpfo-hero.jpg`** (and product images as needed) to **Theme → Assets**. If Custom CSS rejects `@import` for fonts, paste the Google Fonts `<link>` tags into `layout/theme.liquid` and omit the `@import` line from pasted CSS.
