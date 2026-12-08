"""Leander Open Diamond Ring: catalog (copy, 243 variants, prices, grams). 2026-12-07.

Run: python3 docs/artifact-studio/open-diamond-ring/catalog.py  -> catalog.json
Design: an open ring of round 1.2 mm solid gold wire; each open end finishes in a round bezel cup
with one 1.5 mm natural diamond, the two stones facing across the gap (owner brief: a Mejuri open
diamond ring as reference; nothing of theirs is reused, only the general form).
Grid (CLAUDE.md): Karat 10/14/18 x Metal Color Yellow/White/Rose x Ring Size US 3-16 full and half.
Price: the shop's ring rule (ring-cost-2026-11-24/plan.py):
  cost = fine gold x spot + 130 labour + 50 assembly + stones
  list = ceil((cost + 22.45) / (0.75 x (0.905 - 0.10)))   (25% sale floor, 10% of what the buyer pays left)
Grams: geometry (UNCALIBRATED_ASSUMPTION), no maker quote and no sample.
Stones: 2 natural round diamonds, 1.5 mm, about 0.015 ct each, 15 USD each plus 4 USD setting each
(UNCALIBRATED_ASSUMPTION; the maker quoted 4 USD per stone setting on 2026-11-04).
"""
import json, math, pathlib, re, uuid
from decimal import Decimal as D, ROUND_CEILING

HERE = pathlib.Path(__file__).parent
ROOT = HERE.parents[2]
ORG = "2c254edf-2119-4079-b09e-dc672e32c1f9"
NS = uuid.UUID("9d3c6a1e-41c2-4f5e-8b7a-2f0e6c9b1d47")
SKU = "BAS-ODR-R01"

SPOT = D("3774.64")              # gold-api.com 2026-12-07 20:13 UTC
OZT = D("31.1035")
LABOUR, ASSEMBLY = D(130), D(50)
STONES = D(2) * (D(15) + D(4))   # 2 x (diamond 15 + setting 4)
FIXED, FEE, SALE, MARGIN = D("22.45"), D("0.905"), D("0.75"), D("0.10")
PURITY = {"10K": D("0.417"), "14K": D("0.585"), "18K": D("0.750")}
DENS14 = 13.5                     # g/cm3, 14K (second-brain 2026-09-16)
DENSITY = {"10K": 0.892, "14K": 1.0, "18K": 1.137}
WIRE_MM, GAP_MM = 1.2, 3.0
BEZEL_MM3 = 2 * (math.pi * 1.2 ** 2 * 1.6 - math.pi * 0.75 ** 2 * 1.0)   # two cups, outer 2.4 mm, seat 1.5 mm
KARATS = ["10K", "14K", "18K"]
COLORS = [("Y", "Yellow Gold"), ("W", "White Gold"), ("R", "Rose Gold")]
SIZES = [3 + 0.5 * i for i in range(27)]


def grams(karat, size):
    inner = 11.63 + 0.8128 * size
    length = math.pi * (inner + WIRE_MM) - GAP_MM
    vol = math.pi * (WIRE_MM / 2) ** 2 * length + BEZEL_MM3
    return round(vol / 1000 * DENS14 * DENSITY[karat], 2)


def price(karat, g):
    cost = D(str(g)) * PURITY[karat] * SPOT / OZT + LABOUR + ASSEMBLY + STONES
    return int(((cost + FIXED) / (SALE * (FEE - MARGIN))).to_integral_value(ROUND_CEILING)), cost


def size_label(s):
    # the shop's existing Ring Size values (property 513) read "US 3.5", not "US 3 1/2"
    return f"US {int(s)}" if s == int(s) else f"US {s}"


NAME = "Open Diamond Ring"
TITLE = "Open Diamond Ring in 10K, 14K or 18K Solid Gold, Two Stone Bezel Stacker"
TAGS = ["open diamond ring", "two stone ring", "bezel diamond ring", "open ring", "dainty diamond ring",
        "stacking ring", "solid gold ring", "minimalist ring", "natural diamond ring", "14k gold ring",
        "10k gold ring", "18k gold ring", "toi et moi ring"]

LEAD = ("Open diamond ring in solid 10K, 14K or 18K gold, a fine round band that stops short of closing with one "
        "natural diamond at each end, in yellow, white or rose gold, made to order and shipped from New Jersey.")
STORY = ("Each end of the 1.2 mm band finishes in a polished bezel cup holding one small diamond, so the two stones "
         "face each other across a narrow gap on top of the finger. It is thin enough to wear every day, alone or "
         "stacked with plain bands.")
DETAILS = "\n".join([
    "DETAILS",
    "Metal: solid 10K, 14K or 18K gold, choose yellow, white or rose. White gold is not rhodium plated: a soft warm grey, warmer at 10K.",
    "Stones: two natural diamonds, round brilliant cut, about 1.5 mm each, about 0.03 ct in total, in solid gold bezels.",
    "Band: 1.2 mm round, polished; the ring is made to your size and is not meant to be bent open or closed.",
    "Sizes: any US size from 3 to 16, including half sizes.",
    "What arrives: one ring.",
])
SIZING = "\n".join([
    "SIZING",
    "Choose your US size in the menu. Half sizes are available. This is a slim band, so choose your usual size; "
    "message us before ordering if you are unsure of your size.",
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

BAN = ["lab grown", "lab-grown", "moissanite", "cz", "cubic", "vermeil", "filled", "luck", "protect",
       "mejuri", "adjustable", "visualization", "ai-", "—", "–", "â", "gift for her"]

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
assert re.search(r"\brings?\b", TITLE.lower())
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
    "description": DESCRIPTION, "dims": "1.2 mm round wire, two 1.5 mm natural diamonds in bezels",
    "variationAxes": ["Karat", "Metal Color", "Ring Size"], "variants": variants,
    "grams14Ref": ref["grams"], "refPriceCents": ref["price_cents"], "makerCost14KRefUsd": ref["makerCostUsd"],
}
json.dump({"org": ORG, "source": "leander-open-diamond-v1", "pricingBasis": {
    "spotUsdOzt": float(SPOT), "spotSource": "gold-api.com 2026-12-07T20:13Z",
    "rule": "list = ceil((cost + 22.45) / (0.75 x 0.805)); cost = fine gold x spot + 130 labour + 50 assembly + stones",
    "estimated": ["grams from wire geometry (UNCALIBRATED_ASSUMPTION)",
                  "2 natural diamonds 15 USD each + 4 USD setting each (UNCALIBRATED_ASSUMPTION)"]},
    "items": [item]}, open(HERE / "catalog.json", "w"), indent=1, ensure_ascii=False)
by = {k: [v["price_cents"] // 100 for v in variants if v["properties"]["Karat"] == k and v["properties"]["Metal Color"] == "Yellow Gold"] for k in KARATS}
print("243 variants; US7 14K", ref["grams"], "g", ref["price_cents"] // 100, "USD; ranges", {k: (min(x), max(x)) for k, x in by.items()})
