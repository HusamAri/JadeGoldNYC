-- apply_0203_compact.sql (same rows as 0203, built from the axes)
-- EON: Harlequin Wedding Band (EON-HQ6), 1 listing, 225 variants (Karat x Metal Color x Ring Size on the panel;
-- Etsy via Alura: Metal x Ring Size), 12 images. Panel draft only; this migration does not write to Etsy.
-- Source package: docs/eon/listings/2026-12-08-eon-harlequin-band/ (catalog.py). Generator: gen_migration.py. DO NOT EDIT BY HAND.
-- Idempotent: product inserts only when neither sku nor id exists; variants upsert on (org_id, sku);
-- images insert only under a product still unpublished (etsy_listing_id is null).
-- Seals (run after apply):
--   variants: 225 / a60e96bae92129ee6e066db08ae0d71f   (md5 of sku|Karat|Metal Color|Ring Size|price_cents|to_char(grams,'FM990.000'), order by sku collate "C")
--   md5(description) = 806a37727996659c57d7bc6b4173f87a
--   md5(sku||'|'||array_to_string(tags, ',')) = 566956778b672b11367228d43b952f45
--   gallery: 12 / b159b0f18d49c024ab4b741d11b7a134

insert into public.products (
  id, org_id, sku, title, description, tags, materials, status, currency,
  price_cents, quantity, has_variations, image_url, num_images, product_type, listing_metadata
)
select $hq$1d702840-1578-5481-ac51-3add378cd5c1$hq$::uuid, '9d0336c0-8772-456d-a80c-a5f2cfe7bbd0', $hq$EON-HQ6$hq$, $hq$Harlequin Pattern Gold Wedding Band, 6mm, Solid 10K 14K 18K, Yellow White Rose$hq$, $hq$Harlequin wedding band in solid 10K, 14K or 18K gold, in yellow, white or rose gold: a 6mm band with one row of polished rhombus shapes cut all the way around it on a finely frosted ground. Made to order in your size, with optional inside engraving.

THE DETAILS
Metal: solid 10K, 14K or 18K gold, in yellow, white or rose. Solid gold throughout, never gold plated or gold filled.
Pattern: one continuous row of rhombus shapes, squares turned on point and touching point to point, outlined by fine cut lines; the rhombuses are polished and the small triangles between them are frosted.
Edges: a narrow mirror-polished rail along each edge with a small polished step, set off from the pattern by a fine groove.
Fit: polished comfort-fit interior.
Width: 6mm.
Thickness: 1.5mm.
Sizes: US 4 through 16, whole and half sizes.
Stones: none. The pattern is cut into the gold.

The polished rhombuses catch the light one after another as the hand moves, while the frosted ground between them stays soft, so the pattern reads clearly from across a table and stays quiet up close.

METAL AND SIZE
Choose Metal (10K, 14K or 18K in yellow, white or rose gold) and Ring Size, US 4 through 16, including half sizes. A 6mm band can feel a little snugger than a narrow one, so message us before ordering if you are between sizes.

INSIDE ENGRAVING
Inside band engraving: enter the exact text, up to 30 characters including spaces. Leave blank for no engraving.
Engraving Font: choose 1 | Prata, 2 | Cinzel, 3 | Cinzel Decorative or 4 | Great Vibes.

MADE TO ORDER
Each band is made to order for the karat, color and size you select, with the polished rhombuses and the frosted ground finished by hand. The delivery date shown at checkout includes the making time. Shipping and return terms follow the shop policies shown at checkout.

CARE
Clean with warm water, mild soap and a soft cloth. Avoid chlorine and abrasive compounds. Store the ring separately when it is not being worn.

WHY EON
Harlequin repeats one simple shape around the band, bright against frosted, so a plain wedding band gains a steady rhythm without turning ornamental.$hq$,
  ARRAY[$hq$mens wedding band$hq$,$hq$gold wedding band$hq$,$hq$harlequin ring$hq$,$hq$geometric band$hq$,$hq$patterned gold band$hq$,$hq$6mm wedding band$hq$,$hq$10k gold band$hq$,$hq$14k gold band$hq$,$hq$18k gold band$hq$,$hq$white gold band$hq$,$hq$rose gold band$hq$,$hq$comfort fit band$hq$,$hq$engraved ring$hq$]::text[], ARRAY[$hq$Solid 10K yellow gold$hq$,$hq$Solid 10K white gold$hq$,$hq$Solid 10K rose gold$hq$,$hq$Solid 14K yellow gold$hq$,$hq$Solid 14K white gold$hq$,$hq$Solid 14K rose gold$hq$,$hq$Solid 18K yellow gold$hq$,$hq$Solid 18K white gold$hq$,$hq$Solid 18K rose gold$hq$]::text[], 'draft', 'USD',
  120000, 20, true, 'https://amuletta.artifactstudio.info/eon/harlequin-hq6/01.jpg', 12, 'ring',
  $hq${"productType": "ring", "listingProtocol": "wedding_band", "protocolVersion": "etsy-listing-v1", "offersPersonalization": true, "modelId": "HQ6", "name": "Harlequin Wedding Band", "collection": "Harlequin", "stones": "none", "dims": "6 x 1.5 mm flat band, polished stepped rails, recessed field with a row of polished rhombuses on a frosted ground, comfort fit", "variationAxes": {"panel": ["Karat", "Metal Color", "Ring Size"], "etsy": [["514", "Metal"], ["513", "Ring Size"]]}, "etsy": {"categoryId": "1247", "sectionId": "59712574", "shippingProfileId": "280617172615", "returnPolicyId": "1399239750589", "processingProfileId": "1402619742170", "grid": "Alura: Metal (514, karat and colour, 9 values) x Ring Size (513, 25 values); same SKUs and prices as the panel"}, "sourcePackage": "2026-12-08-eon-harlequin-band", "sourcePackagePath": "docs/eon/listings/2026-12-08-eon-harlequin-band", "generatorScript": "docs/eon/listings/2026-12-08-eon-harlequin-band/gen_migration.py", "sourceReferenceUrl": "https://www.tdnstores.com/rings/designer-wedding-rings/muse-6mm-wide-diamond-pattern-wedding-ring", "sourceReference": "Owner 2026-12-08: 'now start with new listing' + the TDN Stores link (TL282008), form only; 'create visuals and a video for etsy listing like leander listings'.", "grams14Ref": 5.8, "refPriceCents": 186500, "weightSource": "catalog_harlequin_1_5mm", "video": "docs/eon/listings/2026-12-08-eon-harlequin-band/video/eon-harlequin-band.mp4", "pricing": {"goldSpotUsdPerOzt": 3769.41, "goldQuoteSource": "gold-api.com 2026-12-08T18:31Z", "status": "ESTIMATE_WILLOW_RULE_A", "rule": "A: Willow formula ((g + 1) x spot / 31.1034768 x fineness x 1.08 + 130 + 8 + 22) x 2.05 / 0.75, up to USD 5; every variant >= the Cyber floor at the stress spot", "estimated": ["grams from the engine's 1.5 mm table, 6 mm column, half sizes interpolated (no maker quote)", "labour as the Willow family (USD 130), not quoted for the harlequin pattern"], "approval": "Owner 2026-12-08: price A (sibling price)"}, "approval": {"blockers": ["ESTIMATED PRICE: no maker quote for the harlequin pattern (cut lines + frosted ground); grams from the 1.5 mm table, labour as Willow.", "Maker to confirm that 1.5 mm holds the recessed centre field.", "Images and video are generated from a reference form; Etsy needs at least one unedited real photo of a made piece before the listing goes live (playbook 04)."], "etsyDraftCreationAuthorized": true, "livePublicationAuthorized": false, "authority": "Owner 2026-12-08: one 6 mm listing (225 variants, Metal x Ring Size), price A, hero first then the 9 frames and the video ('Looks good, continue')."}, "variantSeal": "a60e96bae92129ee6e066db08ae0d71f"}$hq$::jsonb
where not exists (select 1 from public.products p where p.org_id = '9d0336c0-8772-456d-a80c-a5f2cfe7bbd0'
  and (p.sku = $hq$EON-HQ6$hq$ or p.id = $hq$1d702840-1578-5481-ac51-3add378cd5c1$hq$::uuid));

insert into public.product_variants (
  org_id, sku, product_id, name, properties, price_cents, quantity, weight_grams, weight_source, active, currency
)
select '9d0336c0-8772-456d-a80c-a5f2cfe7bbd0', 'EON-HQ6-' || t.karat || c.code || '-US' || replace(substr(t.size, 4), '.5', '_5'), p.id,
  'Harlequin Wedding Band: ' || t.karat || ' ' || c.color || ', ' || t.size,
  jsonb_build_object('Karat', t.karat, 'Metal Color', c.color, 'Ring Size', t.size),
  t.price, 20, t.grams, 'catalog_harlequin_1_5mm', true, 'USD'
from (values
  ('10K', 'US 4', 120000, 4.110),
  ('10K', 'US 4.5', 121500, 4.205),
  ('10K', 'US 5', 123000, 4.300),
  ('10K', 'US 5.5', 124500, 4.400),
  ('10K', 'US 6', 126000, 4.500),
  ('10K', 'US 6.5', 127500, 4.600),
  ('10K', 'US 7', 129000, 4.700),
  ('10K', 'US 7.5', 130500, 4.800),
  ('10K', 'US 8', 132000, 4.900),
  ('10K', 'US 8.5', 133500, 5.000),
  ('10K', 'US 9', 135000, 5.100),
  ('10K', 'US 9.5', 136500, 5.200),
  ('10K', 'US 10', 138000, 5.300),
  ('10K', 'US 10.5', 139500, 5.400),
  ('10K', 'US 11', 141000, 5.500),
  ('10K', 'US 11.5', 142500, 5.600),
  ('10K', 'US 12', 144000, 5.700),
  ('10K', 'US 12.5', 145500, 5.800),
  ('10K', 'US 13', 147000, 5.900),
  ('10K', 'US 13.5', 148500, 6.000),
  ('10K', 'US 14', 150000, 6.100),
  ('10K', 'US 14.5', 151500, 6.195),
  ('10K', 'US 15', 152500, 6.290),
  ('10K', 'US 15.5', 154000, 6.390),
  ('10K', 'US 16', 155500, 6.490),
  ('14K', 'US 4', 162500, 4.670),
  ('14K', 'US 4.5', 165000, 4.780),
  ('14K', 'US 5', 167500, 4.890),
  ('14K', 'US 5.5', 169500, 5.005),
  ('14K', 'US 6', 172000, 5.120),
  ('14K', 'US 6.5', 174500, 5.230),
  ('14K', 'US 7', 176500, 5.340),
  ('14K', 'US 7.5', 179000, 5.455),
  ('14K', 'US 8', 181500, 5.570),
  ('14K', 'US 8.5', 184000, 5.685),
  ('14K', 'US 9', 186500, 5.800),
  ('14K', 'US 9.5', 188500, 5.910),
  ('14K', 'US 10', 191000, 6.020),
  ('14K', 'US 10.5', 193500, 6.135),
  ('14K', 'US 11', 195500, 6.250),
  ('14K', 'US 11.5', 198000, 6.360),
  ('14K', 'US 12', 200500, 6.470),
  ('14K', 'US 12.5', 202500, 6.585),
  ('14K', 'US 13', 205000, 6.700),
  ('14K', 'US 13.5', 207500, 6.815),
  ('14K', 'US 14', 210000, 6.930),
  ('14K', 'US 14.5', 212000, 7.040),
  ('14K', 'US 15', 214500, 7.150),
  ('14K', 'US 15.5', 217000, 7.265),
  ('14K', 'US 16', 219500, 7.380),
  ('18K', 'US 4', 215500, 5.400),
  ('18K', 'US 4.5', 219000, 5.515),
  ('18K', 'US 5', 222000, 5.630),
  ('18K', 'US 5.5', 225000, 5.745),
  ('18K', 'US 6', 228000, 5.860),
  ('18K', 'US 6.5', 231000, 5.970),
  ('18K', 'US 7', 234000, 6.080),
  ('18K', 'US 7.5', 237000, 6.195),
  ('18K', 'US 8', 240000, 6.310),
  ('18K', 'US 8.5', 243000, 6.420),
  ('18K', 'US 9', 246000, 6.530),
  ('18K', 'US 9.5', 249000, 6.645),
  ('18K', 'US 10', 252000, 6.760),
  ('18K', 'US 10.5', 255000, 6.870),
  ('18K', 'US 11', 258000, 6.980),
  ('18K', 'US 11.5', 261000, 7.095),
  ('18K', 'US 12', 264500, 7.210),
  ('18K', 'US 12.5', 267500, 7.325),
  ('18K', 'US 13', 270500, 7.440),
  ('18K', 'US 13.5', 272000, 7.505),
  ('18K', 'US 14', 274000, 7.570),
  ('18K', 'US 14.5', 279000, 7.750),
  ('18K', 'US 15', 283500, 7.930),
  ('18K', 'US 15.5', 286500, 8.045),
  ('18K', 'US 16', 290000, 8.160)
) t(karat, size, price, grams)
cross join (values ('Y', 'Yellow Gold'), ('W', 'White Gold'), ('R', 'Rose Gold')) c(code, color)
join public.products p on p.org_id = '9d0336c0-8772-456d-a80c-a5f2cfe7bbd0' and p.sku = $hq$EON-HQ6$hq$ and p.etsy_listing_id is null
on conflict (org_id, sku) do update set
  product_id = excluded.product_id, name = excluded.name, properties = excluded.properties,
  price_cents = excluded.price_cents, quantity = excluded.quantity, weight_grams = excluded.weight_grams,
  weight_source = excluded.weight_source, active = excluded.active, updated_at = now();

insert into public.listing_images (org_id, product_id, url, source, alt, position)
select p.org_id, p.id, g.url, 'url', g.alt, g.pos
from (values
  (0, $hq$https://amuletta.artifactstudio.info/eon/harlequin-hq6/01.jpg$hq$, $hq$The Harlequin band in yellow gold standing on pale travertine beside an aqua glass block: a row of polished rhombus shapes on a frosted ground between polished rails, white jasmine at the left.$hq$),
  (1, $hq$https://amuletta.artifactstudio.info/eon/harlequin-hq6/02.jpg$hq$, $hq$Close view of the front of the yellow gold Harlequin band: polished rhombuses touching point to point, frosted triangles between them, fine grooves and polished stepped rails.$hq$),
  (2, $hq$https://amuletta.artifactstudio.info/eon/harlequin-hq6/03.jpg$hq$, $hq$A man's thumb and index finger hold the yellow gold Harlequin band against a pale aqua wall, showing the row of rhombus shapes and the polished comfort-fit inside.$hq$),
  (3, $hq$https://amuletta.artifactstudio.info/eon/harlequin-hq6/04.jpg$hq$, $hq$The yellow gold Harlequin band lying flat on a round butter-yellow pad on travertine, white jasmine and a green leaf at the corner, leaf shadows across the stone.$hq$),
  (4, $hq$https://amuletta.artifactstudio.info/eon/harlequin-hq6/05.jpg$hq$, $hq$The yellow gold Harlequin band on the ring finger of a man's left hand resting on a cream book, white jasmine behind.$hq$),
  (5, $hq$https://amuletta.artifactstudio.info/eon/harlequin-hq6/06.jpg$hq$, $hq$The Harlequin band in white gold standing on a slab of aqua sea glass on travertine, an olive sprig behind and a pool of aqua light on the stone.$hq$),
  (6, $hq$https://amuletta.artifactstudio.info/eon/harlequin-hq6/07.jpg$hq$, $hq$The Harlequin band in rose gold lying flat on a round dusty-rose pad on travertine, a mauve glass cube and white jasmine at the edges.$hq$),
  (7, $hq$https://amuletta.artifactstudio.info/eon/harlequin-hq6/08.jpg$hq$, $hq$A man's hand wearing the yellow gold Harlequin band on the ring finger beside a ribbed glass and a sheer white curtain with leaf shadows.$hq$),
  (8, $hq$https://amuletta.artifactstudio.info/eon/harlequin-hq6/09.jpg$hq$, $hq$The yellow gold Harlequin band standing on a travertine ledge beside a clear glass block that casts a small rainbow on the stone.$hq$),
  (9, $hq$https://amuletta.artifactstudio.info/eon/harlequin-hq6/10.jpg$hq$, $hq$Three Harlequin bands side by side on travertine in yellow, white and rose gold, identical in design, white jasmine in front.$hq$),
  (10, $hq$https://amuletta.artifactstudio.info/eon/harlequin-hq6/11.jpg$hq$, $hq$Ring size card on dark slate: a gold band beside a brass caliper, marked US 7, 17.3 mm.$hq$),
  (11, $hq$https://amuletta.artifactstudio.info/eon/harlequin-hq6/12.jpg$hq$, $hq$Inside engraving card on dark slate: four numbered fonts, Prata, Cinzel, Cinzel Decorative and Great Vibes, beside a gold band engraved inside.$hq$)
) g(pos, url, alt)
join public.products p on p.org_id = '9d0336c0-8772-456d-a80c-a5f2cfe7bbd0' and p.sku = $hq$EON-HQ6$hq$ and p.etsy_listing_id is null
where not exists (select 1 from public.listing_images li where li.product_id = p.id and li.url = g.url);
