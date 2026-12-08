"""Leander Briar Ring: catalog (copy, 243 variants, prices, grams). 2026-12-08.

Run: python3 docs/artifact-studio/dal-spiral/catalog.py  -> catalog.json
Design: a thin flat polished gold band, about 1.6 mm wide, with short angular spurs that break out of
both edges at irregular intervals, like a bare branch or a briar stem; smooth inside. Owner brief: a
Turkish shop's "Dal Spiral" ring as form reference (ref/); nothing of theirs is reused.
Sizes: the reference sells Turkish sizes 5-20 (TR size = inner circumference in mm minus 40, so
TR 5-20 = 45-60 mm = about US 3 to US 9.5). The US shop uses its standard grid instead.
Grid (CLAUDE.md): Karat 10/14/18 x Metal Color Yellow/White/Rose x Ring Size US 3-16 full and half.
Price: the shop's ring rule (ring-cost-2026-11-24/plan.py):
  cost = fine gold x spot + 130 labour + 50 assembly
  list = ceil((cost + 22.45) / (0.75 x (0.905 - 0.10)))   (25% sale floor, 10% of what the buyer pays left)
Grams: the reference lists 1.57 g in 14K (product tag), size not stated. Geometry: a 1.1 mm wall with an
effective width of 1.9 mm (1.6 mm band plus the spurs) gives 1.56 g at US 6, so the model is
anchored to the reference weight (UNCALIBRATED_ASSUMPTION for every other size; no maker quote).
"""
import json, math, pathlib, re, uuid
from decimal import Decimal as D, ROUND_CEILING

HERE = pathlib.Path(__file__).parent
ROOT = HERE.parents[2]
ORG = "2c254edf-2119-4079-b09e-dc672e32c1f9"
NS = uuid.UUID("9d3c6a1e-41c2-4f5e-8b7a-2f0e6c9b1d47")
SKU = "BAS-BRR-R01"

SPOT = D("3774.64")              # gold-api.com 2026-12-07 20:13 UTC (same basis as BAS-ODR-R01)
OZT = D("31.1035")
LABOUR, ASSEMBLY = D(130), D(50)
FIXED, FEE, SALE, MARGIN = D("22.45"), D("0.905"), D("0.75"), D("0.10")
PURITY = {"10K": D("0.417"), "14K": D("0.585"), "18K": D("0.750")}
DENS14 = 13.5
DENSITY = {"10K": 0.892, "14K": 1.0, "18K": 1.137}
EFF_W, WALL = 1.9, 1.1
KARATS = ["10K", "14K", "18K"]
COLORS = [("Y", "Yellow Gold"), ("W", "White Gold"), ("R", "Rose Gold")]
SIZES = [3 + 0.5 * i for i in range(27)]


def grams(karat, size):
    inner = 11.63 + 0.8128 * size
    vol = math.pi * (inner + WALL) * EFF_W * WALL
    return round(vol / 1000 * DENS14 * DENSITY[karat], 2)


def price(karat, g):
    cost = D(str(g)) * PURITY[karat] * SPOT / OZT + LABOUR + ASSEMBLY
    return int(((cost + FIXED) / (SALE * (FEE - MARGIN))).to_integral_value(ROUND_CEILING)), cost


def size_label(s):
    return f"US {int(s)}" if s == int(s) else f"US {s}"


NAME = "Briar Ring"
TITLE = "Briar Ring in 10K, 14K or 18K Solid Gold, Thin Branch Stacking Band"
TAGS = ["branch ring", "twig ring", "briar ring", "thorn ring", "nature ring", "stacking ring",
        "solid gold ring", "dainty gold ring", "botanical ring", "14k gold ring", "10k gold ring",
        "18k gold ring", "organic gold ring"]

LEAD = ("Briar ring in solid 10K, 14K or 18K gold, a thin polished band with short angular spurs breaking out of "
        "both edges like a bare branch, in yellow, white or rose gold, made to order and shipped from New Jersey.")
STORY = ("The spurs sit at uneven intervals, the way they grow on a real stem, so the ring reads as a quiet line on "
         "the finger and only shows its branch shape up close. It is slim enough to wear every day and to stack "
         "with plain bands.")
DETAILS = "\n".join([
    "DETAILS",
    "Metal: solid 10K, 14K or 18K gold, choose yellow, white or rose. White gold is not rhodium plated: a soft warm grey, warmer at 10K.",
    "Band: about 1.6 mm wide and 1.1 mm thick, flat and polished, with short angular spurs on both edges; smooth on the inside.",
    "Stones: none.",
    "Sizes: any US size from 3 to 16, including half sizes.",
    "What arrives: one ring.",
])
SIZING = "\n".join([
    "SIZING",
    "Choose your US size in the menu. Half sizes are available. This is a slim band, so most people order their usual "
    "size; message us before ordering if you are unsure of your size.",
])
MADE = "\n".join([
    "MADE TO ORDER",
    "Each piece is made to order in 3 to 5 business days and ships free within the United States from New Jersey. "
    "Add a gift message at checkout and it ships with the piece.",
])
RETURNS = "RETURNS\nReturns and exchanges are accepted within 30 days, as described in the shop policies."
CARE = ("CARE\nWipe the gold with a soft cloth, remove the piece before swimming, showering and heavy work, and store "
        "it flat, apart from other jewelry.")
DESCRIPTION = "\n\n".join([LEAD, STORY, DETAILS, SIZING, MADE, RETURNS, CARE])

BAN = ["lab grown", "lab-grown", "moissanite", "diamond", "cz", "cubic", "vermeil", "filled", "plated gold",
       "luck", "protect", "reis", "adjustable", "visualization", "ai-", "—", "–", "â", "gift for her"]

variants = []
for k in KARATS:
    for cc, cn in COLORS:
        for s in SIZES:
            g = grams(k, s)
            p, cost = price(k, g)
            sz = str(int(s)) if s == int(s) else f"{int(s)}_5"
            variants.append({
                "sku": f"{SKU}-{k}{cc}-US{sz}",
                "properties": {"Karat": k, "Metal Color": cn, "Ring Size": size_label(s)},
                "price_cents": p * 100, "grams": g, "makerCostUsd": float(round(cost, 2)),
            })

assert len(variants) == 243 and len({v["sku"] for v in variants}) == 243
assert all(len(v["sku"]) <= 32 for v in variants)
for v in variants:
    paid = D(v["price_cents"]) / 100 * SALE
    assert paid * FEE - FIXED - D(str(v["makerCostUsd"])) > 0, v["sku"]
ref = next(v for v in variants if v["sku"] == f"{SKU}-14KY-US7")
assert len(TITLE) <= 140 and len(TITLE.split()) < 15
assert len(TAGS) == 13 and len(set(TAGS)) == 13
for t in TAGS:
    assert len(t) <= 20 and re.fullmatch(r"[a-z0-9 ]+", t), t
for where, text in [("title", TITLE), ("desc", DESCRIPTION), ("tags", " ".join(TAGS))]:
    for b in BAN:
        assert not re.search(r"\b" + re.escape(b), text.lower()), (where, b)
assert '"stacking_ring"' in (ROOT / "lib/etsy/listing-protocol.ts").read_text(encoding="utf-8")

item = {
    "id": "R01", "productId": str(uuid.uuid5(NS, SKU)), "sku": SKU, "productType": "ring",
    "listingProtocol": "stacking_ring", "name": NAME, "title": TITLE, "tags": TAGS,
    "description": DESCRIPTION, "dims": "1.6 x 1.1 mm flat band with angular spurs on both edges",
    "variationAxes": ["Karat", "Metal Color", "Ring Size"], "variants": variants,
    "grams14Ref": ref["grams"], "refPriceCents": ref["price_cents"], "makerCost14KRefUsd": ref["makerCostUsd"],
}
json.dump({"org": ORG, "source": "leander-briar-ring-v1", "pricingBasis": {
    "spotUsdOzt": float(SPOT), "spotSource": "gold-api.com 2026-12-07T20:13Z",
    "rule": "list = ceil((cost + 22.45) / (0.75 x 0.805)); cost = fine gold x spot + 130 labour + 50 assembly",
    "estimated": ["grams from band geometry anchored to the reference weight 1.57 g 14K (UNCALIBRATED_ASSUMPTION)"]},
    "items": [item]}, open(HERE / "catalog.json", "w"), indent=1, ensure_ascii=False)
by = {k: [v["price_cents"] // 100 for v in variants if v["properties"]["Karat"] == k and v["properties"]["Metal Color"] == "Yellow Gold"] for k in KARATS}
print("243 variants; US7 14K", ref["grams"], "g", ref["price_cents"] // 100, "USD; ranges", {k: (min(x), max(x)) for k, x in by.items()})
