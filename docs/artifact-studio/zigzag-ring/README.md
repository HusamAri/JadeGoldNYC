# Leander · Stepped Bar Ring (BAS-SBR-R01)

Reference: a Turkish shop's "Ince Zig Zag Yuzuk" (form only, `ref/`; their maker stamp was blurred out
of the crop before it was used as a reference). Nothing of theirs is reused.

## Sizes (Turkey → USA)

The reference sells Turkish sizes 5 to 20. A Turkish size is the inner circumference in mm minus 40,
so TR 5-20 = 45-60 mm ≈ US 3 to US 9.5. Leander uses its standard grid instead: US 3 to 16 with half
sizes, 10K/14K/18K × yellow/white/rose = 243 options.

## Price

`list = ceil((cost + 22.45) / (0.75 × 0.805))`, cost = fine gold × spot (3774.64 USD/oz) + 130 labour
+ 50 assembly. The 25% shop-wide sale still leaves 10% of the buyer's payment on every variant
(asserted in `catalog.py`). 14K US 7: about 2.49 g, $629. Ranges: 10K $488–596, 14K $577–745,
18K $687–933. **Estimate:** grams are strip geometry (mean width 3.2 mm, 1.0 mm wall); no maker quote yet.

## Images (Leander visual language)

- 01 hero on warm grey stone (#9D938B), then 02–10 in one colour world, deep plum #4E2A3F.
- 21 generations, 20 credits for images: hero, 9 gallery frames, 1 redo (06 macro v1 redesigned the
  ring as wide battlement bars and had stray fabric; v2 accepted). Prompts in `images/jobs.json`.
- Video: 10 s silent, four cuts (macro glide, half orbit, putting it on, hand at the collarbone),
  Seedance 2.5 at 720p, upscaled locally to 1080×1080. 70 credits, 100% cashback.

## Files

- `catalog.py` → `catalog.json`; `gen_migration.py` → `supabase/migrations/0199_leander_stepped_bar_ring.sql` + `seal.json`
- `images/` originals (jpg) and prompts; served copies in `public/artifact/stepped-bar/R01/`
- `video/leander-stepped-bar-ring.mp4`
