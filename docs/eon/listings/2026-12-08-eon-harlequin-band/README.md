# EON Harlequin band (2026-12-08)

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

## Structure (proposal)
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
on a book, 06 white gold, 07 rose gold, 08 hand with a ribbed glass by a curtain, 09 prism light, 10 three colours.
Then the shop's existing Ring Size and Inside Engraving cards, and the real photo once a piece exists.
Video: seedance_2_5 omni_reference, 10 s, 1:1, silent, four cuts (macro glide, half orbit beside the aqua glass,
slipping it on, hand by the curtain), refs 01 + 02 + 05, 720p upscaled to 1080. Cost: 2 credits per image, 70 for
the video (quoted 2026-12-08); balance 5,474.

## Open
- Maker: price for the harlequin pattern (cut lines + frosted ground), whether 1.5 mm holds the recessed field.
- Etsy policy: at least one unedited real photo of a made piece before the listing goes live (playbook 04).
