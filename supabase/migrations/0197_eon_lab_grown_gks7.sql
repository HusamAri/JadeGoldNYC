-- 0197_eon_lab_grown_gks7.sql
-- EON lab-grown 10 (EON-GKS7): eşleşen alyans seti, iki yüzük. 7 × 1.8 mm düz bant, fırçalı saten yüz, iki kenarda
-- cilalı dar pah ve içinde ince oluk, yüze kesilmiş Yunan anahtarı; taşlı yüzükte önde cilalı panelde bant boyunca beş ~2 mm round
-- lab-grown taş, anahtarlı yüzük taşsız. Karat × Metal Color (9 varyant), bedenler iki zorunlu açılır liste (kişiselleştirme).
-- Ayar başına tek fiyat, her beden çifti: 10K $3.550 / 14K $4.800 / 18K $6.400
-- (alıcı %25 vitrinle $2.662,50 / $3.600 / $4.800). Kaynak: sahibin TDN linki (Amphion HH286267).
-- Kanıt: docs/eon/lab-grown/2026-12-05-greek-key-set-pricing.md + docs/eon/lab-grown/price_model.py gks.
-- Kaynak paket: docs/eon/lab-grown/10-greek-key-set/. Üretici: scripts/eon/gen_lab_grown_gks_migration.mjs — ELLE DÜZENLEMEYİN.
--
-- Görsel yok: galeri ayrı migration'dır. Bu migration Etsy'ye yazmaz.
--
-- Idempotent: ürün varsa yeniden eklenmez (not-exists); varyantlar (org_id, sku) upsert. products.price_cents en düşük ayarın
-- fiyatıdır. weight_grams = iki yüzük, US 6.5 + US 10 çifti (gerçek çift yalnız beden kutularından bilinir).
--
-- Mühür (DB'den doğrulama):
--   select md5(string_agg(sku||'|'||(properties->>'Karat')||'|'||(properties->>'Metal Color')||'|'||price_cents||'|'
--     ||to_char(weight_grams,'FM990.00'), E'\n' order by sku collate "C"))
--   from product_variants where sku like 'EON-GKS7-%';
--   beklenen: a7efca75773d0a9b886d3efce4615a58
begin;

insert into public.products (
  org_id, sku, title, description, tags, materials, status, currency,
  price_cents, quantity, has_variations, image_url, num_images, product_type,
  stone_shape, stone_origin, stone_count, setting_fee_cents, casting_fee_cents,
  listing_metadata
)
select
  '9d0336c0-8772-456d-a80c-a5f2cfe7bbd0', 'EON-GKS7', $ww$Matching Greek Key Wedding Band Set, 10K 14K 18K Gold, Lab Grown Diamonds, 7mm$ww$,
  $ww$A matching his and hers wedding band set in solid gold: two 7 mm bands with a brushed satin face between polished beveled edges and a Greek key pattern cut around it. On one band the pattern runs all the way around; on the other it pauses at the front for a row of five round lab grown diamonds.

YOUR SET
Two solid gold rings in 10K, 14K or 18K, in yellow, white or rose gold, both in the karat and color you select. Each ring is about 7 mm wide and about 1.8 mm thick, flat on top with a narrow polished bevel along each edge and a thin groove just inside it. Between the grooves the face has a fine brushed satin finish, and a Greek key (meander) pattern of linked square spirals is cut into it in crisp grooves.
- The Greek key ring: the pattern runs all the way around the band. It has no stones.
- The five-stone ring: the same pattern runs around the band and stops at the front, where exactly five round lab grown diamonds, about 2 mm each, sit in one straight line along the band, each in its own square seat inside a narrow polished panel, with brushed satin on either side.
The price is for both rings in your selected karat and color; the five lab grown diamonds are included.

CHOOSE YOUR OPTIONS
1. Karat: 10K, 14K or 18K gold.
2. Metal Color: yellow, white or rose gold.
3. Ring sizes: choose a size for each ring in the two size boxes, US 4 to US 16, including half sizes. One price for every size pair in each karat.

SIZING
Wide bands fit more snugly than thin ones, so we suggest having both fingers measured with a band about 7 mm wide. If you are between sizes, message us before ordering.

ABOUT THE LAB GROWN DIAMONDS
Laboratory-grown diamonds are grown above ground and have the same crystal structure, hardness and brilliance as mined diamonds; they are not simulants. Each of the five stones is a round brilliant cut, held by tiny beads in its own square seat, so the five read as one line of light along the band.

MADE FOR YOU
Made to order from raw precious-metal materials. The preparation time before dispatch is shown in the shipping details of this listing; transit time is separate.

CARE
Clean gently with mild soap, lukewarm water and a soft brush, then pat dry. Avoid harsh chemicals and abrasive cleaners. Remove the rings before heavy work or sport.$ww$,
  ARRAY[$ww$wedding band set$ww$,$ww$matching ring set$ww$,$ww$couple rings gold$ww$,$ww$greek key ring$ww$,$ww$greek wedding band$ww$,$ww$meander ring$ww$,$ww$lab grown diamond$ww$,$ww$14k wedding band set$ww$,$ww$gold wedding band$ww$,$ww$10k gold band$ww$,$ww$18k gold band$ww$,$ww$7mm gold band$ww$,$ww$brushed gold band$ww$]::text[], ARRAY[$ww$Solid 10K yellow gold$ww$,$ww$Solid 10K white gold$ww$,$ww$Solid 10K rose gold$ww$,$ww$Solid 14K yellow gold$ww$,$ww$Solid 14K white gold$ww$,$ww$Solid 14K rose gold$ww$,$ww$Solid 18K yellow gold$ww$,$ww$Solid 18K white gold$ww$,$ww$Solid 18K rose gold$ww$,$ww$Lab grown diamond$ww$]::text[], 'draft', 'USD',
  355000, 20, true, null, 0, 'ring',
  'round', 'lab', 5, 1000, 0,
  $ww${"productType":"ring","listingProtocol":"ring_band","protocolVersion":"etsy-listing-v1","section":null,"sourcePackage":"2026-12-05-eon-lab-grown-gks7","sourcePackagePath":"docs/eon/lab-grown/10-greek-key-set","generatorScript":"scripts/eon/gen_lab_grown_gks_migration.mjs","sourceReferenceUrl":"https://www.tdnstores.com/rings/wedding-band-sets/amphion-7mm-wide-diamond-wedding-ring-set-0-15-ctw","sourceReference":"Owner 2026-12-05: 'new listing with this couple ring create images with higgsfield eon visual language' + the TDN Stores page 'Amphion 7mm Wide, Diamond Wedding Ring Set 0.15 Ctw' (SKU HH286267; read directly 2026-12-05, seven 700 px renders downloaded, not committed). The page's own table: both rings 7 mm x 2.00 mm, comfort fit, 'Satin & Shiny'; her ring 5 round natural diamonds 0.03 ct (0.15 ct t.w., G-H, VS1-VS2, 'pave'); his ring plain. The same design is sold by LoveWeddingBands (11_9913500, 5 x 0.05 ct, 1.7 or 2.0 mm). EON makes it with lab grown stones, measured from the renders by ratio.","variationAxes":["Karat","Metal Color"],"metalColor":"Yellow, white or rose gold (Metal Color axis)","goldSolidity":"Solid gold","offersPersonalization":true,"personalizationQuestions":[{"question_type":"dropdown","question_text":"Size of the ring with the stones","required":true,"options":[{"label":"US 4"},{"label":"US 4.5"},{"label":"US 5"},{"label":"US 5.5"},{"label":"US 6"},{"label":"US 6.5"},{"label":"US 7"},{"label":"US 7.5"},{"label":"US 8"},{"label":"US 8.5"},{"label":"US 9"},{"label":"US 9.5"},{"label":"US 10"},{"label":"US 10.5"},{"label":"US 11"},{"label":"US 11.5"},{"label":"US 12"},{"label":"US 12.5"},{"label":"US 13"},{"label":"US 13.5"},{"label":"US 14"},{"label":"US 14.5"},{"label":"US 15"},{"label":"US 15.5"},{"label":"US 16"}]},{"question_type":"dropdown","question_text":"Size of the Greek key ring","required":true,"options":[{"label":"US 4"},{"label":"US 4.5"},{"label":"US 5"},{"label":"US 5.5"},{"label":"US 6"},{"label":"US 6.5"},{"label":"US 7"},{"label":"US 7.5"},{"label":"US 8"},{"label":"US 8.5"},{"label":"US 9"},{"label":"US 9.5"},{"label":"US 10"},{"label":"US 10.5"},{"label":"US 11"},{"label":"US 11.5"},{"label":"US 12"},{"label":"US 12.5"},{"label":"US 13"},{"label":"US 13.5"},{"label":"US 14"},{"label":"US 14.5"},{"label":"US 15"},{"label":"US 15.5"},{"label":"US 16"}]}],"set":{"rings":2,"soldAs":"one listing, both rings, same karat and color; sizes in two required dropdowns (Etsy personalization), one price for every size pair in each karat","stoneRing":"Greek key around the band, stopping at the front for a narrow polished rectangular panel with five round lab grown diamonds in one line along the band","keyRing":"Greek key all the way around, no stones"},"karats":[{"karat":"10K","priceCents":355000},{"karat":"14K","priceCents":480000},{"karat":"18K","priceCents":640000}],"sizes":{"from":4,"to":16,"step":0.5,"where":"personalization: one required dropdown per ring (two people, 25 x 25 = 625 size pairs cannot be variations: Etsy allows at most 400 products)"},"stone":{"origin":"lab","shape":"round","count":5,"sizeMm":"2.0","caratEach":0.03,"caratNote":"Design stones about 2.0 mm round brilliant (about 0.03 ct each, 0.15 ct for five), measured from the reference renders by ratio (stone about 0.28 of the 7 mm width) and matching the reference's own 0.03 ct. Carat weight is NOT stated in public text until the maker confirms.","colorClarity":null,"stoneUsdEach":8.4,"settingUsdEach":10,"settingFeeCents":1000,"castingFeeCents":0,"stoneCostNote":"No maker quote. The maker's only known lab rate is 280 USD/ct (Model 2 baguette): 0.03 ct = 8.40 USD a stone; setting 10 USD a stone = Model 2's channel fee, uncalibrated for square bead seats. products.setting_fee_cents is per stone (the panel multiplies by stone_count); variants carry stone_carat 0.15 and stone_cost_cents 4200."},"band":{"widthMm":7,"thicknessMm":1.8,"thicknessNote":"reference 2.00 mm; EON plain bands are 1.5 mm; 1.8 mm (as PC9/SDE6) leaves metal under 2 mm stones and the cut pattern","profile":"flat outer face, narrow polished bevel along each edge, a thin groove just inside each bevel framing the patterned zone","finish":"brushed satin face between the grooves, polished bevels and inside","pattern":"Greek key (meander) of linked square spirals cut into the brushed zone in narrow crisp grooves; one unit is about as long as the patterned zone is wide (about 4.5 mm)","stonePanel":"five-stone ring only: a plain brushed section at the front holds a narrow polished panel (about 2.5 x 11 mm) with five 2 mm round stones in one line along the band, each in a square seat with tiny corner beads"},"gram":{"model":"maker's 14K band list (docs/artifact-studio/maker_cost.py list_g14 = width x (0.836 + 0.0515 x US) x thickness / 1.5), full rectangular 7.0 x 1.8 mm section per ring (bevels, grooves, pattern and stone seats take metal; the difference stays in the cost as a buffer), x alloy density ratio","anchorPair":{"stoneRingUs":6.5,"keyRingUs":10},"anchorPairGrams":{"10K":18.89,"14K":21.18,"18K":24.08},"densityRatio":{"10K":0.892,"14K":1,"18K":1.137},"weightSource":"estimated","variantWeightNote":"product_variants.weight_grams = both rings at the anchor pair (US 6.5 + US 10); the real pair is known only from the two size boxes, and the price floor covers every pair up to US 16 + US 16"},"pricing":{"makerQuote":null,"costBasis":"per karat at the anchor pair (US 6.5 + US 10): maker convention 14K grams x 100 USD (gold + labour), 10K/18K USD per gram from lib/gold-cost.ts derivePurchaseCentsPerGram, + 5 stones x (8.40 + 10) + Greek key cutting 40 USD a ring + packaging 2 x 8 and shipping 22","keyPatternUsdEachRing":40,"packagingUsd":16,"shippingUsd":22,"multiplier":1.55,"storePromotionRate":0.25,"onePriceAllSizePairs":true,"spotUsdPerOzt":3795.15,"spotDate":"2026-12-05","spotSource":"gold-api.com 2026-12-05T20:19Z","byKarat":{"10K":{"listUsd":3550,"buyerUsd":2662.5,"ratePerGramUsd":79.38,"gramsAtAnchorPair":18.89,"goldUsdAtAnchorPair":1499.88,"extrasUsd":172,"landedUsdAtAnchorPair":1709.88,"engineUsd":2650,"engineListUsdAtAnchorPair":3535,"everyPairFloorListUsd":3445,"everyPairFloorListUsdAt35":3970,"worstOffsiteProfitByPairUsd":{"4+7":768,"6.5+10":599,"10+14":369,"16+16":124},"worstOffsiteProfitByPairUsdAt35":{"4+7":446,"6.5+10":278,"10+14":48,"16+16":-197}},"14K":{"listUsd":4800,"buyerUsd":3600,"ratePerGramUsd":100,"gramsAtAnchorPair":21.18,"goldUsdAtAnchorPair":2118.27,"extrasUsd":172,"landedUsdAtAnchorPair":2328.27,"engineUsd":3609,"engineListUsdAtAnchorPair":4815,"everyPairFloorListUsd":4640,"everyPairFloorListUsdAt35":5355,"worstOffsiteProfitByPairUsd":{"4+7":1067,"6.5+10":829,"10+14":505,"16+16":159},"worstOffsiteProfitByPairUsdAt35":{"4+7":633,"6.5+10":395,"10+14":70,"16+16":-276}},"18K":{"listUsd":6400,"buyerUsd":4800,"ratePerGramUsd":120.13,"gramsAtAnchorPair":24.08,"goldUsdAtAnchorPair":2893.3,"extrasUsd":172,"landedUsdAtAnchorPair":3103.3,"engineUsd":4810,"engineListUsdAtAnchorPair":6415,"everyPairFloorListUsd":6145,"everyPairFloorListUsdAt35":7090,"worstOffsiteProfitByPairUsd":{"4+7":1465,"6.5+10":1140,"10+14":697,"16+16":224},"worstOffsiteProfitByPairUsdAt35":{"4+7":886,"6.5+10":561,"10+14":118,"16+16":-355}}},"alternativesByThickness":{"2mm":{"10K":{"listUsd":3900,"buyerUsd":2925,"everyPairFloorListUsd":3765,"profitAt16plus16":143,"profitAt6_5plus10":670},"14K":{"listUsd":5300,"buyerUsd":3975,"everyPairFloorListUsd":5100,"profitAt16plus16":188,"profitAt6_5plus10":933},"18K":{"listUsd":7050,"buyerUsd":5287.5,"everyPairFloorListUsd":6770,"profitAt16plus16":242,"profitAt6_5plus10":1260}},"1.5mm":{"10K":{"listUsd":3050,"buyerUsd":2287.5,"everyPairFloorListUsd":2960,"profitAt16plus16":114,"profitAt6_5plus10":510},"14K":{"listUsd":4100,"buyerUsd":3075,"everyPairFloorListUsd":3955,"profitAt16plus16":148,"profitAt6_5plus10":707},"18K":{"listUsd":5400,"buyerUsd":4050,"everyPairFloorListUsd":5210,"profitAt16plus16":180,"profitAt6_5plus10":944}}},"marketAnchors":["TDN Stores Amphion HH286267 (the reference, read 2026-12-05): natural 0.15 ct t.w.; 10K 2,274 USD at US 4 + US 4, 14K +208, 18K +538, each full size +10 / +16.36 / +25.45 per ring; typical pair (US 6.5 + US 10) 10K 2,359 / 14K 2,621 / 18K 3,028. Its 14K-10K step implies about 1,920 USD/oz gold: the karat prices are stale.","LoveWeddingBands 11_9913500, same design, natural 5 x 0.05 ct (read 2026-12-05): 10K 2,574 USD (US 4 + US 4) to 3,074 (US 13 + US 7.25); 14K 3,581 to 4,373; thickness 1.7 or 2.0 mm at the same price.","25karats HH-FC101012 Greek key set without stones, 5.5 mm, 10.98 g for the 10K pair at US 4 (read 2026-12-05): 1,858 USD."],"methodology":"docs/eon/lab-grown/price_model.py gks; formula lib/pricing-engine/eon-cost.ts 457-472; karat rule lib/gold-cost.ts derivePurchaseCentsPerGram"},"classification":{"protocol":"ring_band","taxonomy":"Jewelry > Rings > Bands (1232)","basis":"ring_band is live in prod and needs no Width or Ring Size axis; wedding_band would demand Width x Ring Size per variant, which a set with two sizes cannot carry. Karat x Metal Color go to custom slots 513/514 (lib/etsy/create-listing.ts), 9 products. A dedicated wedding-set protocol would need code and a deploy."},"approval":{"authority":"Owner card 2026-12-05 (one card, four answers) on the request 'new listing with this couple ring create images with higgsfield eon visual language'. Thickness and price = 1.8 mm: 10K 3,550 / 14K 4,800 / 18K 6,400 -> 25% sale 2,662.50 / 3,600 / 4,800, one price for every size pair in each karat. Engraving = none (only the two required size dropdowns). Gallery = generate the 9 Higgsfield frames from images/PROMPTS-REVIEW.md (03 sends only the key ring's crop) + the locally typeset spec card, hero first, about 26 credits, cap 40. Panel down = plan a storage cleanup, nothing deleted without the owner's OK.","panelDraftAuthorized":true,"etsyDraftCreationAuthorized":true,"livePublicationAuthorized":false,"blockers":["Gallery not attached yet (9 frames + spec card; until the gallery migration is applied the draft has no photos)","Supabase project restricted (exceed_storage_size_quota; storage 4.87 GB against the free plan's 1 GB, database 0.80 GB against 0.5 GB; HTTP 402 on REST, auth and storage, re-checked 2026-12-05): the panel and every Etsy push route are down. Owner chose a storage cleanup plan (nothing deleted without their OK); the Etsy draft waits for the panel","No maker quote for this design: cost is grams x 100 USD in 14K (10K/18K by the karat rule) + five stones, 8.40 USD and setting 10 USD each, + Greek key cutting 40 USD a ring, all estimates","Maker to confirm: thickness (design 1.8 mm; reference 2.0), pattern cutting fee, stone size (design 2.0 mm round, 0.03 ct) and setting fee, lab grown, 10K and 18K rates, white gold rhodium plating, comfort fit or flat inside, resizing, preparation time","Etsy needs at least one unedited real photo of a made piece before the listing can be published (playbook 04)","Older panel draft of this design (EON-AMPHION-7MM-SET, 2026-11-08, no variants or price, ten images from another tool now unreachable): left untouched","No shop section for lab grown pieces yet","Spanish translation not written"]},"variantSeal":"a7efca75773d0a9b886d3efce4615a58"}$ww$::jsonb
where not exists (
  select 1 from public.products p where p.org_id = '9d0336c0-8772-456d-a80c-a5f2cfe7bbd0' and p.sku = 'EON-GKS7'
);

insert into public.product_variants (
  org_id, sku, product_id, name, properties, price_cents, quantity,
  weight_grams, weight_source, active, currency,
  stone_carat, stone_cost_cents, stone_cost_source
)
select
  p.org_id,
  'EON-GKS7-' || r.karat || '-' || r.code,
  p.id,
  r.karat || ' / ' || r.color,
  jsonb_build_object('Karat', r.karat, 'Metal Color', r.color),
  r.price,
  20,
  r.grams,
  'estimated',
  true,
  'USD',
  0.15,
  4200,
  'manual'
from public.products p
cross join (values
    ('10K','YG','Yellow Gold',355000,18.89),
    ('10K','WG','White Gold',355000,18.89),
    ('10K','RG','Rose Gold',355000,18.89),
    ('14K','YG','Yellow Gold',480000,21.18),
    ('14K','WG','White Gold',480000,21.18),
    ('14K','RG','Rose Gold',480000,21.18),
    ('18K','YG','Yellow Gold',640000,24.08),
    ('18K','WG','White Gold',640000,24.08),
    ('18K','RG','Rose Gold',640000,24.08)) as r(karat, code, color, price, grams)
where p.org_id = '9d0336c0-8772-456d-a80c-a5f2cfe7bbd0' and p.sku = 'EON-GKS7'
on conflict (org_id, sku) do update set
  product_id = excluded.product_id,
  name = excluded.name,
  properties = excluded.properties,
  price_cents = excluded.price_cents,
  quantity = excluded.quantity,
  weight_grams = excluded.weight_grams,
  weight_source = excluded.weight_source,
  active = excluded.active,
  stone_carat = excluded.stone_carat,
  stone_cost_cents = excluded.stone_cost_cents,
  stone_cost_source = excluded.stone_cost_source,
  updated_at = now();

commit;
