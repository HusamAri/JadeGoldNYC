"""EON Harlequin band: catalog (copy, 225 variants, prices, grams, alt texts). 2026-12-08.

Run: python3 -I docs/eon/listings/2026-12-08-eon-harlequin-band/catalog.py  -> catalog.json
Design (README): 6 x 1.5 mm flat band, polished comfort-fit inside; a narrow mirror-polished rail with a small step
on each edge, a fine groove, and a recessed centre field carrying one row of polished rhombuses (squares on point,
touching point to point) on a frosted ground. No stones. Form from the TDN TL282008 renders; nothing of theirs reused.
Grid (owner 2026-12-08, Alura limit of two variation properties): Metal (Karat x Metal Color, 9 values) x Ring Size
(US 4 to 16, whole and half) = 225 variants. The panel keeps Karat, Metal Color and Ring Size; Etsy gets Metal and
Ring Size (custom properties 514 and 513), same SKUs and prices.
Price: rule A, the Willow formula at today's spot (price_model.py, owner choice 2026-12-08); the three colours share
their karat's price. Grams: the engine's 1.5 mm table, 6 mm column, half sizes interpolated (no maker quote).
"""
import json
import pathlib
import re
import sys
import uuid

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[3]
sys.path.insert(0, str(HERE))
import price_model as pm  # noqa: E402

ORG = "9d0336c0-8772-456d-a80c-a5f2cfe7bbd0"          # EON
SHOP = "61324215"                                       # EONFineJewelry
NS = uuid.UUID("5b0f6a52-8d1c-4b7e-9e43-6f2a1c7d9e10")
SKU = "EON-HQ6"
NAME = "Harlequin Wedding Band"
COLORS = [("Y", "Yellow Gold"), ("W", "White Gold"), ("R", "Rose Gold")]

TITLE = "Harlequin Pattern Gold Wedding Band, 6mm, Solid 10K 14K 18K, Yellow White Rose"
TAGS = ["mens wedding band", "gold wedding band", "harlequin ring", "geometric band", "patterned gold band",
        "6mm wedding band", "10k gold band", "14k gold band", "18k gold band", "white gold band",
        "rose gold band", "comfort fit band", "engraved ring"]
MATERIALS = [f"Solid {k} {c.lower()}" for k in pm.KARATS for _, c in COLORS]

LEAD = ("Harlequin wedding band in solid 10K, 14K or 18K gold, in yellow, white or rose gold: a 6mm band with one "
        "row of polished rhombus shapes cut all the way around it on a finely frosted ground. Made to order in your "
        "size, with optional inside engraving.")
DETAILS = "\n".join([
    "THE DETAILS",
    "Metal: solid 10K, 14K or 18K gold, in yellow, white or rose. Solid gold throughout, never gold plated or gold filled.",
    "Pattern: one continuous row of rhombus shapes, squares turned on point and touching point to point, outlined by fine cut lines; the rhombuses are polished and the small triangles between them are frosted.",
    "Edges: a narrow mirror-polished rail along each edge with a small polished step, set off from the pattern by a fine groove.",
    "Fit: polished comfort-fit interior.",
    "Width: 6mm.",
    "Thickness: 1.5mm.",
    "Sizes: US 4 through 16, whole and half sizes.",
    "Stones: none. The pattern is cut into the gold.",
])
STORY = ("The polished rhombuses catch the light one after another as the hand moves, while the frosted ground between "
         "them stays soft, so the pattern reads clearly from across a table and stays quiet up close.")
SIZE = "\n".join([
    "METAL AND SIZE",
    "Choose Metal (10K, 14K or 18K in yellow, white or rose gold) and Ring Size, US 4 through 16, including half "
    "sizes. A 6mm band can feel a little snugger than a narrow one, so message us before ordering if you are between "
    "sizes.",
])
ENGRAVING = "\n".join([
    "INSIDE ENGRAVING",
    "Inside band engraving: enter the exact text, up to 30 characters including spaces. Leave blank for no engraving.",
    "Engraving Font: choose 1 | Prata, 2 | Cinzel, 3 | Cinzel Decorative or 4 | Great Vibes.",
])
MADE = "\n".join([
    "MADE TO ORDER",
    "Each band is made to order for the karat, color and size you select, with the polished rhombuses and the frosted "
    "ground finished by hand. The delivery date shown at checkout includes the making time. Shipping and return "
    "terms follow the shop policies shown at checkout.",
])
CARE = "\n".join([
    "CARE",
    "Clean with warm water, mild soap and a soft cloth. Avoid chlorine and abrasive compounds. Store the ring "
    "separately when it is not being worn.",
])
WHY = "\n".join([
    "WHY EON",
    "Harlequin repeats one simple shape around the band, bright against frosted, so a plain wedding band gains a "
    "steady rhythm without turning ornamental.",
])
DESCRIPTION = "\n\n".join([LEAD, DETAILS, STORY, SIZE, ENGRAVING, MADE, CARE, WHY])

PERSONALIZATION = [
    {"type": "text_input", "text": "Inside band engraving (optional)",
     "instructions": "Optional inside-band engraving, up to 30 characters. Select the numbered font below. Blank means no engraving.",
     "required": False, "max_characters": 30},
    {"type": "dropdown", "text": "Engraving Font", "required": False,
     "options": [{"label": "1| Prata"}, {"label": "2| Cinzel"}, {"label": "3| Cinzel Decorative"}, {"label": "4| Great Vibes"}]},
]  # copied from the owner's reference listing 4560186803 (Alura read 2026-12-08)

N = "Harlequin band"
GALLERY = [
    ("01-hero.jpg", f"The {N} in yellow gold standing on pale travertine beside an aqua glass block: a row of polished rhombus shapes on a frosted ground between polished rails, white jasmine at the left."),
    ("02-macro.jpg", f"Close view of the front of the yellow gold {N}: polished rhombuses touching point to point, frosted triangles between them, fine grooves and polished stepped rails."),
    ("03-pinch.jpg", f"A man's thumb and index finger hold the yellow gold {N} against a pale aqua wall, showing the row of rhombus shapes and the polished comfort-fit inside."),
    ("04-pad.jpg", f"The yellow gold {N} lying flat on a round butter-yellow pad on travertine, white jasmine and a green leaf at the corner, leaf shadows across the stone."),
    ("05-worn-book.jpg", f"The yellow gold {N} on the ring finger of a man's left hand resting on a cream book, white jasmine behind."),
    ("06-white.jpg", f"The {N} in white gold standing on a slab of aqua sea glass on travertine, an olive sprig behind and a pool of aqua light on the stone."),
    ("07-rose.jpg", f"The {N} in rose gold lying flat on a round dusty-rose pad on travertine, a mauve glass cube and white jasmine at the edges."),
    ("08-curtain-glass.jpg", f"A man's hand wearing the yellow gold {N} on the ring finger beside a ribbed glass and a sheer white curtain with leaf shadows."),
    ("09-prism.jpg", f"The yellow gold {N} standing on a travertine ledge beside a clear glass block that casts a small rainbow on the stone."),
    ("10-three-colours.jpg", "Three Harlequin bands side by side on travertine in yellow, white and rose gold, identical in design, white jasmine in front."),
    ("11-ring-size-card.jpg", "Ring size card on dark slate: a gold band beside a brass caliper, marked US 7, 17.3 mm."),
    ("12-inside-engraving-card.jpg", "Inside engraving card on dark slate: four numbered fonts, Prata, Cinzel, Cinzel Decorative and Great Vibes, beside a gold band engraved inside."),
]

ATTRIBUTES = [  # Etsy category 1247 Wedding Bands; values checked against get_etsy_reference (2026-12-08)
    {"property_id": "46803063641", "values": ["Wedding"]},                                   # Occasion
    {"property_id": "145330288530", "values": ["Unisex adults", "Men", "Women"]},            # Recipient
    {"property_id": "148789511893", "values": ["Yellow gold", "White gold", "Rose gold", "Gold"]},  # Material multi
    {"property_id": "570246213608", "values": ["Solid gold"]},                               # Gold solidity
    {"property_id": "570246213609", "values": ["10k", "14k", "18k"]},                        # Gold purity
    {"property_id": "105721677642", "values": ["Yellow"]},  # Band color: one value only (Alura dry run 2026-12-08); the hero metal
    {"property_id": "570246213531", "values": ["Straight"]},                                 # Shank type
    {"property_id": "168246862721", "values": ["Art deco"]},                                 # Style
    {"property_id": "99837394348", "values": ["No"]},                                        # Adjustable
    {"property_id": "164901868044", "values": ["No"]},                                       # Spinner
    {"property_id": "148789511775", "values": ["Yes"]},                                      # Can be personalized
]

BAN = ["diamond", "lab grown", "lab-grown", "moissanite", "cubic", "vermeil", "proposal", "concept", "visualiz",
       "ai-", "generated", "render", "tdn", "muse", "—", "–", "free shipping", "gift for", "perfect", "beautiful"]


def size_label(s):
    return f"US {int(s)}" if s == int(s) else f"US {s}"


def main():
    tab = pm.table()
    variants = []
    for k in pm.KARATS:
        for cc, cn in COLORS:
            for s in pm.SIZES:
                g = pm.grams(tab, k, s)
                price = pm.willow_list(k, g, pm.SPOT_LIVE)
                floor = pm.floor_list(pm.cyber_landed(k, g, pm.SPOT_STRESS))
                assert price >= floor, (k, s, price, floor)
                sz = str(int(s)) if s == int(s) else f"{int(s)}_5"
                variants.append({
                    "sku": f"{SKU}-{k}{cc}-US{sz}",
                    "properties": {"Karat": k, "Metal Color": cn, "Ring Size": size_label(s)},
                    "metal": f"{k} {cn}", "price_cents": price * 100, "grams": g, "floorList": floor,
                })
    assert len(variants) == 225 and len({v["sku"] for v in variants}) == 225
    assert all(len(v["sku"]) <= 32 for v in variants)
    words = TITLE.replace(",", " ").split()
    assert len(TITLE) <= 140 and len(words) < 15 and len({w.lower() for w in words}) == len(words), TITLE
    assert len(TAGS) == 13 and len(set(TAGS)) == 13
    for t in TAGS:
        assert len(t) <= 20 and re.fullmatch(r"[a-z0-9 ]+", t) and " " in t, t
    assert len(MATERIALS) == 9 and all(len(m) <= 45 for m in MATERIALS)
    assert len(GALLERY) == 12 and all(len(a) <= 250 for _, a in GALLERY)
    for where, text in [("title", TITLE), ("desc", DESCRIPTION), ("tags", " ".join(TAGS)),
                        ("alt", " ".join(a for _, a in GALLERY))]:
        for b in BAN:
            assert b not in text.lower(), (where, b)
    assert "No stones" not in DESCRIPTION and "Stones: none." in DESCRIPTION
    for f, _ in GALLERY:
        assert (HERE / "images" / f).is_file(), f
    by = {k: sorted({v["price_cents"] // 100 for v in variants if v["properties"]["Karat"] == k}) for k in pm.KARATS}
    ref = next(v for v in variants if v["sku"] == f"{SKU}-14KY-US9")
    item = {
        "id": "HQ6", "productId": str(uuid.uuid5(NS, SKU)), "sku": SKU, "productType": "ring",
        "listingProtocol": "wedding_band", "name": NAME, "title": TITLE, "tags": TAGS, "materials": MATERIALS,
        "description": DESCRIPTION, "dims": "6 x 1.5 mm flat band, polished stepped rails, recessed field with a row of polished rhombuses on a frosted ground, comfort fit",
        "variationAxes": {"panel": ["Karat", "Metal Color", "Ring Size"], "etsy": [["514", "Metal"], ["513", "Ring Size"]]},
        "variants": variants, "personalization": PERSONALIZATION, "attributes": ATTRIBUTES,
        "gallery": [{"file": f, "alt": a} for f, a in GALLERY],
        "video": "video/eon-harlequin-band.mp4",
        "grams14Ref": ref["grams"], "refPriceCents": ref["price_cents"],
    }
    etsy = {"shopId": SHOP, "categoryId": "1247", "categoryPath": "Jewelry > Rings > Wedding & Engagement > Wedding Bands",
            "sectionId": "59712574", "sectionTitle": "Textured Gold Bands", "shippingProfileId": "280617172615",
            "returnPolicyId": "1399239750589", "processingProfileId": "1402619742170",
            "processing": "made_to_order, 3 to 5 days (as EON-GKS7)", "whoMade": "i_did", "whenMade": "made_to_order",
            "quantityPerVariant": 20, "dimensions": {"length": 4, "width": 4, "height": 2, "unit": "in", "weight": 3, "weight_unit": "oz"},
            "source": "EON reference listing 4560186803 and the EON-GKS7 Alura draft (docs/eon/lab-grown/README.md)"}
    out = {"org": ORG, "source": "eon-harlequin-band-v1", "etsy": etsy, "pricingBasis": {
        "spotUsdOzt": pm.SPOT_LIVE, "spotSource": "gold-api.com 2026-12-08T18:31Z", "stressSpot": pm.SPOT_STRESS,
        "rule": "A: Willow formula ((g + 1) x spot / 31.1034768 x fineness x 1.08 + 130 + 8 + 22) x 2.05 / 0.75, up to USD 5; every variant >= the Cyber floor at the stress spot",
        "estimated": ["grams from the engine's 1.5 mm table, 6 mm column, half sizes interpolated (no maker quote)",
                      "labour as the Willow family (USD 130), not quoted for the harlequin pattern"]},
        "items": [item]}
    json.dump(out, open(HERE / "catalog.json", "w"), indent=1, ensure_ascii=False)
    print("225 variants; 14K Yellow US 9:", ref["grams"], "g", ref["price_cents"] // 100, "USD")
    print({k: (v[0], v[-1]) for k, v in by.items()}, "| title words", len(words), "chars", len(TITLE))


if __name__ == "__main__":
    main()
