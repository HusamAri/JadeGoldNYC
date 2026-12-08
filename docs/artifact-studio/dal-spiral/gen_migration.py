"""catalog.json -> supabase/migrations/0201_leander_briar_ring.sql (+ seal.json).

Panel draft only (products.status='draft', etsy_listing_id null); nothing is written to Etsy.
Shape of twig/gen_migration.py: one product, 243 variants (Karat x Metal Color x Ring Size),
10 gallery images from public/artifact/briar/R01/01..10.jpg, every value sealed (md5).
The SQL has no begin/commit so it can also run inside one DO block (atomic) when applied over pg_net.
Run: python3 docs/artifact-studio/dal-spiral/gen_migration.py
"""
import hashlib, json, pathlib

HERE = pathlib.Path(__file__).parent
ROOT = HERE.parents[2]
cat = json.load(open(HERE / "catalog.json"))
ORG = cat["org"]
it = cat["items"][0]
PKG = "2026-12-08-leander-dal-spiral"
BASE = "https://amuletta.artifactstudio.info/artifact/briar"
N_IMG = 10


def q(s):
    assert "$mo$" not in s
    return "$mo$" + s + "$mo$"


n = it["name"]
ALTS = [
    f"{n} in solid 14K yellow gold standing on warm grey stone, a thin polished band with angular spurs on both edges",
    f"{n} worn on the hand resting at the collarbone over a forest green linen shirt",
    f"{n} worn on a hand resting on the edge of a forest green plaster table",
    f"{n} on a hand form rising from a forest green stone plinth",
    f"{n} on a hand lying flat on forest green felt, the band far narrower than the fingernail",
    f"Close-up of the polished band and angular spurs of the {n} lying flat on forest green stone",
    f"{n} standing on a forest green stone block beside a small river stone",
    f"{n} in a small forest green gift box lined with natural linen",
    f"{n} in yellow, white and rose gold side by side",
    f"{n} worn on a hand resting on the lapel of a forest green wool blazer",
]
assert len(ALTS) == N_IMG
files = sorted(p.name for p in (ROOT / "public/artifact/briar/R01").glob("[0-9][0-9].jpg"))
assert files == [f"{k:02d}.jpg" for k in range(1, N_IMG + 1)], files
gal = []
for pos, alt in enumerate(ALTS):
    for bad in ("—", "–", "â", "lab", "visualization", "diamond"):
        assert bad not in alt.lower(), alt
    gal.append((pos, f"{BASE}/R01/{pos + 1:02d}.jpg", alt))

seal_lines = list(
    ("|".join([v["sku"], v["properties"]["Karat"], v["properties"]["Metal Color"], v["properties"]["Ring Size"],
               str(v["price_cents"]), f"{v['grams']:.2f}"]) for v in sorted(it["variants"], key=lambda v: v["sku"].encode())))
SEAL = hashlib.md5("\n".join(seal_lines).encode()).hexdigest()
DESC_MD5 = hashlib.md5(it["description"].encode()).hexdigest()
TAG_SEAL = hashlib.md5((it["sku"] + "|" + ",".join(it["tags"])).encode()).hexdigest()
gal_seal = sorted((f"{it['sku']}|{p}|{u}|{a}" for p, u, a in gal), key=lambda s: s.encode())
GAL_SEAL = hashlib.md5("\n".join(gal_seal).encode()).hexdigest()

basis = cat["pricingBasis"]
meta = {
    "productType": "ring", "listingProtocol": it["listingProtocol"], "protocolVersion": "etsy-listing-v1",
    "offersPersonalization": False, "modelId": it["id"], "name": n, "collection": "Briar",
    "enamel": [], "goldOnly": True, "stones": "none",
    "dims": it["dims"], "variationAxes": it["variationAxes"],
    "sourcePackage": PKG, "sourcePackagePath": "docs/artifact-studio/dal-spiral",
    "generatorScript": "docs/artifact-studio/dal-spiral/gen_migration.py",
    "grams14Ref": it["grams14Ref"], "refPriceCents": it["refPriceCents"],
    "makerCost14KRefUsd": it["makerCost14KRefUsd"], "weightSource": "geometry_estimate", "missingHero": False,
    "video": "docs/artifact-studio/dal-spiral/video/leander-briar-ring.mp4",
    "pricing": {"goldSpotUsdPerOzt": basis["spotUsdOzt"], "goldQuoteSource": basis["spotSource"],
                "status": "ESTIMATE_RING_RULE_1124", "saleFloor": "25% shop-wide sale, 10% of buyer price left",
                "methodology": basis["rule"] + ". Estimated: " + "; ".join(basis["estimated"]) + "."},
    "approval": {"blockers": [
        "ESTIMATED PRICE: the maker has not quoted this design; grams are band geometry anchored to the reference's listed 1.57 g in 14K.",
        "Images and video are generated (Higgsfield) from a reference form; photograph the physical piece after the first one is made.",
    ], "etsyDraftCreationAuthorized": True, "livePublicationAuthorized": False,
        "authority": "Owner request 2026-12-08: create a Leander listing from a Turkish reference (Dal Spiral, thin branch band), US sizes, Leander visual language, multi-scene commercial video; prices hold at a 25% shop-wide sale."},
    "variantSeal": SEAL,
}

SEP = ",\n"
VROWS = SEP.join(f"  ({q(v['sku'])}, {q(n + ': ' + v['properties']['Karat'] + ' ' + v['properties']['Metal Color'] + ', ' + v['properties']['Ring Size'])}, {q(json.dumps(v['properties']))}, {v['price_cents']}, {v['grams']:.2f})" for v in it['variants'])
GROWS = SEP.join(f"  ({p}, {q(u)}, {q(a)})" for p, u, a in gal)
sql = f"""-- 0201_leander_briar_ring.sql
-- Leander (by Artifact Studio Jewelry): Briar Ring, 1 listing, 243 variants
-- (Karat x Metal Color x Ring Size), 10 images. Panel draft only; this migration does not write to Etsy.
-- Source package: docs/artifact-studio/dal-spiral/ (catalog.py). Generator: gen_migration.py. DO NOT EDIT BY HAND.
-- Idempotent: product inserts only when neither sku nor id exists; variants upsert on (org_id, sku);
-- images insert only under a product still unpublished (etsy_listing_id is null).
-- Seals (run after apply):
--   variants: 243 / {SEAL}   (md5 of sku|Karat|Metal Color|Ring Size|price_cents|grams, order by sku collate "C")
--   md5(description) = {DESC_MD5}
--   md5(sku||'|'||array_to_string(tags, ',')) = {TAG_SEAL}
--   gallery: {N_IMG} / {GAL_SEAL}

insert into public.products (
  id, org_id, sku, title, description, tags, materials, status, currency,
  price_cents, quantity, has_variations, image_url, num_images, product_type, listing_metadata
)
select {q(it['productId'])}::uuid, '{ORG}', {q(it['sku'])}, {q(it['title'])}, {q(it['description'])},
  ARRAY[{",".join(q(t) for t in it['tags'])}]::text[], ARRAY['Solid gold'], 'draft', 'USD',
  {min(v['price_cents'] for v in it['variants'])}, 20, true, '{BASE}/R01/01.jpg', {N_IMG}, 'ring',
  {q(json.dumps(meta, ensure_ascii=False))}::jsonb
where not exists (select 1 from public.products p where p.org_id = '{ORG}'
  and (p.sku = {q(it['sku'])} or p.id = {q(it['productId'])}::uuid));

insert into public.product_variants (
  org_id, sku, product_id, name, properties, price_cents, quantity, weight_grams, weight_source, active, currency
)
select '{ORG}', v.sku, p.id, v.name, v.props::jsonb, v.price, 20, v.grams, 'geometry_estimate', true, 'USD'
from (values
{VROWS}
) v(sku, name, props, price, grams)
join public.products p on p.org_id = '{ORG}' and p.sku = {q(it['sku'])} and p.etsy_listing_id is null
on conflict (org_id, sku) do update set
  product_id = excluded.product_id, name = excluded.name, properties = excluded.properties,
  price_cents = excluded.price_cents, quantity = excluded.quantity, weight_grams = excluded.weight_grams,
  weight_source = excluded.weight_source, active = excluded.active, updated_at = now();

insert into public.listing_images (org_id, product_id, url, source, alt, position)
select p.org_id, p.id, g.url, 'url', g.alt, g.pos
from (values
{GROWS}
) g(pos, url, alt)
join public.products p on p.org_id = '{ORG}' and p.sku = {q(it['sku'])} and p.etsy_listing_id is null
where not exists (select 1 from public.listing_images li where li.product_id = p.id and li.url = g.url);
"""
out = ROOT / "supabase/migrations/0201_leander_briar_ring.sql"
out.write_text(sql)
json.dump({"variantSeal": SEAL, "variants": 243, "descMd5": DESC_MD5, "tagSeal": TAG_SEAL, "gallerySeal": GAL_SEAL},
          open(HERE / "seal.json", "w"), indent=1)
print(out.relative_to(ROOT), out.stat().st_size, SEAL, DESC_MD5, TAG_SEAL, GAL_SEAL)
