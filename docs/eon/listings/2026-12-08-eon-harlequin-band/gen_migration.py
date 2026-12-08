"""catalog.json -> supabase/migrations/0203_eon_harlequin_band.sql (+ apply_0203_compact.sql, seal.json).

Panel draft only (products.status='draft', etsy_listing_id null); nothing is written to Etsy.
Shape of docs/artifact-studio/zigi-zaga/gen_migration.py: one product, 225 variants, 12 gallery rows from
public/eon/harlequin-hq6/01..12.jpg (served after the PR's prod deploy), every value sealed (md5).
The compact file builds the same rows from the axes (75 karat x size rows x 3 colours) so it can be sent over MCP
without hand-copying 225 rows; both files must give the same seals.
Run: python3 -I docs/eon/listings/2026-12-08-eon-harlequin-band/gen_migration.py
"""
import hashlib
import json
import pathlib
from decimal import Decimal

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[3]
cat = json.load(open(HERE / "catalog.json"))
ORG = cat["org"]
it = cat["items"][0]
etsy = cat["etsy"]
PKG = "2026-12-08-eon-harlequin-band"
BASE = "https://amuletta.artifactstudio.info/eon/harlequin-hq6"
SERVED = ROOT / "public/eon/harlequin-hq6"
WSRC = "catalog_harlequin_1_5mm"
N_IMG = len(it["gallery"])


def q(s):
    assert "$hq$" not in s
    return "$hq$" + s + "$hq$"


def g3(g):
    return f"{Decimal(str(g)):.3f}"


files = sorted(p.name for p in SERVED.glob("[0-9][0-9].jpg"))
assert files == [f"{k:02d}.jpg" for k in range(1, N_IMG + 1)], files
for k, g in enumerate(it["gallery"], 1):
    a = (HERE / "images" / g["file"]).read_bytes()
    assert (SERVED / f"{k:02d}.jpg").read_bytes() == a, g["file"]
gal = [(pos, f"{BASE}/{pos + 1:02d}.jpg", g["alt"]) for pos, g in enumerate(it["gallery"])]

V = sorted(it["variants"], key=lambda v: v["sku"].encode())
SEAL = hashlib.md5("\n".join("|".join([v["sku"], v["properties"]["Karat"], v["properties"]["Metal Color"],
                                       v["properties"]["Ring Size"], str(v["price_cents"]), g3(v["grams"])])
                             for v in V).encode()).hexdigest()
DESC_MD5 = hashlib.md5(it["description"].encode()).hexdigest()
TAG_SEAL = hashlib.md5((it["sku"] + "|" + ",".join(it["tags"])).encode()).hexdigest()
GAL_SEAL = hashlib.md5("\n".join(sorted((f"{it['sku']}|{p}|{u}|{a}" for p, u, a in gal),
                                        key=lambda s: s.encode())).encode()).hexdigest()

basis = cat["pricingBasis"]
meta = {
    "productType": "ring", "listingProtocol": it["listingProtocol"], "protocolVersion": "etsy-listing-v1",
    "offersPersonalization": True, "modelId": it["id"], "name": it["name"], "collection": "Harlequin",
    "stones": "none", "dims": it["dims"], "variationAxes": it["variationAxes"],
    "etsy": {"categoryId": etsy["categoryId"], "sectionId": etsy["sectionId"], "shippingProfileId": etsy["shippingProfileId"],
             "returnPolicyId": etsy["returnPolicyId"], "processingProfileId": etsy["processingProfileId"],
             "grid": "Alura: Metal (514, karat and colour, 9 values) x Ring Size (513, 25 values); same SKUs and prices as the panel"},
    "sourcePackage": PKG, "sourcePackagePath": f"docs/eon/listings/{PKG}",
    "generatorScript": f"docs/eon/listings/{PKG}/gen_migration.py",
    "sourceReferenceUrl": "https://www.tdnstores.com/rings/designer-wedding-rings/muse-6mm-wide-diamond-pattern-wedding-ring",
    "sourceReference": "Owner 2026-12-08: 'now start with new listing' + the TDN Stores link (TL282008), form only; 'create visuals and a video for etsy listing like leander listings'.",
    "grams14Ref": it["grams14Ref"], "refPriceCents": it["refPriceCents"], "weightSource": WSRC,
    "video": f"docs/eon/listings/{PKG}/video/eon-harlequin-band.mp4",
    "pricing": {"goldSpotUsdPerOzt": basis["spotUsdOzt"], "goldQuoteSource": basis["spotSource"],
                "status": "ESTIMATE_WILLOW_RULE_A", "rule": basis["rule"], "estimated": basis["estimated"],
                "approval": "Owner 2026-12-08: price A (sibling price)"},
    "approval": {"blockers": [
        "ESTIMATED PRICE: no maker quote for the harlequin pattern (cut lines + frosted ground); grams from the 1.5 mm table, labour as Willow.",
        "Maker to confirm that 1.5 mm holds the recessed centre field.",
        "Images and video are generated from a reference form; Etsy needs at least one unedited real photo of a made piece before the listing goes live (playbook 04).",
    ], "etsyDraftCreationAuthorized": True, "livePublicationAuthorized": False,
        "authority": "Owner 2026-12-08: one 6 mm listing (225 variants, Metal x Ring Size), price A, hero first then the 9 frames and the video ('Looks good, continue')."},
    "variantSeal": SEAL,
}

HEAD = f"""-- 0203_eon_harlequin_band.sql
-- EON: Harlequin Wedding Band (EON-HQ6), 1 listing, 225 variants (Karat x Metal Color x Ring Size on the panel;
-- Etsy via Alura: Metal x Ring Size), 12 images. Panel draft only; this migration does not write to Etsy.
-- Source package: docs/eon/listings/{PKG}/ (catalog.py). Generator: gen_migration.py. DO NOT EDIT BY HAND.
-- Idempotent: product inserts only when neither sku nor id exists; variants upsert on (org_id, sku);
-- images insert only under a product still unpublished (etsy_listing_id is null).
-- Seals (run after apply):
--   variants: 225 / {SEAL}   (md5 of sku|Karat|Metal Color|Ring Size|price_cents|to_char(grams,'FM990.000'), order by sku collate "C")
--   md5(description) = {DESC_MD5}
--   md5(sku||'|'||array_to_string(tags, ',')) = {TAG_SEAL}
--   gallery: {N_IMG} / {GAL_SEAL}
"""

PRODUCT = f"""insert into public.products (
  id, org_id, sku, title, description, tags, materials, status, currency,
  price_cents, quantity, has_variations, image_url, num_images, product_type, listing_metadata
)
select {q(it['productId'])}::uuid, '{ORG}', {q(it['sku'])}, {q(it['title'])}, {q(it['description'])},
  ARRAY[{",".join(q(t) for t in it['tags'])}]::text[], ARRAY[{",".join(q(m) for m in it['materials'])}]::text[], 'draft', 'USD',
  {min(v['price_cents'] for v in V)}, 20, true, '{BASE}/01.jpg', {N_IMG}, 'ring',
  {q(json.dumps(meta, ensure_ascii=False))}::jsonb
where not exists (select 1 from public.products p where p.org_id = '{ORG}'
  and (p.sku = {q(it['sku'])} or p.id = {q(it['productId'])}::uuid));
"""

UPSERT = """on conflict (org_id, sku) do update set
  product_id = excluded.product_id, name = excluded.name, properties = excluded.properties,
  price_cents = excluded.price_cents, quantity = excluded.quantity, weight_grams = excluded.weight_grams,
  weight_source = excluded.weight_source, active = excluded.active, updated_at = now();
"""
JOIN = f"join public.products p on p.org_id = '{ORG}' and p.sku = {q(it['sku'])} and p.etsy_listing_id is null"

GROWS = ",\n".join(f"  ({p}, {q(u)}, {q(a)})" for p, u, a in gal)
IMAGES = f"""insert into public.listing_images (org_id, product_id, url, source, alt, position)
select p.org_id, p.id, g.url, 'url', g.alt, g.pos
from (values
{GROWS}
) g(pos, url, alt)
{JOIN}
where not exists (select 1 from public.listing_images li where li.product_id = p.id and li.url = g.url);
"""


def vname(v):
    pr = v["properties"]
    return f"{it['name']}: {pr['Karat']} {pr['Metal Color']}, {pr['Ring Size']}"


VROWS = ",\n".join(f"  ({q(v['sku'])}, {q(vname(v))}, {q(json.dumps(v['properties']))}, {v['price_cents']}, {g3(v['grams'])})"
                   for v in it["variants"])
VARIANTS_FULL = f"""insert into public.product_variants (
  org_id, sku, product_id, name, properties, price_cents, quantity, weight_grams, weight_source, active, currency
)
select '{ORG}', v.sku, p.id, v.name, v.props::jsonb, v.price, 20, v.grams, '{WSRC}', true, 'USD'
from (values
{VROWS}
) v(sku, name, props, price, grams)
{JOIN}
{UPSERT}"""

# compact: 75 karat x size rows, colours crossed in SQL
ks = {}
for v in it["variants"]:
    pr = v["properties"]
    key = (pr["Karat"], pr["Ring Size"])
    val = (v["price_cents"], g3(v["grams"]))
    assert ks.setdefault(key, val) == val, key          # colours share karat price and grams
assert len(ks) == 75
KROWS = ",\n".join(f"  ('{k}', '{s}', {p}, {g})" for (k, s), (p, g) in ks.items())
VARIANTS_COMPACT = f"""insert into public.product_variants (
  org_id, sku, product_id, name, properties, price_cents, quantity, weight_grams, weight_source, active, currency
)
select '{ORG}', '{it['sku']}-' || t.karat || c.code || '-US' || replace(substr(t.size, 4), '.5', '_5'), p.id,
  '{it['name']}: ' || t.karat || ' ' || c.color || ', ' || t.size,
  jsonb_build_object('Karat', t.karat, 'Metal Color', c.color, 'Ring Size', t.size),
  t.price, 20, t.grams, '{WSRC}', true, 'USD'
from (values
{KROWS}
) t(karat, size, price, grams)
cross join (values ('Y', 'Yellow Gold'), ('W', 'White Gold'), ('R', 'Rose Gold')) c(code, color)
{JOIN}
{UPSERT}"""

SEALQ = f"""-- seals
select count(*) as n, md5(string_agg(sku||'|'||(properties->>'Karat')||'|'||(properties->>'Metal Color')||'|'||(properties->>'Ring Size')
  ||'|'||price_cents||'|'||to_char(weight_grams,'FM990.000'), E'\\n' order by sku collate "C")) as variant_seal
from public.product_variants where org_id = '{ORG}' and sku like '{it['sku']}-%';
"""

full = HEAD + "\n" + PRODUCT + "\n" + VARIANTS_FULL + "\n" + IMAGES
compact = HEAD.replace("0203_eon_harlequin_band.sql", "apply_0203_compact.sql (same rows as 0203, built from the axes)") \
    + "\n" + PRODUCT + "\n" + VARIANTS_COMPACT + "\n" + IMAGES
out = ROOT / "supabase/migrations/0203_eon_harlequin_band.sql"
out.write_text(full)
(HERE / "apply_0203_compact.sql").write_text(compact)
(HERE / "seal_query.sql").write_text(SEALQ)
json.dump({"variantSeal": SEAL, "variants": len(V), "descMd5": DESC_MD5, "tagSeal": TAG_SEAL, "gallerySeal": GAL_SEAL,
           "images": N_IMG, "fullBytes": len(full.encode()), "compactBytes": len(compact.encode())},
          open(HERE / "seal.json", "w"), indent=1)
print(out.relative_to(ROOT), len(full.encode()), "| compact", len(compact.encode()))
print("variant", SEAL, "desc", DESC_MD5, "tags", TAG_SEAL, "gallery", GAL_SEAL)
