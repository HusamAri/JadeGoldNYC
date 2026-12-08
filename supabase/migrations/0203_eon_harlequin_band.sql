-- 0203_eon_harlequin_band.sql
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
select '9d0336c0-8772-456d-a80c-a5f2cfe7bbd0', v.sku, p.id, v.name, v.props::jsonb, v.price, 20, v.grams, 'catalog_harlequin_1_5mm', true, 'USD'
from (values
  ($hq$EON-HQ6-10KY-US4$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 4$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 4"}$hq$, 120000, 4.110),
  ($hq$EON-HQ6-10KY-US4_5$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 4.5$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 4.5"}$hq$, 121500, 4.205),
  ($hq$EON-HQ6-10KY-US5$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 5$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 5"}$hq$, 123000, 4.300),
  ($hq$EON-HQ6-10KY-US5_5$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 5.5$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 5.5"}$hq$, 124500, 4.400),
  ($hq$EON-HQ6-10KY-US6$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 6$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 6"}$hq$, 126000, 4.500),
  ($hq$EON-HQ6-10KY-US6_5$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 6.5$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 6.5"}$hq$, 127500, 4.600),
  ($hq$EON-HQ6-10KY-US7$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 7$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 7"}$hq$, 129000, 4.700),
  ($hq$EON-HQ6-10KY-US7_5$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 7.5$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 7.5"}$hq$, 130500, 4.800),
  ($hq$EON-HQ6-10KY-US8$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 8$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 8"}$hq$, 132000, 4.900),
  ($hq$EON-HQ6-10KY-US8_5$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 8.5$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 8.5"}$hq$, 133500, 5.000),
  ($hq$EON-HQ6-10KY-US9$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 9$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 9"}$hq$, 135000, 5.100),
  ($hq$EON-HQ6-10KY-US9_5$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 9.5$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 9.5"}$hq$, 136500, 5.200),
  ($hq$EON-HQ6-10KY-US10$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 10$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 10"}$hq$, 138000, 5.300),
  ($hq$EON-HQ6-10KY-US10_5$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 10.5$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 10.5"}$hq$, 139500, 5.400),
  ($hq$EON-HQ6-10KY-US11$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 11$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 11"}$hq$, 141000, 5.500),
  ($hq$EON-HQ6-10KY-US11_5$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 11.5$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 11.5"}$hq$, 142500, 5.600),
  ($hq$EON-HQ6-10KY-US12$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 12$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 12"}$hq$, 144000, 5.700),
  ($hq$EON-HQ6-10KY-US12_5$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 12.5$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 12.5"}$hq$, 145500, 5.800),
  ($hq$EON-HQ6-10KY-US13$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 13$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 13"}$hq$, 147000, 5.900),
  ($hq$EON-HQ6-10KY-US13_5$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 13.5$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 13.5"}$hq$, 148500, 6.000),
  ($hq$EON-HQ6-10KY-US14$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 14$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 14"}$hq$, 150000, 6.100),
  ($hq$EON-HQ6-10KY-US14_5$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 14.5$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 14.5"}$hq$, 151500, 6.195),
  ($hq$EON-HQ6-10KY-US15$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 15$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 15"}$hq$, 152500, 6.290),
  ($hq$EON-HQ6-10KY-US15_5$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 15.5$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 15.5"}$hq$, 154000, 6.390),
  ($hq$EON-HQ6-10KY-US16$hq$, $hq$Harlequin Wedding Band: 10K Yellow Gold, US 16$hq$, $hq${"Karat": "10K", "Metal Color": "Yellow Gold", "Ring Size": "US 16"}$hq$, 155500, 6.490),
  ($hq$EON-HQ6-10KW-US4$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 4$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 4"}$hq$, 120000, 4.110),
  ($hq$EON-HQ6-10KW-US4_5$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 4.5$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 4.5"}$hq$, 121500, 4.205),
  ($hq$EON-HQ6-10KW-US5$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 5$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 5"}$hq$, 123000, 4.300),
  ($hq$EON-HQ6-10KW-US5_5$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 5.5$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 5.5"}$hq$, 124500, 4.400),
  ($hq$EON-HQ6-10KW-US6$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 6$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 6"}$hq$, 126000, 4.500),
  ($hq$EON-HQ6-10KW-US6_5$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 6.5$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 6.5"}$hq$, 127500, 4.600),
  ($hq$EON-HQ6-10KW-US7$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 7$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 7"}$hq$, 129000, 4.700),
  ($hq$EON-HQ6-10KW-US7_5$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 7.5$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 7.5"}$hq$, 130500, 4.800),
  ($hq$EON-HQ6-10KW-US8$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 8$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 8"}$hq$, 132000, 4.900),
  ($hq$EON-HQ6-10KW-US8_5$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 8.5$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 8.5"}$hq$, 133500, 5.000),
  ($hq$EON-HQ6-10KW-US9$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 9$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 9"}$hq$, 135000, 5.100),
  ($hq$EON-HQ6-10KW-US9_5$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 9.5$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 9.5"}$hq$, 136500, 5.200),
  ($hq$EON-HQ6-10KW-US10$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 10$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 10"}$hq$, 138000, 5.300),
  ($hq$EON-HQ6-10KW-US10_5$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 10.5$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 10.5"}$hq$, 139500, 5.400),
  ($hq$EON-HQ6-10KW-US11$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 11$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 11"}$hq$, 141000, 5.500),
  ($hq$EON-HQ6-10KW-US11_5$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 11.5$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 11.5"}$hq$, 142500, 5.600),
  ($hq$EON-HQ6-10KW-US12$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 12$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 12"}$hq$, 144000, 5.700),
  ($hq$EON-HQ6-10KW-US12_5$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 12.5$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 12.5"}$hq$, 145500, 5.800),
  ($hq$EON-HQ6-10KW-US13$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 13$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 13"}$hq$, 147000, 5.900),
  ($hq$EON-HQ6-10KW-US13_5$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 13.5$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 13.5"}$hq$, 148500, 6.000),
  ($hq$EON-HQ6-10KW-US14$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 14$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 14"}$hq$, 150000, 6.100),
  ($hq$EON-HQ6-10KW-US14_5$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 14.5$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 14.5"}$hq$, 151500, 6.195),
  ($hq$EON-HQ6-10KW-US15$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 15$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 15"}$hq$, 152500, 6.290),
  ($hq$EON-HQ6-10KW-US15_5$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 15.5$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 15.5"}$hq$, 154000, 6.390),
  ($hq$EON-HQ6-10KW-US16$hq$, $hq$Harlequin Wedding Band: 10K White Gold, US 16$hq$, $hq${"Karat": "10K", "Metal Color": "White Gold", "Ring Size": "US 16"}$hq$, 155500, 6.490),
  ($hq$EON-HQ6-10KR-US4$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 4$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 4"}$hq$, 120000, 4.110),
  ($hq$EON-HQ6-10KR-US4_5$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 4.5$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 4.5"}$hq$, 121500, 4.205),
  ($hq$EON-HQ6-10KR-US5$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 5$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 5"}$hq$, 123000, 4.300),
  ($hq$EON-HQ6-10KR-US5_5$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 5.5$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 5.5"}$hq$, 124500, 4.400),
  ($hq$EON-HQ6-10KR-US6$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 6$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 6"}$hq$, 126000, 4.500),
  ($hq$EON-HQ6-10KR-US6_5$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 6.5$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 6.5"}$hq$, 127500, 4.600),
  ($hq$EON-HQ6-10KR-US7$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 7$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 7"}$hq$, 129000, 4.700),
  ($hq$EON-HQ6-10KR-US7_5$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 7.5$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 7.5"}$hq$, 130500, 4.800),
  ($hq$EON-HQ6-10KR-US8$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 8$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 8"}$hq$, 132000, 4.900),
  ($hq$EON-HQ6-10KR-US8_5$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 8.5$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 8.5"}$hq$, 133500, 5.000),
  ($hq$EON-HQ6-10KR-US9$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 9$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 9"}$hq$, 135000, 5.100),
  ($hq$EON-HQ6-10KR-US9_5$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 9.5$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 9.5"}$hq$, 136500, 5.200),
  ($hq$EON-HQ6-10KR-US10$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 10$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 10"}$hq$, 138000, 5.300),
  ($hq$EON-HQ6-10KR-US10_5$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 10.5$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 10.5"}$hq$, 139500, 5.400),
  ($hq$EON-HQ6-10KR-US11$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 11$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 11"}$hq$, 141000, 5.500),
  ($hq$EON-HQ6-10KR-US11_5$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 11.5$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 11.5"}$hq$, 142500, 5.600),
  ($hq$EON-HQ6-10KR-US12$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 12$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 12"}$hq$, 144000, 5.700),
  ($hq$EON-HQ6-10KR-US12_5$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 12.5$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 12.5"}$hq$, 145500, 5.800),
  ($hq$EON-HQ6-10KR-US13$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 13$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 13"}$hq$, 147000, 5.900),
  ($hq$EON-HQ6-10KR-US13_5$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 13.5$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 13.5"}$hq$, 148500, 6.000),
  ($hq$EON-HQ6-10KR-US14$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 14$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 14"}$hq$, 150000, 6.100),
  ($hq$EON-HQ6-10KR-US14_5$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 14.5$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 14.5"}$hq$, 151500, 6.195),
  ($hq$EON-HQ6-10KR-US15$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 15$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 15"}$hq$, 152500, 6.290),
  ($hq$EON-HQ6-10KR-US15_5$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 15.5$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 15.5"}$hq$, 154000, 6.390),
  ($hq$EON-HQ6-10KR-US16$hq$, $hq$Harlequin Wedding Band: 10K Rose Gold, US 16$hq$, $hq${"Karat": "10K", "Metal Color": "Rose Gold", "Ring Size": "US 16"}$hq$, 155500, 6.490),
  ($hq$EON-HQ6-14KY-US4$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 4$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 4"}$hq$, 162500, 4.670),
  ($hq$EON-HQ6-14KY-US4_5$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 4.5$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 4.5"}$hq$, 165000, 4.780),
  ($hq$EON-HQ6-14KY-US5$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 5$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 5"}$hq$, 167500, 4.890),
  ($hq$EON-HQ6-14KY-US5_5$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 5.5$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 5.5"}$hq$, 169500, 5.005),
  ($hq$EON-HQ6-14KY-US6$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 6$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 6"}$hq$, 172000, 5.120),
  ($hq$EON-HQ6-14KY-US6_5$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 6.5$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 6.5"}$hq$, 174500, 5.230),
  ($hq$EON-HQ6-14KY-US7$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 7$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 7"}$hq$, 176500, 5.340),
  ($hq$EON-HQ6-14KY-US7_5$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 7.5$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 7.5"}$hq$, 179000, 5.455),
  ($hq$EON-HQ6-14KY-US8$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 8$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 8"}$hq$, 181500, 5.570),
  ($hq$EON-HQ6-14KY-US8_5$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 8.5$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 8.5"}$hq$, 184000, 5.685),
  ($hq$EON-HQ6-14KY-US9$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 9$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 9"}$hq$, 186500, 5.800),
  ($hq$EON-HQ6-14KY-US9_5$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 9.5$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 9.5"}$hq$, 188500, 5.910),
  ($hq$EON-HQ6-14KY-US10$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 10$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 10"}$hq$, 191000, 6.020),
  ($hq$EON-HQ6-14KY-US10_5$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 10.5$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 10.5"}$hq$, 193500, 6.135),
  ($hq$EON-HQ6-14KY-US11$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 11$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 11"}$hq$, 195500, 6.250),
  ($hq$EON-HQ6-14KY-US11_5$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 11.5$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 11.5"}$hq$, 198000, 6.360),
  ($hq$EON-HQ6-14KY-US12$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 12$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 12"}$hq$, 200500, 6.470),
  ($hq$EON-HQ6-14KY-US12_5$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 12.5$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 12.5"}$hq$, 202500, 6.585),
  ($hq$EON-HQ6-14KY-US13$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 13$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 13"}$hq$, 205000, 6.700),
  ($hq$EON-HQ6-14KY-US13_5$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 13.5$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 13.5"}$hq$, 207500, 6.815),
  ($hq$EON-HQ6-14KY-US14$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 14$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 14"}$hq$, 210000, 6.930),
  ($hq$EON-HQ6-14KY-US14_5$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 14.5$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 14.5"}$hq$, 212000, 7.040),
  ($hq$EON-HQ6-14KY-US15$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 15$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 15"}$hq$, 214500, 7.150),
  ($hq$EON-HQ6-14KY-US15_5$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 15.5$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 15.5"}$hq$, 217000, 7.265),
  ($hq$EON-HQ6-14KY-US16$hq$, $hq$Harlequin Wedding Band: 14K Yellow Gold, US 16$hq$, $hq${"Karat": "14K", "Metal Color": "Yellow Gold", "Ring Size": "US 16"}$hq$, 219500, 7.380),
  ($hq$EON-HQ6-14KW-US4$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 4$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 4"}$hq$, 162500, 4.670),
  ($hq$EON-HQ6-14KW-US4_5$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 4.5$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 4.5"}$hq$, 165000, 4.780),
  ($hq$EON-HQ6-14KW-US5$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 5$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 5"}$hq$, 167500, 4.890),
  ($hq$EON-HQ6-14KW-US5_5$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 5.5$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 5.5"}$hq$, 169500, 5.005),
  ($hq$EON-HQ6-14KW-US6$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 6$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 6"}$hq$, 172000, 5.120),
  ($hq$EON-HQ6-14KW-US6_5$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 6.5$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 6.5"}$hq$, 174500, 5.230),
  ($hq$EON-HQ6-14KW-US7$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 7$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 7"}$hq$, 176500, 5.340),
  ($hq$EON-HQ6-14KW-US7_5$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 7.5$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 7.5"}$hq$, 179000, 5.455),
  ($hq$EON-HQ6-14KW-US8$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 8$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 8"}$hq$, 181500, 5.570),
  ($hq$EON-HQ6-14KW-US8_5$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 8.5$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 8.5"}$hq$, 184000, 5.685),
  ($hq$EON-HQ6-14KW-US9$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 9$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 9"}$hq$, 186500, 5.800),
  ($hq$EON-HQ6-14KW-US9_5$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 9.5$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 9.5"}$hq$, 188500, 5.910),
  ($hq$EON-HQ6-14KW-US10$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 10$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 10"}$hq$, 191000, 6.020),
  ($hq$EON-HQ6-14KW-US10_5$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 10.5$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 10.5"}$hq$, 193500, 6.135),
  ($hq$EON-HQ6-14KW-US11$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 11$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 11"}$hq$, 195500, 6.250),
  ($hq$EON-HQ6-14KW-US11_5$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 11.5$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 11.5"}$hq$, 198000, 6.360),
  ($hq$EON-HQ6-14KW-US12$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 12$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 12"}$hq$, 200500, 6.470),
  ($hq$EON-HQ6-14KW-US12_5$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 12.5$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 12.5"}$hq$, 202500, 6.585),
  ($hq$EON-HQ6-14KW-US13$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 13$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 13"}$hq$, 205000, 6.700),
  ($hq$EON-HQ6-14KW-US13_5$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 13.5$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 13.5"}$hq$, 207500, 6.815),
  ($hq$EON-HQ6-14KW-US14$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 14$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 14"}$hq$, 210000, 6.930),
  ($hq$EON-HQ6-14KW-US14_5$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 14.5$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 14.5"}$hq$, 212000, 7.040),
  ($hq$EON-HQ6-14KW-US15$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 15$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 15"}$hq$, 214500, 7.150),
  ($hq$EON-HQ6-14KW-US15_5$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 15.5$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 15.5"}$hq$, 217000, 7.265),
  ($hq$EON-HQ6-14KW-US16$hq$, $hq$Harlequin Wedding Band: 14K White Gold, US 16$hq$, $hq${"Karat": "14K", "Metal Color": "White Gold", "Ring Size": "US 16"}$hq$, 219500, 7.380),
  ($hq$EON-HQ6-14KR-US4$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 4$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 4"}$hq$, 162500, 4.670),
  ($hq$EON-HQ6-14KR-US4_5$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 4.5$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 4.5"}$hq$, 165000, 4.780),
  ($hq$EON-HQ6-14KR-US5$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 5$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 5"}$hq$, 167500, 4.890),
  ($hq$EON-HQ6-14KR-US5_5$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 5.5$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 5.5"}$hq$, 169500, 5.005),
  ($hq$EON-HQ6-14KR-US6$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 6$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 6"}$hq$, 172000, 5.120),
  ($hq$EON-HQ6-14KR-US6_5$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 6.5$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 6.5"}$hq$, 174500, 5.230),
  ($hq$EON-HQ6-14KR-US7$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 7$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 7"}$hq$, 176500, 5.340),
  ($hq$EON-HQ6-14KR-US7_5$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 7.5$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 7.5"}$hq$, 179000, 5.455),
  ($hq$EON-HQ6-14KR-US8$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 8$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 8"}$hq$, 181500, 5.570),
  ($hq$EON-HQ6-14KR-US8_5$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 8.5$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 8.5"}$hq$, 184000, 5.685),
  ($hq$EON-HQ6-14KR-US9$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 9$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 9"}$hq$, 186500, 5.800),
  ($hq$EON-HQ6-14KR-US9_5$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 9.5$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 9.5"}$hq$, 188500, 5.910),
  ($hq$EON-HQ6-14KR-US10$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 10$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 10"}$hq$, 191000, 6.020),
  ($hq$EON-HQ6-14KR-US10_5$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 10.5$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 10.5"}$hq$, 193500, 6.135),
  ($hq$EON-HQ6-14KR-US11$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 11$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 11"}$hq$, 195500, 6.250),
  ($hq$EON-HQ6-14KR-US11_5$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 11.5$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 11.5"}$hq$, 198000, 6.360),
  ($hq$EON-HQ6-14KR-US12$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 12$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 12"}$hq$, 200500, 6.470),
  ($hq$EON-HQ6-14KR-US12_5$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 12.5$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 12.5"}$hq$, 202500, 6.585),
  ($hq$EON-HQ6-14KR-US13$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 13$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 13"}$hq$, 205000, 6.700),
  ($hq$EON-HQ6-14KR-US13_5$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 13.5$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 13.5"}$hq$, 207500, 6.815),
  ($hq$EON-HQ6-14KR-US14$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 14$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 14"}$hq$, 210000, 6.930),
  ($hq$EON-HQ6-14KR-US14_5$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 14.5$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 14.5"}$hq$, 212000, 7.040),
  ($hq$EON-HQ6-14KR-US15$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 15$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 15"}$hq$, 214500, 7.150),
  ($hq$EON-HQ6-14KR-US15_5$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 15.5$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 15.5"}$hq$, 217000, 7.265),
  ($hq$EON-HQ6-14KR-US16$hq$, $hq$Harlequin Wedding Band: 14K Rose Gold, US 16$hq$, $hq${"Karat": "14K", "Metal Color": "Rose Gold", "Ring Size": "US 16"}$hq$, 219500, 7.380),
  ($hq$EON-HQ6-18KY-US4$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 4$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 4"}$hq$, 215500, 5.400),
  ($hq$EON-HQ6-18KY-US4_5$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 4.5$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 4.5"}$hq$, 219000, 5.515),
  ($hq$EON-HQ6-18KY-US5$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 5$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 5"}$hq$, 222000, 5.630),
  ($hq$EON-HQ6-18KY-US5_5$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 5.5$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 5.5"}$hq$, 225000, 5.745),
  ($hq$EON-HQ6-18KY-US6$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 6$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 6"}$hq$, 228000, 5.860),
  ($hq$EON-HQ6-18KY-US6_5$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 6.5$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 6.5"}$hq$, 231000, 5.970),
  ($hq$EON-HQ6-18KY-US7$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 7$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 7"}$hq$, 234000, 6.080),
  ($hq$EON-HQ6-18KY-US7_5$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 7.5$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 7.5"}$hq$, 237000, 6.195),
  ($hq$EON-HQ6-18KY-US8$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 8$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 8"}$hq$, 240000, 6.310),
  ($hq$EON-HQ6-18KY-US8_5$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 8.5$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 8.5"}$hq$, 243000, 6.420),
  ($hq$EON-HQ6-18KY-US9$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 9$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 9"}$hq$, 246000, 6.530),
  ($hq$EON-HQ6-18KY-US9_5$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 9.5$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 9.5"}$hq$, 249000, 6.645),
  ($hq$EON-HQ6-18KY-US10$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 10$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 10"}$hq$, 252000, 6.760),
  ($hq$EON-HQ6-18KY-US10_5$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 10.5$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 10.5"}$hq$, 255000, 6.870),
  ($hq$EON-HQ6-18KY-US11$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 11$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 11"}$hq$, 258000, 6.980),
  ($hq$EON-HQ6-18KY-US11_5$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 11.5$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 11.5"}$hq$, 261000, 7.095),
  ($hq$EON-HQ6-18KY-US12$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 12$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 12"}$hq$, 264500, 7.210),
  ($hq$EON-HQ6-18KY-US12_5$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 12.5$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 12.5"}$hq$, 267500, 7.325),
  ($hq$EON-HQ6-18KY-US13$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 13$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 13"}$hq$, 270500, 7.440),
  ($hq$EON-HQ6-18KY-US13_5$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 13.5$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 13.5"}$hq$, 272000, 7.505),
  ($hq$EON-HQ6-18KY-US14$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 14$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 14"}$hq$, 274000, 7.570),
  ($hq$EON-HQ6-18KY-US14_5$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 14.5$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 14.5"}$hq$, 279000, 7.750),
  ($hq$EON-HQ6-18KY-US15$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 15$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 15"}$hq$, 283500, 7.930),
  ($hq$EON-HQ6-18KY-US15_5$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 15.5$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 15.5"}$hq$, 286500, 8.045),
  ($hq$EON-HQ6-18KY-US16$hq$, $hq$Harlequin Wedding Band: 18K Yellow Gold, US 16$hq$, $hq${"Karat": "18K", "Metal Color": "Yellow Gold", "Ring Size": "US 16"}$hq$, 290000, 8.160),
  ($hq$EON-HQ6-18KW-US4$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 4$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 4"}$hq$, 215500, 5.400),
  ($hq$EON-HQ6-18KW-US4_5$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 4.5$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 4.5"}$hq$, 219000, 5.515),
  ($hq$EON-HQ6-18KW-US5$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 5$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 5"}$hq$, 222000, 5.630),
  ($hq$EON-HQ6-18KW-US5_5$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 5.5$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 5.5"}$hq$, 225000, 5.745),
  ($hq$EON-HQ6-18KW-US6$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 6$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 6"}$hq$, 228000, 5.860),
  ($hq$EON-HQ6-18KW-US6_5$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 6.5$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 6.5"}$hq$, 231000, 5.970),
  ($hq$EON-HQ6-18KW-US7$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 7$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 7"}$hq$, 234000, 6.080),
  ($hq$EON-HQ6-18KW-US7_5$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 7.5$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 7.5"}$hq$, 237000, 6.195),
  ($hq$EON-HQ6-18KW-US8$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 8$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 8"}$hq$, 240000, 6.310),
  ($hq$EON-HQ6-18KW-US8_5$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 8.5$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 8.5"}$hq$, 243000, 6.420),
  ($hq$EON-HQ6-18KW-US9$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 9$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 9"}$hq$, 246000, 6.530),
  ($hq$EON-HQ6-18KW-US9_5$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 9.5$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 9.5"}$hq$, 249000, 6.645),
  ($hq$EON-HQ6-18KW-US10$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 10$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 10"}$hq$, 252000, 6.760),
  ($hq$EON-HQ6-18KW-US10_5$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 10.5$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 10.5"}$hq$, 255000, 6.870),
  ($hq$EON-HQ6-18KW-US11$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 11$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 11"}$hq$, 258000, 6.980),
  ($hq$EON-HQ6-18KW-US11_5$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 11.5$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 11.5"}$hq$, 261000, 7.095),
  ($hq$EON-HQ6-18KW-US12$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 12$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 12"}$hq$, 264500, 7.210),
  ($hq$EON-HQ6-18KW-US12_5$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 12.5$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 12.5"}$hq$, 267500, 7.325),
  ($hq$EON-HQ6-18KW-US13$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 13$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 13"}$hq$, 270500, 7.440),
  ($hq$EON-HQ6-18KW-US13_5$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 13.5$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 13.5"}$hq$, 272000, 7.505),
  ($hq$EON-HQ6-18KW-US14$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 14$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 14"}$hq$, 274000, 7.570),
  ($hq$EON-HQ6-18KW-US14_5$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 14.5$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 14.5"}$hq$, 279000, 7.750),
  ($hq$EON-HQ6-18KW-US15$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 15$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 15"}$hq$, 283500, 7.930),
  ($hq$EON-HQ6-18KW-US15_5$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 15.5$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 15.5"}$hq$, 286500, 8.045),
  ($hq$EON-HQ6-18KW-US16$hq$, $hq$Harlequin Wedding Band: 18K White Gold, US 16$hq$, $hq${"Karat": "18K", "Metal Color": "White Gold", "Ring Size": "US 16"}$hq$, 290000, 8.160),
  ($hq$EON-HQ6-18KR-US4$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 4$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 4"}$hq$, 215500, 5.400),
  ($hq$EON-HQ6-18KR-US4_5$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 4.5$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 4.5"}$hq$, 219000, 5.515),
  ($hq$EON-HQ6-18KR-US5$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 5$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 5"}$hq$, 222000, 5.630),
  ($hq$EON-HQ6-18KR-US5_5$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 5.5$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 5.5"}$hq$, 225000, 5.745),
  ($hq$EON-HQ6-18KR-US6$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 6$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 6"}$hq$, 228000, 5.860),
  ($hq$EON-HQ6-18KR-US6_5$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 6.5$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 6.5"}$hq$, 231000, 5.970),
  ($hq$EON-HQ6-18KR-US7$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 7$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 7"}$hq$, 234000, 6.080),
  ($hq$EON-HQ6-18KR-US7_5$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 7.5$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 7.5"}$hq$, 237000, 6.195),
  ($hq$EON-HQ6-18KR-US8$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 8$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 8"}$hq$, 240000, 6.310),
  ($hq$EON-HQ6-18KR-US8_5$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 8.5$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 8.5"}$hq$, 243000, 6.420),
  ($hq$EON-HQ6-18KR-US9$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 9$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 9"}$hq$, 246000, 6.530),
  ($hq$EON-HQ6-18KR-US9_5$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 9.5$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 9.5"}$hq$, 249000, 6.645),
  ($hq$EON-HQ6-18KR-US10$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 10$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 10"}$hq$, 252000, 6.760),
  ($hq$EON-HQ6-18KR-US10_5$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 10.5$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 10.5"}$hq$, 255000, 6.870),
  ($hq$EON-HQ6-18KR-US11$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 11$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 11"}$hq$, 258000, 6.980),
  ($hq$EON-HQ6-18KR-US11_5$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 11.5$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 11.5"}$hq$, 261000, 7.095),
  ($hq$EON-HQ6-18KR-US12$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 12$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 12"}$hq$, 264500, 7.210),
  ($hq$EON-HQ6-18KR-US12_5$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 12.5$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 12.5"}$hq$, 267500, 7.325),
  ($hq$EON-HQ6-18KR-US13$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 13$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 13"}$hq$, 270500, 7.440),
  ($hq$EON-HQ6-18KR-US13_5$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 13.5$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 13.5"}$hq$, 272000, 7.505),
  ($hq$EON-HQ6-18KR-US14$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 14$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 14"}$hq$, 274000, 7.570),
  ($hq$EON-HQ6-18KR-US14_5$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 14.5$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 14.5"}$hq$, 279000, 7.750),
  ($hq$EON-HQ6-18KR-US15$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 15$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 15"}$hq$, 283500, 7.930),
  ($hq$EON-HQ6-18KR-US15_5$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 15.5$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 15.5"}$hq$, 286500, 8.045),
  ($hq$EON-HQ6-18KR-US16$hq$, $hq$Harlequin Wedding Band: 18K Rose Gold, US 16$hq$, $hq${"Karat": "18K", "Metal Color": "Rose Gold", "Ring Size": "US 16"}$hq$, 290000, 8.160)
) v(sku, name, props, price, grams)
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
