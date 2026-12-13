# Silver chains round 2 (S07 to S24), 2026-12-13

Source: Shopify store "EON Fine Jewelry", vendor burr, 9 chain models with photos that Leander did not carry.
Each model is one necklace listing and one bracelet listing: 18 Etsy drafts, 226 variants. Nothing is published.

## PLAN / state

- Catalog, prices, prompts: `catalog.py` (price = ceil((5.00 x g + 8.50 + 0.45) / 0.67875), grams from Shopify).
- Media: 180 images (nano_banana_2, 2k) and 18 videos (seedance_2_5), one generation each, 1,620 credits. Nothing regenerated.
- Etsy: created with Alura `create_my_listing` (payload from `payload.py`), then `image_changes.order`. Ids in `etsy.json`.
- Weak frames were left off Etsy (`exclude_slots` in each `media/Sxx/job.json`); the files stay in `public/artifact/silver/`.
- Videos trimmed without new credits: S20 (cut 3 removed), S14 (first two cuts, slowed 1.12x to 5.6 s).

| id | listing | Etsy draft | images | frames left off |
|---|---|---|---|---|
| S07 | Miami Cuban Chain Necklace | [4639377868](https://www.etsy.com/your/shops/me/listing-editor/edit/4639377868) | 10 | none |
| S08 | Mens Miami Cuban Bracelet | [4639384915](https://www.etsy.com/your/shops/me/listing-editor/edit/4639384915) | 8 | 04, 08 |
| S09 | Diamond Cut Bead Chain Necklace | [4639378840](https://www.etsy.com/your/shops/me/listing-editor/edit/4639378840) | 10 | none |
| S10 | Mens Diamond Cut Bead Bracelet | [4639385779](https://www.etsy.com/your/shops/me/listing-editor/edit/4639385779) | 8 | 04, 09 |
| S11 | Box Chain Necklace | [4639386203](https://www.etsy.com/your/shops/me/listing-editor/edit/4639386203) | 9 | 07 |
| S12 | Mens Box Chain Bracelet | [4639379988](https://www.etsy.com/your/shops/me/listing-editor/edit/4639379988) | 8 | 04, 08 |
| S13 | Double Link Chain Necklace | [4639380568](https://www.etsy.com/your/shops/me/listing-editor/edit/4639380568) | 9 | 08 |
| S14 | Mens Double Link Bracelet | [4639387499](https://www.etsy.com/your/shops/me/listing-editor/edit/4639387499) | 6 | 02, 04, 07, 08 |
| S15 | Flat Byzantine Chain Necklace | [4639387831](https://www.etsy.com/your/shops/me/listing-editor/edit/4639387831) | 9 | 06 |
| S16 | Mens Flat Byzantine Bracelet | [4639388237](https://www.etsy.com/your/shops/me/listing-editor/edit/4639388237) | 7 | 04, 06, 08 |
| S17 | Square Byzantine Chain Necklace | [4639388619](https://www.etsy.com/your/shops/me/listing-editor/edit/4639388619) | 8 | 07, 08 |
| S18 | Mens Square Byzantine Bracelet | [4639382370](https://www.etsy.com/your/shops/me/listing-editor/edit/4639382370) | 9 | 04 |
| S19 | Wide Bismarck Chain Necklace | [4639378745](https://www.etsy.com/your/shops/me/listing-editor/edit/4639378745) | 9 | 07 still life |
| S20 | Mens Wide Bismarck Bracelet | [4639372760](https://www.etsy.com/your/shops/me/listing-editor/edit/4639372760) | 8 | 06 macro, 07 still life |
| S21 | Rope and Bar Link Chain Necklace | [4639379753](https://www.etsy.com/your/shops/me/listing-editor/edit/4639379753) | 10 | none |
| S22 | Mens Rope and Bar Link Bracelet | [4639380127](https://www.etsy.com/your/shops/me/listing-editor/edit/4639380127) | 8 | 04 plinth, 08 gift box |
| S23 | Moon Cut Bead Chain Necklace | [4639374160](https://www.etsy.com/your/shops/me/listing-editor/edit/4639374160) | 8 | 03 everyday, 04 plinth |
| S24 | Mens Moon Cut Bead Bracelet | [4639374682](https://www.etsy.com/your/shops/me/listing-editor/edit/4639374682) | 10 | none |

## Open before publishing

- Each draft needs at least one real, unedited photo of the piece (Etsy rule for AI-assisted images).
- DMIL is titled "Rope and Bar Link" because the Shopify photos show bars and rope knots, not a Milano weave. Confirm the name.
- RBIS (Wide Bismarck): Shopify text says box clasp, photos show a lobster clasp; the listing says "Secure clasp".
- S15 and S16 (Flat Byzantine): renders read closer to a round Byzantine; check against the piece.
- Panel products for S07 to S24 are not created; the Etsy sync will mirror them once they are active.
