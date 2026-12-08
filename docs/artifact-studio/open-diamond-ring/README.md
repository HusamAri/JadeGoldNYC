# Leander · Open Diamond Ring (BAS-ODR-R01)

Reference: Mejuri "Diamonds Open Stackable Ring" (form only; images regenerated in Leander visual language with Higgsfield).

## Status (2026-12-07)

- Etsy draft: listing **4634744675**, shop Leander (68033014), section Rings, category 1239 Stackable Rings. Draft only; publishing is the owner's call.
- 243 options, 10 images, 1 silent video (5 s, 1080×1080). Alura listing score 100.
- Panel row `BAS-ODR-R01` is linked (`products.etsy_listing_id`); variant seal `aa3c3ce9de589bf1c57777ebb8170e86` (see `seal.json`).

## Structure exception (owner-approved 2026-12-07)

The shop rule is 3 axes (Karat × Metal Color × Ring Size). The draft was created through **Alura**, because the panel's Etsy route was down (Supabase project restricted, storage quota). Alura accepts at most **2** variation properties, so on Etsy the grid is:

- `Metal` (custom property 514): 9 values, `10K Yellow Gold` … `18K Rose Gold`
- `Ring Size` (513): US 3 to 16, half sizes

Same 243 SKUs and prices as the panel. Once the panel can write to Etsy again, rebuild to 3 axes with `app/api/ops/inventory-rebuild` (draft listing, full grid).

## Prices

`list = ceil((cost + 22.45) / (0.75 × 0.805))`, so the 25% shop-wide sale is the floor and still leaves 10% of the buyer's payment. Ranges: 10K $461–499, 14K $496–556, 18K $542–628. Estimate (no maker quote); spot 3774.64 USD/oz (2026-12-07).

## Files

- `catalog.py` → `catalog.json` (grid, text, asserts)
- `gen_migration.py` → `supabase/migrations/0197_leander_open_diamond_ring.sql` + `seal.json`
- `images/` prompts and 2048 px originals; served copies in `public/artifact/open-diamond/R01/`
- `video/leander-open-diamond-ring.mp4`
