# EON Harlequin band (2026-12-08)

## Status (2026-12-08)
- **Etsy draft 4635553966** (EONFineJewelry, Wedding Bands 1247, section Textured Gold Bands), created through Alura
  (`create_my_listing`, change `chn_01M9BMX1MEMRBYDQRNP441A6X0`, request id `88cf8305…`): 225 options (Metal 514 ×
  Ring Size 513), 12 images (10 frames + the shop's Ring Size and Inside Engraving cards), the 10 s video, 11
  attributes, the two engraving questions copied from 4560186803. Draft only; publishing is the owner's call (Etsy
  wants an unedited real photo first, playbook 04).
- Image order: Alura uploaded the ten frames in parallel (all rank 1, 02 first), as with GKS7. One
  `update_my_listing` call (owner approved, change `chn_01M9BN65TKFJZ0TS0P3YKG0B5M`) put 01..10 first and added the
  two cards as 11 and 12 (create takes at most 10 images). Etsy ranks 1..12, primary image = 01 hero; the order was
  checked by content (Etsy copies vs repo files at 64 px grey: best ≤ 0.12, next ≥ 33).
- Read-back: title, description (Alura `description_version` = sha256[:32] of the sent text, `a35a359a…`), tags,
  materials, category, section, shipping/return/processing profiles (3-5 days), quantity 4,500 = 225 × 20,
  `product_count` 225 and the first 15 products exact. No Alura read returns all 225 offerings: the full comparison
  waits for the panel's own Etsy read (`ops/price-sync?detail=1`) once Supabase is unrestricted.
- Panel: `EON-HQ6` (`1d702840…`), migration **0203** applied with `apply_migration` from the compact equivalent
  (`apply_0203_compact.sql`, the same rows built from the axes); live seals = generator seals (variants 225
  `a60e96ba…`, description `806a3772…`, tags `56695677…`, gallery 12 `b159b0f1…`). Linked to 4635553966 with the
  `draftTransfer` lock (sending → created) and one `etsy.listing_create` audit row. Gallery rows point at
  `public/eon/harlequin-hq6/01..12.jpg`, live after this PR's prod deploy.

Owner: "now start with new listing" + the TDN Stores link (TL282008 "Muse 6mm Wide Diamond Pattern Wedding Ring"),
then "create visuals and a video for etsy listing like leander listings". The link as sent returned 404
(`designer-wedding-nowrings`); the page lives at `/rings/designer-wedding-rings/...`. Form only: nothing of TDN's
is reused, and neither its product name nor its watermark goes into our files or prompts.

## Design (read from the three 700 px renders)
- 6 mm flat band, polished comfort-fit inside. Across the face: a narrow mirror-polished rail on each edge (~1 mm,
  with a small polished step at the outer edge), a fine dark groove, and a recessed centre field (~58% of the face,
  ~3.5 mm).
- The field carries one continuous row of rhombus shapes (squares turned 45 degrees, about as tall as the field is
  wide, point to point), outlined by fine cut lines: smooth bright rhombuses, frosted matte triangles around them.
  This is a harlequin pattern. **No stones**: "diamond" on the TDN page names the shape.
- TDN options: 10K/14K/18K/platinum × white/yellow/rose, 1.6 or 2.0 mm thick, 4-8 mm (6 mm "most popular"),
  sizes 4-15 in quarters, finish "same as picture" or others.

## Structure (owner approved 2026-12-08: one 6 mm listing)
- One Etsy listing, opened with Alura (CLAUDE.md 2026-12-07, two variation axes at most): **Metal** (10K/14K/18K ×
  Yellow/White/Rose Gold, 9 values) × **Ring Size** (US 4-16 with halves, 25) = **225 variants**, 6 mm × 1.5 mm
  (EON single-colour band thickness). Other widths would need separate listings.
- Name: "Harlequin" (the pattern's own name). The word "diamond" stays out of the title and tags: an Etsy search
  for "diamond pattern" returns stone-set rings, and a buyer must not read it as a stone claim (FTC).

## Price (`price_model.py`)
Grams: the engine's 1.5 mm table (`docs/eon/eon-weight-tables.json`, 6 mm), half sizes interpolated. Spot USD
3,769.41 (gold-api.com, 2026-12-08 18:31 UTC). No maker quote for this pattern.

| US | A: Willow formula (10K / 14K / 18K) | B: Cyber floor (10K / 14K / 18K) |
|---|---|---|
| 4 | 1,200 / 1,625 / 2,155 | 860 / 1,170 / 1,590 |
| 7 | 1,290 / 1,765 / 2,340 | 950 / 1,295 / 1,760 |
| 9 | 1,350 / 1,865 / 2,460 | 1,005 / 1,380 / 1,875 |
| 12 | 1,440 / 2,005 / 2,645 | 1,090 / 1,520 / 2,045 |
| 16 | 1,555 / 2,195 / 2,900 | 1,205 / 1,705 / 2,280 |

- **A** is EON's diamond-cut family formula (`scripts/eon/gen_willow_package.mjs`: (g + 1) × spot × fineness ×
  1.08 + $130 labour + $30, × 2.05, ÷ 0.75, up to $5) at today's spot. At US 9 it lands within 5% of Willow's live
  prices (1,306 / 1,837 / 2,468). Organic contribution at today's gold $360-696, worst Offsite $260-596.
- **B** is the Cyber floor itself (grams × 1.15, +1 g casting loss, × 1.08, labour max($100, $23/g), $30, 10%
  contribution, worst Offsite at break-even, stress spot $4,160). At today's gold: organic $130-277, worst Offsite
  $33-177.
- A ≥ floor on all 75 karat × size cells (asserted). The three colours share their karat's price.
- **Owner chose A** (2026-12-08); `catalog.py` prices every variant with it (14K Yellow US 9: 5.80 g, $1,865).

## Market
- EON siblings, 6 mm US 9 list: Tideline 1,215 / 1,560 / 2,230; Willow 1,306 / 1,837 / 2,468; Diamond Cut
  Crosshatch 1,319 / - / 2,541; Laurel Cross 1,540 / 2,165 / 2,910; Beveled Milgrain 955 / 1,270 / 1,854.
- TDN: 10K $345 at 6 mm, US 9 $358.64 (14K +$87.20, 18K +$213.60). That is at or below the melt value of the
  band's gold, so not a usable market price.
- Etsy (translate proxy, 2026-12-08), from-prices of the narrowest widths: 14K geometric/diamond-cut bands $271
  (DiaFineJewelry), $331 (BrizaCollections, 6 mm option), $508 (OliviaMooreJewelry), $635 (solidgoldbands, 10K-18K).

## Images and video (EON visual language)
`images/prompts.py` → `prompts.json`, `PROMPTS-REVIEW.md`. Mediterranean daylight world; one listing, three metals,
each frame with its metal's accent (yellow aqua and butter, white aqua sea glass, rose dusty rose and mauve).
10 frames: 01 hero (upright, aqua glass block, caustics), 02 pattern macro, 03 fingertip pinch, 04 round pad, 05 hand
on a book, 06 white gold, 07 rose gold, 08 hand with a ribbed glass by a curtain, 09 prism light, 10 three colours;
11 and 12 are the shop's existing Ring Size and Inside Engraving cards (copied from 4560186803; the Width Guide card
shows 2-8 mm and is left out of a 6 mm only listing). The real photo goes last once a piece exists.
- 12 generations, 24 credits: hero, nine frames in two waves, two retakes. **03 v1** returned the black and white
  render itself (silver ring on white, logo marks with the word "diamond", no hand); retaken with a tight crop of the
  accepted hero (`ref/ref-hero-band-crop.jpg`) as the only reference and a fuller scene sentence. **08 v1** was
  judged too wide on the hand by eye; calibrated against the owner's reference listing it was inside its range
  (gold-blob short/long 0.46; 4560186803 hand photos 0.38-0.50), so v2 (0.39) was kept for the hero-matched gold, not
  for a defect. Runs, QA and both retake prompts: `images/jobs.json`. 04/07 (round pad) and 01/09 (upright by a glass
  block) repeat a layout by design (approved prompts).
- Video `video/eon-harlequin-band.mp4`: seedance_2_5 omni_reference, 10 s, silent, refs 01 + 02 + 05, delivered
  960×960, upscaled to 1080×1080 (lanczos, x264 crf 18), 70 credits. Cuts at 2.29 / 4.79 / 7.00 s; the band ends on the
  left ring finger; same rails and rhombus row in every cut.
- Total 94 credits; balance 5,474 → 5,380 (no other spend in between).

## Files
- `price_model.py` (rule A and the Cyber floor), `catalog.py` → `catalog.json` (text, 225 variants, attributes,
  personalization, alt texts; asserts), `gen_migration.py` → `supabase/migrations/0203_eon_harlequin_band.sql` +
  `apply_0203_compact.sql` + `seal.json` + `seal_query.sql`, `alura_payload.py` → `alura-create.json` (+
  `alura-cards.json`, `alura-dryrun-sample.json`).
- `images/` originals, `images/media.json` (public copies, md5 equal), served copies `public/eon/harlequin-hq6/`.

## Open
- Maker: price for the harlequin pattern (cut lines + frosted ground), whether 1.5 mm holds the recessed field.
- Etsy policy: at least one unedited real photo of a made piece before the listing goes live (playbook 04).
- Full 225-offering read-back on Etsy (panel `price-sync?detail=1`) once Supabase is unrestricted.
- Band color attribute takes one value on Etsy: set to Yellow (the hero metal).
