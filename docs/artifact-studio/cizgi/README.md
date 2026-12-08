# Leander · Sliver Bar Ring (BAS-SLB-R01)

Reference: a Turkish shop's "Çizgi" ring (form only, `ref/`; their maker stamp was blurred out of the crop
before it was used as a reference). Nothing of theirs is reused.

## Status (2026-12-08)

- Etsy draft **4635582239** (Leander, Rings, category 1239 Stackable Rings), created via Alura; 243 options,
  10 images (order fixed after upload, hero first), 1080p video. Alura listing score 96.
- Panel row `BAS-SLB-R01` linked to 4635582239; migration 0204 applied via pg_net (md5 b76d3e3c…),
  243 variants, 10 images, variant seal f490b542… matches `seal.json`.

## Incidents (fixed)

- **SKU collision:** first SKU `BAS-SBR-R01` already belonged to the Stepped Bar Ring (Etsy 4634772129).
  The migration's guards blocked the product, variant and image writes, but the listing-id UPDATE hit the
  Stepped Bar row; it was restored to 4634772129 with a conditional UPDATE and verified. SKU renamed to
  `BAS-SLB-R01` (Etsy inventory SKUs replaced too), and `catalog.py` now asserts no other Leander package
  uses the same SKU.
- **Migration number:** 0203 was taken by EON Harlequin on main; renumbered to 0204.

## Price

`list = ceil((cost + 22.45) / (0.75 × 0.805))`, cost = fine gold × spot (3774.64 USD/oz) + 130 labour
+ 50 assembly; the 25% shop-wide sale still leaves 10% of the buyer's payment on every variant.
14K US 7: 1.40 g, $500. Ranges: 10K $425–478, 14K $475–559, 18K $539–661. Grams from the band model
(1.1 mm wall, 1.46 mm effective width) plus 0.15 g for the bar (about 9 × 1.6 mm). No maker quote.

## Images (Leander visual language)

- 01 hero on warm grey stone (one 2-credit edit removed a dent and background blocks), then 02–10 in one
  colour world, deep oxblood #5A1F24. Prompts and job ids in `images/jobs.json`.
- Video: 10 s silent, four cuts, 1080×1080, 70 credits.

## Files

- `catalog.py` → `catalog.json`; `gen_migration.py` → `supabase/migrations/0204_leander_sliver_bar_ring.sql`
- `images/` originals and prompts; served copies in `public/artifact/sliverbar/R01/`
- `video/leander-sliver-bar-ring.mp4`
