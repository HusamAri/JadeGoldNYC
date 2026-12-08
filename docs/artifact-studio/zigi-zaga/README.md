# Leander · Reeded Ring (BAS-RDR-R01)

Reference: a Turkish shop's "Zigi Zaga" ring (form only, `ref/`; their maker stamp was blurred out of
the crop before it was used as a reference). Nothing of theirs is reused.

## Status (2026-12-08)

- Etsy draft **4635427425** (Leander, Rings, category 1239 Stackable Rings), created via Alura; 243 options,
  10 images (order fixed after upload, hero first), 1080p video. Alura listing score 100.
- Panel row `BAS-RDR-R01` linked to 4635427425; migration 0202 applied via pg_net (md5 1eccd3f9…),
  243 variants, 10 images, variant seal 555f97de… matches `gen_migration.py`.
- Etsy grid uses 2 dropdowns (Metal × Ring Size), the Alura limit.

## Sizes (Turkey → USA)

The reference sells Turkish sizes. Leander uses its standard grid instead: US 3 to 16 with half sizes,
10K/14K/18K × yellow/white/rose = 243 options. Slim band: usual size.

## Price

`list = ceil((cost + 22.45) / (0.75 × 0.805))`, cost = fine gold × spot (3774.64 USD/oz) + 130 labour
+ 50 assembly; the 25% shop-wide sale still leaves 10% of the buyer's payment on every variant
(asserted in `catalog.py`). 14K US 7: 1.51 g, $513. Ranges: 10K $428–494, 14K $482–584, 18K $548–698.
**Grams:** the reference lists 1.44 g in 14K at US 6; the band model (0.8 mm wall, 2.45 mm effective
width for the ribbed profile) is anchored to that and scales with circumference. No maker quote.

## Images (Leander visual language)

- 01 hero on warm grey stone, then 02–10 in one colour world, deep navy #1F2A44.
- 10 generations, 20 credits: hero + 9 gallery frames, all accepted first pass. Prompts and job ids
  in `images/jobs.json`.
- Video: 10 s silent, four cuts (macro glide, half orbit beside a river stone, slipping it on, hand at
  the collarbone), Seedance 2.5 at 720p with hero crop + 07 + 02 as references, upscaled locally to
  1080×1080. 70 credits. Contact-sheet QA: one ring, ribs consistent across cuts.

## Files

- `catalog.py` → `catalog.json`; `gen_migration.py` → `supabase/migrations/0202_leander_reeded_ring.sql`
- `images/` originals (jpg) and prompts; served copies in `public/artifact/reeded/R01/`
- `video/leander-reeded-ring.mp4`
