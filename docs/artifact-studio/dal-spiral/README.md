# Leander · Briar Ring (BAS-BRR-R01)

Reference: a Turkish shop's "Dal Spiral" ring (form only, `ref/`; their maker stamp was blurred out of
the crop before it was used as a reference). Nothing of theirs is reused.

## Status (2026-12-08)

- Etsy draft **4635040451** (Leander, Rings, category 1239), created via Alura; 243 options, 10 images (order fixed after upload), 1080p video. Alura listing score 100.
- Panel row `BAS-BRR-R01` linked to 4635040451; migration 0201 applied via pg_net (md5 2cbf0e04…), 243 variants, 10 images, variant seal b4005ab9… matches.
- Etsy grid uses 2 dropdowns (Metal × Ring Size), the Alura limit.

## Sizes (Turkey → USA)

The reference sells Turkish sizes 5 to 20 (inner circumference in mm minus 40, so 45-60 mm ≈ US 3 to
US 9.5). Leander uses its standard grid instead: US 3 to 16 with half sizes, 10K/14K/18K ×
yellow/white/rose = 243 options. Slim band: usual size.

## Price

`list = ceil((cost + 22.45) / (0.75 × 0.805))`, cost = fine gold × spot (3774.64 USD/oz) + 130 labour
+ 50 assembly; the 25% shop-wide sale still leaves 10% of the buyer's payment on every variant
(asserted in `catalog.py`). 14K US 7: 1.63 g, $527. Ranges: 10K $436–506, 14K $493–604, 18K $566–726.
**Grams:** the reference lists 1.57 g in 14K; the band model (1.1 mm wall, 1.9 mm effective width with
the spurs) gives 1.56 g at US 6 and scales with circumference. No maker quote.

## Images (Leander visual language)

- 01 hero on warm grey stone (#9D938B), then 02–10 in one colour world, deep forest green #2E3F2F.
- 10 generations, 20 credits: hero + 9 gallery frames, all accepted first pass. Prompts and job ids
  in `images/jobs.json`.
- Video: 10 s silent, four cuts (macro glide, half orbit beside a river stone, putting it on, hand at
  the collarbone), Seedance 2.5 at 720p with hero crop + 07 + 02 as references, upscaled locally to
  1080×1080. 70 credits.

## Files

- `catalog.py` → `catalog.json`; `gen_migration.py` → `supabase/migrations/0201_leander_briar_ring.sql` + `seal.json`
- `images/` originals (jpg) and prompts; served copies in `public/artifact/briar/R01/`
- `video/leander-briar-ring.mp4`
