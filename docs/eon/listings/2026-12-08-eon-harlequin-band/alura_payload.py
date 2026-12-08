"""catalog.json + images/media.json -> alura-create.json (Alura create_my_listing arguments, draft only).

Run: python3 -I docs/eon/listings/2026-12-08-eon-harlequin-band/alura_payload.py
Contract (CLAUDE.md 2026-12-07, EON-GKS7 draft): two variation properties at most, so Metal (custom 514, karat and
colour) x Ring Size (custom 513); price and SKU on both properties; every offering carries the processing profile;
images and the video as public https URLs (Higgsfield storage, bytes checked equal to the repo files).
"""
import hashlib
import json
import pathlib
import uuid

HERE = pathlib.Path(__file__).resolve().parent
cat = json.load(open(HERE / "catalog.json"))
media = json.load(open(HERE / "images" / "media.json"))
it = cat["items"][0]
e = cat["etsy"]
by_file = {m["file"]: m for m in media}
assert all(m["liveMatch"] for m in media) and len(media) == 13

images = []
for g in it["gallery"]:
    m = by_file[g["file"]]
    images.append({"url": m["url"], "alt_text": g["alt"]})
video = by_file["eon-harlequin-band.mp4"]["url"]

products = []
for v in it["variants"]:
    products.append({
        "sku": v["sku"],
        "property_values": [
            {"property_id": "514", "property_name": "Metal", "values": [v["metal"]]},
            {"property_id": "513", "property_name": "Ring Size", "values": [v["properties"]["Ring Size"]]},
        ],
        "offerings": [{"price": v["price_cents"] // 100, "quantity": e["quantityPerVariant"], "is_enabled": True,
                       "processing_profile_id": e["processingProfileId"]}],
    })
assert len(products) == 225 and all(p["offerings"][0]["price"] * 100 == v["price_cents"] for p, v in zip(products, it["variants"]))

attributes = {"set": [{"property_id": a["property_id"], "values": a["values"]} for a in it["attributes"]]}
args = {
    "op": "create", "shop_id": e["shopId"], "state": "draft",
    "request_id": str(uuid.uuid5(uuid.NAMESPACE_URL, "eon-harlequin-hq6/alura-create/v1")),
    "title": it["title"], "description": it["description"], "tags": it["tags"], "materials": it["materials"],
    "category_id": e["categoryId"], "section_id": e["sectionId"], "who_made": e["whoMade"], "when_made": e["whenMade"],
    "is_supply": False, "type": "physical", "shipping_profile_id": e["shippingProfileId"],
    "return_policy_id": e["returnPolicyId"], "processing_profile_id": e["processingProfileId"],
    "price": min(p["offerings"][0]["price"] for p in products), "quantity": e["quantityPerVariant"],
    "dimensions": e["dimensions"], "images": images[:10], "videos": [{"url": video}],
    "inventory": {"products": products, "price_on_property": ["514", "513"], "sku_on_property": ["514", "513"],
                  "quantity_on_property": [], "processing_profile_on_property": []},
    "attributes": attributes, "personalization": it["personalization"],
}
assert len(images) == 12   # create takes at most 10 images (Alura 400, 2026-12-08): the two cards follow in the
cards = images[10:]        # update_my_listing call that also fixes the order (Alura uploads in parallel)
(HERE / "alura-cards.json").write_text(json.dumps(cards, ensure_ascii=False, indent=1))
full = json.dumps(args, ensure_ascii=False, separators=(",", ":"))
(HERE / "alura-create.json").write_text(json.dumps(args, ensure_ascii=False, indent=1))
sample = dict(args, dry_run=True, inventory=dict(args["inventory"], products=products[:2]))
sample.pop("request_id")
(HERE / "alura-dryrun-sample.json").write_text(json.dumps(sample, ensure_ascii=False, separators=(",", ":")))
inv = json.dumps(args["inventory"], ensure_ascii=False, separators=(",", ":"))
print("payload bytes", len(full.encode()), "inventory bytes", len(inv.encode()), "sha256", hashlib.sha256(full.encode()).hexdigest()[:16])
print("request_id", args["request_id"], "| images", len(images), "| price from", args["price"])
