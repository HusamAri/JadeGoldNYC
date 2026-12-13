"""Leander silver chains, round 2 (S07..S24): nine burr 32 models from Shopify that Leander did not carry.

Run: python3 catalog.py   -> listings.json, prices.csv, prompts.md, listings.md
Source of widths, lengths, SKU stems and grams: shopify.json (Shopify variant weights, read 2026-12-13).
Price rule: the Leander silver rule of 2026-11-12 (../pricing.py), unchanged:
  list = ceil((5.00 x grams + 8.50 + 0.45) / (0.905 x 0.75))   breaks even at a 25% sale.
Image rule: docs/artifact-studio/brand/leander/VISUAL-LANGUAGE.md (silver: dark cool thumbnail, one colour
world per listing). Slot 09 (three gold colours) does not apply to silver; it is the clasp and 925 stamp.
"""
import json, math, re, os
from decimal import Decimal

HERE = os.path.dirname(os.path.abspath(__file__))
COST_G, FIXED, ETSY_FIXED, DENOM = Decimal("5.00"), Decimal("8.50"), Decimal("0.45"), Decimal("0.67875")
ETSY_FEE = Decimal("0.095")


def list_usd(g):
    return int(math.ceil((COST_G * g + FIXED + ETSY_FIXED) / DENOM))


# key: (name, search name, physical description for prompts, plain description for copy, metal, clasp, tags N, tags B)
MODELS = {
    "MCUB": dict(
        name="Miami Cuban", rhodium=True,
        shape=("a Miami Cuban chain: thick rounded oval curb links, each link twisted and pressed flat, packed so "
               "tightly that every link overlaps the next with no open gap, a dense heavy rope of polished links "
               "with soft rounded edges (not thin open curb links, not a Figaro pattern)"),
        copy=("Miami Cuban is the curb link pushed further: thicker rounded links set close together and pressed "
              "flat, so the chain lies heavy and moves like one piece."),
        clasp="Lobster clasp on 4 and 4.9 mm, box clasp with a double safety lock on 6 to 9.5 mm",
        clasp_img="a sterling silver lobster clasp with a small end cap stamped 925",
        hero_w={"N": "4.9", "B": "4.9"},  # lobster clasp widths; 6 mm and up use a box clasp
        tags_n=["miami cuban chain", "silver cuban chain", "mens silver chain", "cuban link necklace", "925 cuban chain",
                "thick silver chain", "rhodium cuban chain", "sterling cuban", "solid silver chain", "mens cuban necklace",
                "heavy silver chain", "cuban link chain", "silver chain men"],
        tags_b=["miami cuban links", "silver cuban links", "mens silver bracelet", "cuban link bracelet",
                "925 cuban bracelet", "thick silver links", "rhodium bracelet", "sterling cuban", "solid 925 bracelet",
                "mens chain bracelet", "heavy silver links", "mens wrist chain", "cuban bracelet men"]),
    "DCBD": dict(
        name="Diamond Cut Bead", rhodium=False,
        shape=("a diamond-cut ball chain: a single row of small round silver beads, every bead cut with many tiny "
               "flat mirror facets like a disco ball, beads joined by very short hidden connectors so they nearly "
               "touch (not smooth plain balls, not links)"),
        copy=("A ball chain with every bead cut flat on all sides, so it throws light from every angle without a "
              "single stone."),
        clasp="Spring ring or lobster clasp, depending on width",
        clasp_img="a small sterling silver lobster clasp with a flat end tag stamped 925",
        hero_w={"N": "2.8", "B": "2.8"},
        tags_n=["diamond cut chain", "silver ball chain", "bead chain necklace", "mens silver chain", "925 ball chain",
                "sparkle bead chain", "faceted bead chain", "sterling ball chain", "thin silver chain", "silver bead necklace",
                "layering chain", "pendant chain silver", "silver chain men"],
        tags_b=["ball chain silver", "silver bead chain", "diamond cut links", "mens silver bracelet",
                "925 bead bracelet", "faceted bead chain", "thin silver links", "sterling bracelet", "sparkle bracelet",
                "stacking bracelet", "dainty silver chain", "mens wrist chain", "silver ball chain"]),
    "BOXC": dict(
        name="Box", rhodium=False,
        shape=("a box chain: small square box-shaped links with flat polished faces and sharp edges, set edge to "
               "edge in one straight even line, square in cross-section (not round links, not a Franco chevron)"),
        copy=("Tight square links set edge to edge, so the chain holds its shape, lies clean and does not kink. "
              "Thin enough to carry a pendant, heavy enough to wear alone."),
        clasp="Lobster clasp",
        clasp_img="a sterling silver lobster clasp with two flat oval end tags stamped 925",
        hero_w={"N": "2.7", "B": "2.7"},
        tags_n=["silver box chain", "box chain necklace", "mens silver chain", "925 box chain", "sterling box chain",
                "pendant chain silver", "square link chain", "venetian chain", "thin silver chain", "solid silver chain",
                "layering chain", "mens box chain", "silver chain men"],
        tags_b=["box chain bracelet", "silver box bracelet", "mens silver bracelet", "925 silver bracelet",
                "sterling bracelet", "square link chain", "venetian bracelet", "thin silver links", "stacking bracelet",
                "mens chain bracelet", "solid 925 bracelet", "mens wrist chain", "minimal bracelet"]),
    "DBLK": dict(
        name="Double Link", rhodium=False,
        shape=("a double link curb chain: every link is a pair of two identical flat oval rings lying side by side, "
               "each pair hooked through the next pair, twisted to lie flat, with bright diamond-cut faces, so the "
               "chain reads as two parallel rows of interlocked ovals (not a single curb, not a rope)"),
        copy=("Two links where one would do: paired oval links, diamond cut and laid flat, so the chain sits close "
              "and catches the light along two rows."),
        clasp="Lobster clasp",
        clasp_img="a sterling silver lobster clasp with two flat pointed end tags stamped 925",
        hero_w={"N": "6", "B": "6"},
        tags_n=["double link chain", "silver curb chain", "mens silver chain", "double curb chain", "925 silver necklace",
                "sterling link chain", "charm link chain", "flat link chain", "thick silver chain", "solid silver chain",
                "diamond cut chain", "mens neck chain", "silver chain men"],
        tags_b=["double link chain", "silver curb links", "mens silver bracelet", "double curb links",
                "925 silver bracelet", "sterling bracelet", "flat link bracelet", "thick silver links", "solid 925 bracelet",
                "mens chain bracelet", "diamond cut links", "mens wrist chain", "silver link chain"]),
    "FLBZ": dict(
        name="Flat Byzantine", rhodium=False,
        shape=("a flat Byzantine chain: the classic Byzantine weave of folded interlocked oval links pressed into a "
               "flat band, the surface showing a repeating row of paired teardrop loops meeting at small cross "
               "links, dense with no gaps, rectangular and low in cross-section (not round, not a curb)"),
        copy=("The classic Byzantine weave pressed into a flat band, so it lies wide against the skin and reads "
              "solid from across the room."),
        clasp="Lobster clasp",
        clasp_img="a sterling silver lobster clasp joined by a round ring to a plain barrel end cap stamped 925",
        hero_w={"N": "6", "B": "6"},
        tags_n=["byzantine chain", "silver byzantine", "mens silver chain", "flat byzantine chain", "925 silver necklace",
                "woven silver chain", "kings chain silver", "thick silver chain", "solid silver chain", "sterling byzantine",
                "heavy silver chain", "mens neck chain", "silver chain men"],
        tags_b=["byzantine bracelet", "silver byzantine", "mens silver bracelet", "flat byzantine", "925 silver bracelet",
                "woven silver links", "kings chain silver", "thick silver links", "solid 925 bracelet",
                "sterling bracelet", "heavy silver links", "mens wrist chain", "mens chain bracelet"]),
    "SQBZ": dict(
        name="Square Byzantine", rhodium=False,
        shape=("a square Byzantine chain: round wire links folded through each other in the classic Byzantine "
               "weave, forming a dense square-profile rope where pairs of oval loops cross at right angles, the same "
               "pattern on all four sides (not flat, not a Franco chevron, not a rope twist)"),
        copy=("The oldest pattern we carry: links folded into each other and set in a square profile, dense and "
              "heavy, yet it moves like fabric."),
        clasp="Lobster clasp",
        clasp_img="a sterling silver lobster clasp joined by a round ring to a plain barrel end cap stamped 925",
        hero_w={"N": "3.7", "B": "5"},
        tags_n=["byzantine chain", "silver byzantine", "mens silver chain", "square byzantine", "925 silver necklace",
                "kings chain silver", "woven silver chain", "thick silver chain", "solid silver chain", "sterling byzantine",
                "heavy silver chain", "mens neck chain", "silver chain men"],
        tags_b=["byzantine bracelet", "silver byzantine", "mens silver bracelet", "square byzantine", "925 silver bracelet",
                "kings chain silver", "woven silver links", "thick silver links", "solid 925 bracelet",
                "sterling bracelet", "heavy silver links", "mens wrist chain", "mens chain bracelet"]),
    "RBIS": dict(
        name="Wide Bismarck", rhodium=True,
        shape=("a wide Bismarck chain: a flat flexible band 11 mm wide made of four parallel rows of small "
               "interlocked oval links woven side by side, like a strip of fine chain mail or a watch mesh band, "
               "even edges, lying completely flat (not a single curb, not a solid bangle, not a herringbone)"),
        copy=("Eleven millimeters of woven metal: rows of Bismarck links set side by side into a flat, fluid band "
              "that moves like fabric."),
        clasp="Secure clasp",  # Shopify text says box clasp, its photos show a lobster clasp: not claimed either way
        clasp_img="a sterling silver lobster clasp between two wide flat triangular end caps stamped 925",
        hero_w={"N": "11", "B": "11"},
        tags_n=["bismarck chain", "wide silver chain", "mens silver chain", "silver mesh chain", "925 silver necklace",
                "flat silver chain", "woven silver chain", "bismark necklace", "rhodium silver chain", "sterling mesh chain",
                "statement chain", "mens neck chain", "silver chain men"],
        tags_b=["bismarck bracelet", "wide silver band", "mens silver bracelet", "silver mesh band",
                "925 silver bracelet", "flat silver links", "woven silver links", "bismark bracelet", "rhodium bracelet",
                "sterling bracelet", "statement bracelet", "mens wrist chain", "mens chain bracelet"]),
    "DMIL": dict(
        name="Rope and Bar Link", rhodium=True,
        shape=("a rope and bar chain: long open rectangular links with rounded ends and flat polished sides, like "
               "paperclip links, alternating one by one with short knots of twisted diamond-cut rope links, the "
               "same rhythm along the whole length: one long open bar link, one small rope knot, repeat (not all "
               "paperclip, not all rope)"),
        copy=("Rope and bar, alternating: long polished bar links broken by short sections of diamond-cut rope, so "
              "the chain twists and flashes in turns."),
        clasp="Lobster clasp",
        clasp_img="a sterling silver lobster clasp with a flat oval end tag stamped 925",
        hero_w={"N": "4.7", "B": "4.7"},
        tags_n=["paperclip chain men", "silver rope chain", "mens silver chain", "bar link chain", "925 silver necklace",
                "mixed link chain", "rhodium silver chain", "long link chain", "sterling link chain", "statement chain",
                "solid silver chain", "mens neck chain", "silver chain men"],
        tags_b=["paperclip bracelet", "silver rope links", "mens silver bracelet", "bar link bracelet",
                "925 silver bracelet", "mixed link chain", "rhodium bracelet", "long link bracelet", "sterling bracelet",
                "statement bracelet", "solid 925 bracelet", "mens wrist chain", "mens chain bracelet"]),
    "MOON": dict(
        name="Moon Cut Bead", rhodium=True,
        shape=("a moon-cut bead chain: round silver beads, each bead cut with many flat mirror facets in bands, "
               "every bead separated from the next by a short plain silver bar connector about half a bead long, "
               "one single row (not smooth balls, not touching beads, no stones)"),
        copy=("Round beads cut in bright bands, like the moon in phases, joined by short plain bars. The bead "
              "chain, made sharper."),
        clasp="Lobster clasp",
        clasp_img="a sterling silver lobster clasp with a flat rectangular end tag stamped 925",
        hero_w={"N": "4", "B": "4"},
        tags_n=["moon cut chain", "silver bead chain", "mens silver chain", "bead chain necklace", "925 silver necklace",
                "faceted bead chain", "rhodium silver chain", "silver ball chain", "sparkle bead chain", "sterling bead chain",
                "disco bead chain", "mens bead necklace", "silver chain men"],
        tags_b=["moon cut bracelet", "silver bead chain", "mens silver bracelet", "bead chain silver",
                "925 silver bracelet", "faceted bead chain", "rhodium bracelet", "ball chain silver", "sparkle bracelet",
                "sterling bracelet", "disco bead chain", "mens bead bracelet", "mens wrist chain"]),
}
ORDER = ["MCUB", "DCBD", "BOXC", "DBLK", "FLBZ", "SQBZ", "RBIS", "DMIL", "MOON"]

# one colour world per listing, never reused (hex asserted unique); dark and cool for silver
WORLDS = {
    ("MCUB", "N"): ("basalt black", "#1E1F22", "matte basalt stone"), ("MCUB", "B"): ("petrol blue", "#1F3A44", "matte felt"),
    ("DCBD", "N"): ("storm grey", "#4A5058", "honed slate"), ("DCBD", "B"): ("deep teal", "#17474A", "wool felt"),
    ("BOXC", "N"): ("midnight navy", "#18233A", "matte linen"), ("BOXC", "B"): ("bottle green", "#1F3D2E", "wool felt"),
    ("DBLK", "N"): ("oxblood", "#4A1C22", "matte leather"), ("DBLK", "B"): ("aubergine", "#3A2238", "wool felt"),
    ("FLBZ", "N"): ("anthracite", "#2E3134", "honed stone"), ("FLBZ", "B"): ("slate blue", "#3C4A5C", "matte linen"),
    ("SQBZ", "N"): ("forest green", "#22362B", "waxed canvas"), ("SQBZ", "B"): ("charcoal brown", "#3A2F2A", "matte leather"),
    ("RBIS", "N"): ("ink black", "#14161A", "matte stone"), ("RBIS", "B"): ("burgundy", "#5A1F2B", "wool felt"),
    ("DMIL", "N"): ("steel blue", "#2F4658", "matte linen"), ("DMIL", "B"): ("moss green", "#3F4A2E", "waxed canvas"),
    ("MOON", "N"): ("deep plum", "#40243A", "wool felt"), ("MOON", "B"): ("cobalt night", "#1C2E5A", "matte paper and stone"),
}
assert len({w[1] for w in WORLDS.values()}) == 18
SKIN = ["light warm", "medium olive", "deep brown", "light cool"]

CAM = ("Canon 50 mm, f/2.8, ISO 400, soft directional studio key light from the upper left with one clean defined "
       "shadow, fine 35 mm film grain, true colour, no heavy retouching.")
NEG = ("Only this one {piece}, never redesigned, the same link pattern in every part of it. Bright cool white silver, "
       "no yellow or gold tint anywhere. No other jewelry, no watch. No text, no letters, no logo, no watermark, no "
       "ruler. Square 1:1.")
REF = ("Reference images: the first shows the exact link pattern of this chain close up, the second shows the whole "
       "piece. Copy only the chain's link design from them; do not copy their surface, light, colours or framing. ")
SIZE = {"N": "a neck-length chain about 50 cm long", "B": "a wrist-length chain about 20 cm long"}


def frames(key, piece, m, w, world, skin):
    cname, chex, mat = world
    pw = "necklace" if piece == "N" else "bracelet"
    one = (f"One men's {pw} in solid 925 sterling silver, {w} mm wide, {SIZE[piece]}: {m['shape']}. It closes with "
           f"{m['clasp_img']}.")
    cw = f"Colour world: {cname} ({chex}) and its paler tints and deeper shades only, matte {mat}."
    neg = NEG.format(piece=pw)
    worn = {"N": f"worn by a man with {skin} skin in a {cname} crewneck knit, the chain resting on the collarbone over "
                 "the skin at the open neckline, the clasp hidden at the back of the neck, only the neck and upper "
                 "chest in frame, face cropped above the chin",
            "B": f"on the left wrist of a man with {skin} skin, hand resting on {cname} wool trousers, the sleeve of "
                 f"a {cname} knit pushed up, the bracelet lying loose just below the wrist bone, five fingers, only "
                 "forearm and hand in frame"}[piece]
    every = {"N": f"the same man leaning forward with his forearms on a stained dark wood table, {cname} linen shirt "
                  "open two buttons, the chain hanging a few centimetres away from the chest, face cropped above the chin",
             "B": f"a man's forearm with a rolled {cname} linen sleeve, the hand flat on a stained dark wood table, "
                  "the bracelet sitting on the wrist, five fingers"}[piece]
    sculpt = {"N": f"the necklace draped over the top edge of a square {cname} stone plinth, both ends hanging down "
                   "the front face in two even lines, the clasp at the end of the left line",
              "B": f"a man's wrist and hand rising vertically from behind a square {cname} stone plinth, fingers "
                   "relaxed and slightly open, the bracelet resting on the wrist, five fingers"}[piece]
    edit = {"N": f"a man in a dark tailored jacket over a {cname} open-collar shirt, one hand at the lapel, the chain "
                 "lying on the skin inside the collar, face cropped above the chin, five fingers",
            "B": f"a man straightening the cuff of a dark tailored jacket with the other hand, the bracelet showing "
                 "below the cuff on the wrist, five fingers on each hand, no watch"}[piece]
    hero = ("lying in one closed soft oval, the clasp fastened and visible at the lower right" if piece == "N" else
            "lying in one closed soft circle about 6 cm across, the clasp fastened and visible at the lower right")
    yield "01 hero", (f"{one} The {pw} alone, {hero}, centred, about 45 percent of the frame, on matte black slate "
                      f"(#2A2C2F), camera slightly above in a three-quarter view, generous empty space, no props. {CAM} {neg}")
    yield "02 worn", f"{one} {worn.capitalize()}. {cw} {CAM} {neg}"
    yield "03 everyday", f"{one} {every.capitalize()}. {cw} {CAM} {neg}"
    yield "04 plinth", f"{one} {sculpt.capitalize()}. {cw} {CAM} {neg}"
    yield "05 scale", (f"{one} A man's hand with {skin} skin, palm up, the {pw} laid across the four fingers so its "
                       f"{w} mm width can be compared with a fingertip about 16 mm wide, the rest of the chain "
                       f"falling off the edge of the hand, five fingers. {cw} {CAM} {neg}")
    yield "06 macro", (f"{one} Extreme close-up from a few centimetres: one straight section of the chain lying "
                       f"over the sharp edge of a matte {cname} stone block, about ten links in sharp focus, one crisp "
                       f"highlight line along the silver, no clasp in frame, no second strand. {cw} {CAM} {neg}")
    yield "07 still life", (f"{one} The {pw} in one open S-curve on a {cname} stone slab beside one small prop, a "
                            f"smooth dark river stone, one long shadow to the lower right. {cw} {CAM} {neg}")
    yield "08 gift box", (f"{one} The {pw} lying in an open square gift box in a deeper shade of {cname}, natural "
                          f"undyed linen lining, the lid leaning beside the box, nothing printed on the box. {cw} {CAM} {neg}")
    yield "09 clasp", (f"{one} Extreme close-up of the fastened clasp only: {m['clasp_img']}, with three links of "
                       f"the chain on each side, lying on matte {cname} {mat}; the only marking anywhere is the small "
                       f"stamp 925. {cw} {CAM} Only this one {pw}. Bright cool white silver, no gold tint. No other "
                       "text, no logo, no watermark. Square 1:1.")
    yield "10 editorial", f"{one} {edit.capitalize()}. {cw} {CAM} {neg}"


def video_prompt(piece, m, w, world):
    cname, chex, mat = world
    pw = "necklace" if piece == "N" else "bracelet"
    on = "fastens it at the back of his neck" if piece == "N" else "closes the clasp on his wrist with the other hand"
    return (f"A 10 second silent jewelry commercial in four cuts, natural and unhurried, for exactly this men's sterling "
            f"silver {pw} from the reference images: {m['shape']}, {w} mm wide. Cut 1 (0 to 2.5 s): extreme macro "
            f"gliding slowly along the chain lying on matte {cname} {mat}, a soft beam of light travels across the "
            f"silver. Cut 2 (2.5 to 5 s): the {pw} lies in an open curve on the same surface, the camera makes a slow "
            f"half orbit, one long soft shadow turns with the light. Cut 3 (5 to 7.5 s): a man {on}, calm hands. Cut 4 "
            f"(7.5 to 10 s): worn, he turns slightly so the silver catches the light, gentle rack focus, then hold. "
            f"Clean straight cuts, no transition effects. Only this one {pw}, never redesigned, the same link pattern "
            f"in every cut; no other jewelry, no watch, five fingers, natural skin texture, face never shown above the "
            f"chin. Colour world {cname} ({chex}) and its tints and shades only; soft directional key light from the "
            f"upper left, true colour, bright cool white silver with no gold tint, fine film grain. No text, no logo, "
            f"no watermark, no music, no sound.")


def many_pre(vs):
    return len(vs) > 1


def fnum(x):
    return f"{float(x):g}"


def build():
    shop = json.load(open(os.path.join(HERE, "shopify.json")))
    by = {}
    for p in shop:
        key = p["variants"][0]["sku"].split("-")[1]
        by[(key, "B" if "bracelet" in p["title"] else "N")] = p
    out, n = [], 7
    for key in ORDER:
        for piece in ("N", "B"):
            p, m = by[(key, piece)], MODELS[key]
            lid = f"S{n:02d}"
            vs = []
            for v in p["variants"]:
                w = v["width"].replace(" mm", "")
                L = int(v["size"].split(" in")[0])
                g = Decimal(str(v["grams"]))
                vs.append(dict(sku=f"BAS-SLV-{lid}-{w.replace('.', '_')}MM-{L}IN", shopify_sku=v["sku"], width_mm=w,
                               length_in=L, grams=float(g), list_usd=list_usd(g)))
            assert len({v["sku"] for v in vs}) == len(vs) and all(len(v["sku"]) <= 32 for v in vs)
            ws = sorted({v["width_mm"] for v in vs}, key=float)
            Ls = sorted({v["length_in"] for v in vs})
            pw = "Necklace" if piece == "N" else "Bracelet"
            wr = f"{ws[0]}mm" if len(ws) == 1 else f"{ws[0]} to {ws[-1]}mm"
            lr = f"{Ls[0]} Inch" if len(Ls) == 1 else f"{Ls[0]} to {Ls[-1]} Inches"
            lt = f"{Ls[0]}in" if len(Ls) == 1 else f"{Ls[0]} to {Ls[-1]}in"
            plate = "Rhodium Plated " if m["rhodium"] else ""
            title = (f"{m['name']} Chain Necklace, {plate}925 Sterling Silver, {wr}, {lt}" if piece == "N" else
                     f"Mens {m['name']}{' Chain' if key == 'BOXC' else ''} Bracelet, {plate}925 Sterling Silver, {wr}, {lt}")
            if len(title.split()) > 15:
                title = title.rsplit(", ", 1)[0]
            assert len(title) <= 140 and len(title.split()) <= 15, title
            tags = m["tags_n"] if piece == "N" else m["tags_b"]
            assert len(tags) == 13 and len(set(tags)) == 13 and all(len(t) <= 20 for t in tags), (lid, [t for t in tags if len(t) > 20])
            mid = Ls[len(Ls) // 2] if len(Ls) > 1 else Ls[0]
            wl = "\n".join(f"- {w} mm: about {next(fnum(v['grams']) for v in vs if v['width_mm'] == w and v['length_in'] == mid)} g at {mid} inches"
                           for w in ws)
            metal = ("925 sterling silver, rhodium plated for a bright white finish" if m["rhodium"] else "solid 925 sterling silver")
            many = len(vs) > 1
            first = min(vs, key=lambda v: (float(v["width_mm"]), v["length_in"]))
            note = (f"Pricing note: the lowest price shown is for the thinnest width ({first['width_mm']} mm) in the shortest "
                    f"length ({first['length_in']} in). The photos may show a wider chain. Choose your width and length above "
                    "to see the exact price for that size.\n\n") if many_pre(vs) else ""
            desc = (note + f"{m['name']} chain {pw.lower()} for men in {metal}"
                    + (f", made to order in your width and length: {wr.replace('mm', ' mm')} wide, {lr.lower()}.\n\n" if many else
                       f": {ws[0]} mm wide, {Ls[0]} inches long.\n\n")
                    + m["copy"] + "\n\n"
                    + ("Widths and approximate weight (weight grows with length):\n" if many else "Approximate weight:\n") + wl + "\n\n"
                    + f"- Length{'s' if len(Ls) > 1 else ''}: {', '.join(map(str, Ls))} inches, measured end to end with the clasp.\n"
                    + f"- {m['clasp']}, stamped 925.\n"
                    + "- No stones.\n"
                    + ("- The rhodium finish can soften with years of wear and can be re-plated by any jeweler.\n" if m["rhodium"] else "")
                    + "- Care: wipe after wearing; keep away from perfume, chlorine and saltwater.\n"
                    + "- Made to order at our New Jersey bench; processing is 3 to 5 days. Gift box included.")
            world = WORLDS[(key, piece)]
            hw = m["hero_w"][piece]
            assert hw in ws, (lid, hw, ws)
            fr = [dict(slot=s, prompt=t) for s, t in frames(key, piece, m, hw, world, SKIN[(n - 7) % 4])]
            out.append(dict(id=lid, model=key, piece=pw.lower(), shopify_handle=p["handle"], title=title, tags=tags,
                            description=desc, world=dict(name=world[0], hex=world[1]), hero_width_mm=hw,
                            taxonomy_id=1221 if piece == "N" else 1196, variants=vs, frames=fr,
                            video_prompt=video_prompt(piece, m, hw, world)))
            n += 1
    return out


def main():
    L = build()
    json.dump(L, open(os.path.join(HERE, "listings.json"), "w"), indent=1)
    with open(os.path.join(HERE, "prices.csv"), "w") as f:
        f.write("listing,sku,width_mm,length_in,grams,list_usd,buyer_25_usd,net_25_usd,usd_per_g_25\n")
        for l in L:
            for v in l["variants"]:
                g = Decimal(str(v["grams"])); b = Decimal(v["list_usd"]) * Decimal("0.75")
                net = b - b * ETSY_FEE - ETSY_FIXED - COST_G * g - FIXED
                assert net >= 0, (l["id"], v)
                f.write(f"{l['id']},{v['sku']},{v['width_mm']},{v['length_in']},{fnum(v['grams'])},{v['list_usd']},{b:.2f},{net:.2f},{b / g:.2f}\n")
    with open(os.path.join(HERE, "prompts.md"), "w") as f:
        f.write("# Round 2 image and video prompts\n\nGenerated by `catalog.py`. nano_banana_2, 2k, 1:1, count 1; "
                "each image prompt is sent with the two reference crops and prefixed by the reference line below.\n\n"
                f"> {REF}\n")
        for l in L:
            f.write(f"\n## {l['id']} {l['title']}\n")
            for fr in l["frames"]:
                f.write(f"\n**{fr['slot']}**\n\n{fr['prompt']}\n")
            f.write(f"\n**video**\n\n{l['video_prompt']}\n")
    with open(os.path.join(HERE, "listings.md"), "w") as f:
        for l in L:
            ps = [v["list_usd"] for v in l["variants"]]
            f.write(f"## {l['id']} ({len(l['variants'])} variants, list {min(ps)} to {max(ps)} USD)\n\n**Title:** {l['title']}\n\n"
                    f"**Tags:** {', '.join(l['tags'])}\n\n{l['description']}\n\n")
    for l in L:
        ps = [v["list_usd"] for v in l["variants"]]
        print(l["id"], l["model"], l["piece"][:1], len(l["variants"]), "var | list", min(ps), "-", max(ps), "|", l["world"]["name"], "|", l["title"])


if __name__ == "__main__":
    main()
