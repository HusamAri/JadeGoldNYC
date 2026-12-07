"""Leander Meander Wire Ring: catalog (copy, 243 variants, prices, grams). 2026-12-07.

Run: python3 docs/artifact-studio/crossy-ring/catalog.py  -> catalog.json
Design: an openwork band made of one round polished gold wire (1.3 mm) that meanders from edge to
edge in soft rounded S curves all the way around, forming an open band about 7 mm wide. Owner brief:
a Turkish shop's "Crossy Ring" as form reference (ref/); nothing of theirs is reused.
Sizes: the reference sells Turkish sizes 5-20 (TR size = inner circumference in mm minus 40, so
TR 5-20 = 45-60 mm = about US 3 to US 9.5). The US shop uses its standard grid instead.
Grid (CLAUDE.md): Karat 10/14/18 x Metal Color Yellow/White/Rose x Ring Size US 3-16 full and half.
Price: the shop's ring rule (ring-cost-2026-11-24/plan.py):
  cost = fine gold x spot + 130 labour + 50 assembly
  list = ceil((cost + 22.45) / (0.75 x (0.905 - 0.10)))   (25% sale floor, 10% of what the buyer pays left)
Grams: geometry (UNCALIBRATED_ASSUMPTION): 1.3 mm round wire, sine path amplitude 2.85 mm, period
4.0 mm, so wire length = 3.09 x circumference. Cross-check: the reference prices this ring 1.31x its
zig zag ring; these grams are 1.30x the Stepped Bar Ring's. No maker quote and no sample.
"""
import json, math, pathlib, re, uuid
from decimal import Decimal as D, ROUND_CEILING

HERE = pathlib.Path(__file__).parent
ROOT = HERE.parents[2]
ORG = "2c254edf-2119-4079-b09e-dc672e32c1f9"
NS = uuid.UUID("9d3c6a1e-41c2-4f5e-8b7a-2f0e6c9b1d47")
SKU = "BAS-MWR-R01"

SPOT = D("3774.64")              # gold-api.com 2026-12-07 20:13 UTC (same basis as BAS-ODR-R01)
OZT = D("31.1035")
LABOUR, ASSEMBLY = D(130), D(50)
FIXED, FEE, SALE, MARGIN = D("22.45"), D("0.905"), D("0.75"), D("0.10")
PURITY = {"10K": D("0.417"), "14K": D("0.585"), "18K": D("0.750")}
DENS14 = 13.5
DENSITY = {"10K": 0.892, "14K": 1.0, "18K": 1.137}
WIRE, PATH = 1.3, 3.0898
KARATS = ["10K", "14K", "18K"]
COLORS = [("Y", "Yellow Gold"), ("W", "White Gold"), ("R", "Rose Gold")]
SIZES = [3 + 0.5 * i for i in range(27)]


def grams(karat, size):
    inner = 11.63 + 0.8128 * size
    vol = math.pi * (WIRE / 2) ** 2 * math.pi * (inner + WIRE) * PATH
    return round(vol / 1000 * DENS14 * DENSITY[karat], 2)


def price(karat, g):
    cost = D(str(g)) * PURITY[karat] * SPOT / OZT + LABOUR + ASSEMBLY
    return int(((cost + FIXED) / (SALE * (FEE - MARGIN))).to_integral_value(ROUND_CEILING)), cost


def size_label(s):
    return f"US {int(s)}" if s == int(s) else f"US {s}"


NAME = "Meander Wire Ring"
TITLE = "Meander Wire Ring in 10K, 14K or 18K Solid Gold, Open Wave Band"
TAGS = ["wave ring", "squiggle ring", "wire ring", "open wave band", "wavy gold ring", "statement ring",
        "solid gold ring", "openwork ring", "sculptural ring", "14k gold ring", "10k gold ring",
        "18k gold ring", "organic gold ring"]

LEAD = ("Meander wire ring in solid 10K, 14K or 18K gold, one round polished wire that curves from edge to edge "
        "all the way around to make an open wave band, in yellow, white or rose gold, made to order and shipped from New Jersey.")
STORY = ("The wire never breaks: it swings across the band in soft rounded curves, so the finger shows through every "
         "loop and the gold catches light along each bend. It is a ring with presence that still feels light, and it "
         "pairs well with a plain band beside it.")
DETAILS = "\n".join([
    "DETAILS",
    "Metal: solid 10K, 14K or 18K gold, choose yellow, white or rose. White gold is not rhodium plated: a soft warm grey, warmer at 10K.",
    "Band: one 1.3 mm round wire shaped into continuous curves, about 7 mm wide; open between the curves, smooth on the inside.",
    "Stones: none.",
    "Sizes: any US size from 3 to 16, including half sizes.",
    "What arrives: one ring.",
])
SIZING = "\n".join([
    "SIZING",
    "Choose your US size in the menu. Half sizes are available. At about 7 mm this is a wider band, so many people "
    "go up a quarter to a half size from a slim ring; message us before ordering if you are unsure of your size.",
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
    "description": DESCRIPTION, "dims": "1.3 mm round wire meandering across a 7 mm open band",
    "variationAxes": ["Karat", "Metal Color", "Ring Size"], "variants": variants,
    "grams14Ref": ref["grams"], "refPriceCents": ref["price_cents"], "makerCost14KRefUsd": ref["makerCostUsd"],
}
json.dump({"org": ORG, "source": "leander-meander-wire-v1", "pricingBasis": {
    "spotUsdOzt": float(SPOT), "spotSource": "gold-api.com 2026-12-07T20:13Z",
    "rule": "list = ceil((cost + 22.45) / (0.75 x 0.805)); cost = fine gold x spot + 130 labour + 50 assembly",
    "estimated": ["grams from wire geometry, 1.3 mm wire x 3.09 x circumference (UNCALIBRATED_ASSUMPTION)"]},
    "items": [item]}, open(HERE / "catalog.json", "w"), indent=1, ensure_ascii=False)
by = {k: [v["price_cents"] // 100 for v in variants if v["properties"]["Karat"] == k and v["properties"]["Metal Color"] == "Yellow Gold"] for k in KARATS}
print("243 variants; US7 14K", ref["grams"], "g", ref["price_cents"] // 100, "USD; ranges", {k: (min(x), max(x)) for k, x in by.items()})
