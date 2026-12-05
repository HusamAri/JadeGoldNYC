#!/usr/bin/env node
/**
 * EON lab-grown 10 Greek Key Wedding Band Set (EON-GKS7) → panel taslağı: supabase/migrations/0197_eon_lab_grown_gks7.sql
 *
 * Girdi YALNIZ docs/eon/lab-grown/10-greek-key-set/listing.json. Kaynak: sahibin linki TDN Stores "Amphion 7mm Wide, Diamond
 * Wedding Ring Set 0.15 Ctw" (HH286267, 2026-12-05) + "new listing with this couple ring create images with higgsfield eon
 * visual language". Tasarım: iki 7 mm bant (1,8 mm), fırçalı saten yüz, iki kenarda cilalı dar pah ve hemen içinde ince oluk,
 * yüze kesilmiş Yunan anahtarı; taşlı yüzükte önde cilalı dar panelde bant boyunca tek sıra beş ~2 mm round lab-grown taş.
 *
 * SET tek listing: iki yüzük, aynı ayar ve renk. Eksen Karat × Metal Color (9 varyant, Etsy özel slotları 513/514). İki kişinin
 * bedeni varyasyon OLAMAZ (25 × 25 = 625 > 400 ürün): her yüzük için zorunlu açılır liste (Etsy kişiselleştirmesi,
 * listing_metadata.personalizationQuestions; lib/etsy/create-listing.ts personalizationFor). Kişiselleştirme fiyatı
 * değiştiremez, bu yüzden ayar başına tek fiyat EN BÜYÜK çifti (US 16 + US 16) da karşılar.
 *
 * Maliyet ayar başına, bedene göre iki yüzüğün toplamı: üretici konvansiyonu 14K gram × $100, 10K/18K $/g panelin KENDİ kuralı
 * (lib/gold-cost.ts derivePurchaseCentsPerGram, doğrudan içe aktarılır) + beş taş × ($8,40 + takma $10) + yüzük başı anahtar kesme
 * $40 + iki kutu ve tek kargo ($38). Python price_model.py gks ile bağımsız; listing.json'daki her sayı burada yeniden üretilir.
 *
 * Sahip onayı (approval.authority) yazılmadan migration dosyası yazılmaz: kuru koşu yalnız özeti ve mührü basar.
 *
 * Kullanım: node scripts/eon/gen_lab_grown_gks_migration.mjs
 */
import assert from "node:assert/strict";
import { createHash } from "node:crypto";
import { readFile, writeFile } from "node:fs/promises";
import path from "node:path";
import { fileURLToPath } from "node:url";

import { derivePurchaseCentsPerGram } from "../../lib/gold-cost.ts";
import { EON_ORG } from "./lab_grown_band.mjs";
import { checkListingText, UNQUALIFIED_DIAMOND } from "./lab_grown_gates.mjs";

const here = path.dirname(fileURLToPath(import.meta.url));
const repoRoot = path.resolve(here, "../..");
const pkgRel = "docs/eon/lab-grown/10-greek-key-set";
const L = JSON.parse(await readFile(path.join(repoRoot, pkgRel, "listing.json"), "utf8"));
const fileName = "0197_eon_lab_grown_gks7.sql";
const outFile = path.join(repoRoot, "supabase/migrations", fileName);
const KARATS = ["10K", "14K", "18K"];

// ---- metin kapıları
checkListingText(L, { karats: KARATS });
assert.deepEqual(L.karats.map((k) => k.karat), KARATS, "ayarlar 10K/14K/18K sırasıyla");
assert.deepEqual(L.variationAxes, ["Karat", "Metal Color"], "set: beden varyasyon değil, kişiselleştirme");
assert.deepEqual(L.colors, [["YG", "Yellow Gold"], ["WG", "White Gold"], ["RG", "Rose Gold"]]);
const D = L.description;
for (const opt of ["1. Karat: 10K, 14K or 18K gold.", "2. Metal Color: yellow, white or rose gold.",
  "3. Ring sizes: choose a size for each ring in the two size boxes, US 4 to US 16, including half sizes. One price for every size pair in each karat."]) {
  assert(D.includes(opt), `seçenek satırı yok: ${opt}`);
}
assert.equal(L.pricing.onePriceAllSizePairs, true);
assert(D.includes("The price is for both rings in your selected karat and color; the five lab grown diamonds are included."), "set fiyatı iki yüzük");
assert(D.includes(`about ${L.band.widthMm} mm wide and about ${L.band.thicknessMm} mm thick`), "ölçü cümlesi listing.json ile aynı");
for (const w of ["two 7 mm bands", "Greek key (meander) pattern of linked square spirals", "narrow polished bevel along each edge",
  "a thin groove just inside it", "fine brushed satin finish", "The Greek key ring: the pattern runs all the way around the band. It has no stones.",
  "The five-stone ring:", "exactly five round lab grown diamonds, about 2 mm each", "in one straight line along the band",
  "each in its own square seat inside a narrow polished panel", "both in the karat and color you select"]) {
  assert(D.includes(w), `açıklamada tasarım öğesi yok: ${w}`);
}
const all = L.title + "\n" + D + "\n" + L.tags.join(" ");
assert(!/\bcarats?\b|\bct\b|\bctw\b|\bt\.?w\b|0\.\d{2,3}\s*ct|0\.15|0\.03/i.test(D), "karat üretici teyidi olmadan yazılmaz");
assert(!/comfort[- ]fit/i.test(all), "konfor kesim üretici teyidi olmadan yazılmaz (referans konfor diyor)");
assert(!/resiz/i.test(all), "resize iddiası yok (desenli bantta beden değişimi deseni böler; üretici teyidi yok)");
assert(!/\bby hand\b|\bhand[- ]?(set|made|finished|engraved|cut)\b|no two (rings|bands)|rhodium|plated|natural diamond|G-H|VS1/i.test(all),
  "el işi / kaplama / doğal taş iddiası yok (referansın doğal G-H VS taşları kopyalanmaz)");
assert(!/\b(eternity|pav[eé]|channel|milgrain|two tone|pear|toi et moi|baguette|princess|flush[- ]set|set flush|hammer(ed)?|star|beveled edges)\b/i.test(L.title + L.tags.join(" ")),
  "kardeş listing sözcüğü başlıkta/tag'de");
// Taşlar kare yuvada küçük boncuklarla tutulur (band.stonePanel, prompt "tiny beads"): açıklamada flush iddiası olamaz.
assert(!/\bflush\b/i.test(L.description), "açıklama: taş boncukla tutulur, flush iddiası yok");
assert(!/anniversary|promise|gift/i.test(L.title + L.tags.join(" ")), "vesile sözcüğü başlıkta/tag'de yok (03-seo)");
assert(/\bGreek Key\b/.test(L.title) && /\bWedding Band Set\b/.test(L.title) && /\b7mm\b/.test(L.title), "başlıkta ürün adı ve ölçü");
assert.equal(L.listingProtocol, "ring_band", "prod'da canlı protokol (zorunlu eksen yok)");
assert.equal(L.band.widthMm, 7);
assert.equal(L.stone.origin, "lab");
assert.equal(L.stone.shape, "round");
assert.equal(L.stone.count, 5);

// ---- iki bedeni soran zorunlu açılır listeler (Etsy: soru 1-45 kr, 1-30 seçenek, etiket ≤20 kr; dropdown'da instructions yok)
const sizes = [];
for (let s = L.sizes.from; s <= L.sizes.to + 1e-9; s += L.sizes.step) sizes.push(Number(s.toFixed(1)));
assert.equal(sizes.length, 25);
const labels = sizes.map((s) => `US ${Number.isInteger(s) ? s : s.toFixed(1)}`);
const Q = L.personalizationQuestions;
assert.equal(Q.length, 2, "her yüzük için bir beden sorusu");
assert.deepEqual(Q.map((q) => q.question_text), ["Size of the ring with the stones", "Size of the Greek key ring"]);
for (const q of Q) {
  assert.equal(q.question_type, "dropdown");
  assert.equal(q.required, true);
  assert(q.question_text.length >= 1 && q.question_text.length <= 45);
  assert(!("instructions" in q), "dropdown'da instructions yok");
  assert.deepEqual(q.options.map((o) => o.label), labels, "seçenekler US 4 - US 16 yarım bedenler");
  for (const o of q.options) assert(o.label.length <= 20, o.label);
  assert(!UNQUALIFIED_DIAMOND.test(q.question_text), "soru metninde niteliksiz diamond");
}

// ---- gram: iki yüzük, üreticinin 14K bant listesi, tam kesit × alaşım yoğunluğu (pah, oluk, desen ve yuvalar tampon)
const DENS = { "10K": 0.892, "14K": 1.0, "18K": 1.137 };
assert.deepEqual(L.gram.densityRatio, DENS);
const ringG = (us, k) => L.band.widthMm * (0.836 + 0.0515 * us) * L.band.thicknessMm / 1.5 * DENS[k];
const pairG = (a, b, k) => ringG(a, k) + ringG(b, k);
const { stoneRingUs: HER, keyRingUs: HIS } = L.gram.anchorPair;
for (const k of KARATS) assert.equal(Number(pairG(HER, HIS, k).toFixed(2)), L.gram.anchorPairGrams[k], `çift gramı ${k}`);

// ---- maliyet (panelin kendi ayar kuralı içe aktarıldı)
const P = L.pricing;
const spot = P.spotUsdPerOzt;
const rateUsd = (k) => derivePurchaseCentsPerGram(k, spot, 10000) / 100;
const STONE_USD = L.stone.stoneUsdEach, SET_USD = L.stone.settingUsdEach;
assert.equal(STONE_USD, Math.round(L.stone.caratEach * 280 * 100) / 100, "taş $280/ct × 0,03 ct");
assert.equal(L.stone.settingFeeCents, SET_USD * 100, "products.setting_fee_cents taş başına");
const extras = L.stone.count * (STONE_USD + SET_USD) + 2 * P.keyPatternUsdEachRing;
const landed = (a, b, k) => pairG(a, b, k) * rateUsd(k) + extras + P.packagingUsd + P.shippingUsd;
const sale = 1 - P.storePromotionRate;
const profitAt = (list, a, b, k, s = sale) => {
  const buyer = list * s;
  return 0.905 * buyer - Math.min(0.15 * buyer, 100) - 0.45 - landed(a, b, k);
};
const r2 = (x) => Math.round(x * 100) / 100;
// en kötü çift: maliyet her iki bedende de artar, yani tüm 625 çiftin en kötüsü US 16 + US 16 (yine de hepsi taranır)
const floorFor = (k, s) => {
  let f = 5;
  for (;;) {
    let worst = Infinity;
    for (const a of sizes) for (const b of sizes) worst = Math.min(worst, profitAt(f, a, b, k, s));
    if (worst >= 50) return f;
    f += 5;
  }
};
const pairKey = (a, b) => `${a}+${b}`;
for (const k of KARATS) {
  const B = P.byKarat[k];
  const list = L.karats.find((x) => x.karat === k).priceCents / 100;
  assert.equal(B.listUsd, list, `${k} liste`);
  assert.equal(B.buyerUsd, list * sale, `${k} alıcı (tam sent, yuvarlanmaz)`);
  assert.equal(B.ratePerGramUsd, rateUsd(k), `${k} $/g`);
  assert.equal(B.gramsAtAnchorPair, L.gram.anchorPairGrams[k]);
  assert.equal(r2(pairG(HER, HIS, k) * rateUsd(k)), B.goldUsdAtAnchorPair, `${k} altın`);
  assert.equal(r2(extras), B.extrasUsd, `${k} ekler`);
  assert.equal(r2(landed(HER, HIS, k)), B.landedUsdAtAnchorPair, `${k} landed`);
  const engine = Math.round(landed(HER, HIS, k) * P.multiplier);
  assert.equal(engine, B.engineUsd, `${k} motor`);
  assert.equal(Math.ceil(engine / sale / 5 - 1e-12) * 5, B.engineListUsdAtAnchorPair, `${k} motor listesi`);
  for (const [key, v] of Object.entries(B.worstOffsiteProfitByPairUsd)) {
    const [a, b] = key.split("+").map(Number);
    assert.equal(Math.round(profitAt(list, a, b, k)), v, `kâr tablosu bayat: ${k} ${key}`);
  }
  for (const [key, v] of Object.entries(B.worstOffsiteProfitByPairUsdAt35)) {
    const [a, b] = key.split("+").map(Number);
    assert.equal(Math.round(profitAt(list, a, b, k, 0.65)), v, `%35 kâr tablosu bayat: ${k} ${key}`);
  }
  const floor = floorFor(k, sale);
  assert.equal(floor, B.everyPairFloorListUsd, `${k} her çift ≥ $50 taban listesi bayat`);
  assert.equal(floorFor(k, 0.65), B.everyPairFloorListUsdAt35, `${k} %35 tabanı bayat`);
  assert(list >= floor, `${k}: tek fiyat bir beden çiftinde en kötü Offsite'ta $50'ın altında`);
  console.log(`EON-GKS7 ${k}: list ${list} buyer ${(list * sale).toFixed(2)}; landed ${pairKey(HER, HIS)} ${landed(HER, HIS, k).toFixed(2)}; `
    + `worst-Offsite profit 16+16 ${profitAt(list, 16, 16, k).toFixed(0)}; every-pair floor ${floor}; engine list ${B.engineListUsdAtAnchorPair}`);
}
assert(L.karats[0].priceCents < L.karats[1].priceCents && L.karats[1].priceCents < L.karats[2].priceCents, "10K < 14K < 18K");

// ---- varyant satırları + mühür
const stoneCarat = Number((L.stone.count * L.stone.caratEach).toFixed(2));
const stoneCostCents = Math.round(L.stone.count * STONE_USD * 100);
const rows = [];
for (const { karat, priceCents } of L.karats) {
  for (const [code, name] of L.colors) {
    rows.push({ sku: `${L.productSku}-${karat}-${code}`, karat, code, color: name, price: priceCents,
      grams: Number(pairG(HER, HIS, karat).toFixed(2)) });
  }
}
assert.equal(rows.length, 9);
for (const r of rows) assert(r.sku.length <= 32, r.sku);
assert.equal(new Set(rows.map((r) => r.sku)).size, rows.length, "SKU tekil değil");
const seal = createHash("md5").update([...rows].sort((a, b) => (a.sku < b.sku ? -1 : 1))
  .map((r) => [r.sku, r.karat, r.color, r.price, r.grams.toFixed(2)].join("|")).join("\n")).digest("hex");
console.log(`pair grams (US ${HER} + US ${HIS}) 10K ${L.gram.anchorPairGrams["10K"]} / 14K ${L.gram.anchorPairGrams["14K"]} / 18K `
  + `${L.gram.anchorPairGrams["18K"]}; stones ${L.stone.count} = ${stoneCarat} ct, ${stoneCostCents} c + setting ${L.stone.settingFeeCents} c each; `
  + `variants ${rows.length}; variantSeal ${seal}`);

if (!L.approval?.authority) {
  console.log(`DRY RUN: approval.authority boş, ${fileName} yazılmadı (sahip kartı bekleniyor)`);
  process.exit(0);
}
assert.equal(L.approval.panelDraftAuthorized, true);

// ---- SQL
const q = (s) => {
  assert(!String(s).includes("$ww$"), "dollar-quote çakışması");
  return `$ww$${s}$ww$`;
};
const arr = (xs) => `ARRAY[${xs.map(q).join(",")}]::text[]`;
const meta = {
  productType: L.productType,
  listingProtocol: L.listingProtocol,
  protocolVersion: "etsy-listing-v1",
  section: null,
  sourcePackage: L.sourcePackage,
  sourcePackagePath: pkgRel,
  generatorScript: "scripts/eon/gen_lab_grown_gks_migration.mjs",
  sourceReferenceUrl: L.referenceUrl,
  sourceReference: L.referenceNote,
  variationAxes: L.variationAxes,
  metalColor: "Yellow, white or rose gold (Metal Color axis)",
  goldSolidity: "Solid gold",
  offersPersonalization: true,
  personalizationQuestions: L.personalizationQuestions,
  set: L.set,
  karats: L.karats,
  sizes: L.sizes,
  stone: L.stone,
  band: L.band,
  gram: L.gram,
  pricing: L.pricing,
  classification: L.classification,
  approval: L.approval,
  variantSeal: seal,
};
const minPrice = Math.min(...L.karats.map((k) => k.priceCents));
const usd = (n) => `$${n.toLocaleString("de-DE", { minimumFractionDigits: Number.isInteger(n) ? 0 : 2, maximumFractionDigits: 2 })}`;
const B = P.byKarat;
const values = rows.map((r) => `('${r.karat}','${r.code}','${r.color}',${r.price},${r.grams.toFixed(2)})`).join(",\n    ");
const sql = `-- ${fileName}
-- EON lab-grown 10 (EON-GKS7): eşleşen alyans seti, iki yüzük. 7 × ${L.band.thicknessMm} mm düz bant, fırçalı saten yüz, iki kenarda
-- cilalı dar pah ve içinde ince oluk, yüze kesilmiş Yunan anahtarı; taşlı yüzükte önde cilalı panelde bant boyunca beş ~2 mm round
-- lab-grown taş, anahtarlı yüzük taşsız. Karat × Metal Color (9 varyant), bedenler iki zorunlu açılır liste (kişiselleştirme).
-- Ayar başına tek fiyat, her beden çifti: 10K ${usd(B["10K"].listUsd)} / 14K ${usd(B["14K"].listUsd)} / 18K ${usd(B["18K"].listUsd)}
-- (alıcı %25 vitrinle ${usd(B["10K"].buyerUsd)} / ${usd(B["14K"].buyerUsd)} / ${usd(B["18K"].buyerUsd)}). Kaynak: sahibin TDN linki (Amphion HH286267).
-- Kanıt: docs/eon/lab-grown/2026-12-05-greek-key-set-pricing.md + docs/eon/lab-grown/price_model.py gks.
-- Kaynak paket: ${pkgRel}/. Üretici: scripts/eon/gen_lab_grown_gks_migration.mjs — ELLE DÜZENLEMEYİN.
--
-- Görsel yok: galeri ayrı migration'dır. Bu migration Etsy'ye yazmaz.
--
-- Idempotent: ürün varsa yeniden eklenmez (not-exists); varyantlar (org_id, sku) upsert. products.price_cents en düşük ayarın
-- fiyatıdır. weight_grams = iki yüzük, US ${HER} + US ${HIS} çifti (gerçek çift yalnız beden kutularından bilinir).
--
-- Mühür (DB'den doğrulama):
--   select md5(string_agg(sku||'|'||(properties->>'Karat')||'|'||(properties->>'Metal Color')||'|'||price_cents||'|'
--     ||to_char(weight_grams,'FM990.00'), E'\\n' order by sku collate "C"))
--   from product_variants where sku like '${L.productSku}-%';
--   beklenen: ${seal}
begin;

insert into public.products (
  org_id, sku, title, description, tags, materials, status, currency,
  price_cents, quantity, has_variations, image_url, num_images, product_type,
  stone_shape, stone_origin, stone_count, setting_fee_cents, casting_fee_cents,
  listing_metadata
)
select
  '${EON_ORG}', '${L.productSku}', ${q(L.title)},
  ${q(L.description)},
  ${arr(L.tags)}, ${arr(L.materials)}, 'draft', 'USD',
  ${minPrice}, ${L.quantityPerVariant}, true, null, 0, '${L.productType}',
  '${L.stone.shape}', '${L.stone.origin}', ${L.stone.count}, ${L.stone.settingFeeCents}, ${L.stone.castingFeeCents},
  ${q(JSON.stringify(meta))}::jsonb
where not exists (
  select 1 from public.products p where p.org_id = '${EON_ORG}' and p.sku = '${L.productSku}'
);

insert into public.product_variants (
  org_id, sku, product_id, name, properties, price_cents, quantity,
  weight_grams, weight_source, active, currency,
  stone_carat, stone_cost_cents, stone_cost_source
)
select
  p.org_id,
  '${L.productSku}-' || r.karat || '-' || r.code,
  p.id,
  r.karat || ' / ' || r.color,
  jsonb_build_object('Karat', r.karat, 'Metal Color', r.color),
  r.price,
  ${L.quantityPerVariant},
  r.grams,
  '${L.gram.weightSource}',
  true,
  'USD',
  ${stoneCarat.toFixed(2)},
  ${stoneCostCents},
  'manual'
from public.products p
cross join (values
    ${values}) as r(karat, code, color, price, grams)
where p.org_id = '${EON_ORG}' and p.sku = '${L.productSku}'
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
`;
await writeFile(outFile, sql);
console.log(`wrote ${path.relative(repoRoot, outFile)}`);
