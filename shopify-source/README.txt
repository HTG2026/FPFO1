Shopify paste-in files (mirrors Downloads/files):

- 00_INSTRUCTIONS.txt — start here
- 01_theme_css.css — same bytes as ../assets/theme.css (sync script writes this)
- 02_homepage_sections.liquid
- 03_product_page.liquid
- 04_media_kit_page.html

If 01–04 are missing, from repo root run:

  bash shopify-source/sync-shopify-files.sh

That copies theme.css → 01 and pulls 02–04 from ~/Downloads/files/ when present.

Hero image in Liquid expects: fpfo-hero.jpg in Theme → Assets.
