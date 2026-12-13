"""Alura create_my_listing payload for one listing. Usage: python3 payload.py S07 [--no-media] > /path/payload.json
Settings copied from the live Leander silver listings (read 2026-12-13 via Alura): section Silver 61154655,
shipping profile 315603072096, return policy 1514623111550, processing profile 1516269491381 (made to order, 3-5 days).
"""
import json, os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
PP = "1516269491381"


def alt(l, slot):
    base = l["title"].split(",")[0]
    d = {"01 hero": f"{base} in 925 sterling silver on black slate", "02 worn": f"Man wearing the {base.lower()}",
            "03 everyday": f"{base} worn with a linen shirt", "04 plinth": f"{base} shown on a stone plinth",
            "05 scale": f"{base} across a hand for scale", "06 macro": f"Close up of the {base.lower()} links",
            "07 still life": f"{base} on a stone slab", "08 gift box": f"{base} in its gift box",
            "09 clasp": f"Clasp of the {base.lower()} stamped 925", "10 editorial": f"{base} worn with a tailored jacket"}
    return next(v for k, v in d.items() if k[:2] == slot[:2])


def payload(lid, media=True):
    l = next(x for x in json.load(open(os.path.join(HERE, "listings.json"))) if x["id"] == lid)
    prods = [dict(sku=v["sku"],
                  property_values=[dict(property_id="513", property_name="Width", values=[f"{v['width_mm']} mm"]),
                                   dict(property_id="514", property_name="Length", values=[f"{v['length_in']} in"])],
                  offerings=[dict(price=f"{v['list_usd']}.00", quantity=20, is_enabled=True, processing_profile_id=PP)])
             for v in l["variants"]]
    rh = "Rhodium Plated" in l["title"]
    p = dict(op="create", shop_id="68033014", state="draft", type="physical", request_id=f"slv-r2-{lid}-20261213",
             title=l["title"], description=l["description"], tags=l["tags"],
             materials=["925 sterling silver"] + (["rhodium plating"] if rh else []),
             category_id=str(l["taxonomy_id"]), who_made="i_did", when_made="made_to_order", is_supply=False,
             section_id="61154655", shipping_profile_id="315603072096", return_policy_id="1514623111550",
             processing_profile_id=PP, price=f"{min(v['list_usd'] for v in l['variants'])}.00", quantity=20,
             dimensions=dict(length=7, width=5, height=1, unit="in", weight=4, weight_unit="oz"),
             inventory=dict(products=prods, price_on_property=["513", "514"], quantity_on_property=[],
                            sku_on_property=["513", "514"]))
    if media:
        job = json.load(open(os.path.join(HERE, "media", lid, "job.json")))
        skip = {x[:2] for x in job.get("exclude_slots", [])}
        frames = sorted((f for f in job["frames"] if f["slot"][:2] not in skip), key=lambda f: f["slot"])
        p["images"] = [dict(url=f["public_url"], alt_text=alt(l, f["slot"])) for f in frames]
        if job.get("video", {}).get("public_url") and not job["video"].get("exclude"):
            p["videos"] = [dict(url=job["video"]["public_url"])]
    return p


if __name__ == "__main__":
    print(json.dumps(payload(sys.argv[1], "--no-media" not in sys.argv)))
