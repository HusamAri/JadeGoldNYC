# Leander · Meander Wire Ring (BAS-MWR-R01)

Reference: a Turkish shop's "Crossy Ring" (form only, `ref/`). Nothing of theirs is reused.

## Status (2026-12-08)

- Etsy draft **4635011075** (Leander, Rings, category 1239), created via Alura; 243 options, 10 images (order fixed after upload), 1080p video. Alura listing score 99.
- Panel row `BAS-MWR-R01` linked to 4635011075; migration 0200 applied via pg_net (md5 232d412d…), 243 variants, 10 images, variant seal 92c8ec32… matches (the generator now sorts by SKU, as the header states).
- Etsy grid uses 2 dropdowns (Metal × Ring Size), the Alura limit.

## Sizes (Turkey → USA)

The reference sells Turkish sizes 5 to 20 (inner circumference in mm minus 40, so 45-60 mm ≈ US 3 to
US 9.5). Leander uses its standard grid instead: US 3 to 16 with half sizes, 10K/14K/18K ×
yellow/white/rose = 243 options. The description advises a quarter to half size up (7 mm band).

## Price

`list = ceil((cost + 22.45) / (0.75 × 0.805))`, cost = fine gold × spot (3774.64 USD/oz) + 130 labour
+ 50 assembly; the 25% shop-wide sale still leaves 10% of the buyer's payment on every variant
(asserted in `catalog.py`). 14K US 7: 3.24 g, $717. Ranges: 10K $535–673, 14K $650–866, 18K $794–1109.
**Estimate:** grams are wire geometry (1.3 mm round wire, path 3.09 × circumference); no maker quote.
Cross-check: the reference prices this ring 1.31× its zig zag ring; these grams are 1.30× the Stepped Bar's.

## Images (Leander visual language)

- 01 hero on warm grey stone (#9D938B), then 02–10 in one colour world, deep teal #1F4A4C.
- 10 generations, 20 credits: hero + 9 gallery frames, all accepted first pass. The ring sits on the
  centre finger in 02/04/05 (accepted as editorial: the product promises no finger); 04 is a sculpted
  hand form, which fits the plinth brief. Prompts and job ids in `images/jobs.json`.
- Video: 10 s silent, four cuts (macro glide, half orbit, putting it on, hand at the collarbone),
  Seedance 2.5 at 720p with hero crop + 06 + 02 as references, upscaled locally to 1080×1080.
  70 credits, 100% cashback.

## Files

- `catalog.py` → `catalog.json`; `gen_migration.py` → `supabase/migrations/0200_leander_meander_wire_ring.sql` + `seal.json`
- `images/` originals (jpg) and prompts; served copies in `public/artifact/meander-wire/R01/`
- `video/leander-meander-wire-ring.mp4`
