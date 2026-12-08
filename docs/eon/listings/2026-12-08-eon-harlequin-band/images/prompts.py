"""EON Harlequin band: gallery and video prompts in the EON visual language (docs/eon/visual-language.md).

Run: python3 -I docs/eon/listings/2026-12-08-eon-harlequin-band/images/prompts.py  -> prompts.json + PROMPTS-REVIEW.md

World: Mediterranean daylight (one listing, three metals; each frame takes the accent of its own metal).
References: black and white crops of the TDN render (ref/), so the gold colour comes only from the text.
"""
import json
import os
import re

HERE = os.path.dirname(os.path.abspath(__file__))

RING = (
    "The ring: a solid gold wedding band 6 mm wide and 1.5 mm thick with a smooth, polished, rounded comfort-fit "
    "inside. Across its width the outer face has three parts: along each edge a narrow mirror-polished rail about "
    "1 mm wide that ends in a small polished step at the outer edge, and between the two rails a slightly recessed "
    "centre field about 3.5 mm wide, set off from each rail by one fine dark groove. The centre field carries a single "
    "continuous row of rhombus shapes running all the way around the band: squares turned 45 degrees, each about as "
    "tall as the field is wide, touching point to point, outlined by fine bright cut lines. The rhombuses are smooth "
    "and bright; the small triangles between them and the grooves are finely frosted and matte, so the row reads as a "
    "harlequin pattern of bright and frosted shapes. No stones and no gems of any kind: nothing is set into the band."
)
METAL = {
    "Y": ("The gold is warm 14K yellow gold. The polished rails and rhombuses read as soft warm gold and draw thin, "
          "crisp lines of light; the frosted triangles are a paler, matte champagne gold; the polished inside glows a "
          "deeper, richer warm gold. Never orange, never brassy or greenish, never chrome."),
    "W": ("The gold is 14K white gold: soft silver-white. The polished rails and rhombuses are bright silver-white; "
          "the frosted triangles are a pale grey-white matte. Never yellow, never blue chrome."),
    "R": ("The gold is 14K rose gold: soft pink-copper. The polished rails and rhombuses are a brighter warm pink; the "
          "frosted triangles are a muted dusty-rose matte. Never orange, never purple."),
}
REF = ("Reference images: black and white product renders of this exact ring, cropped to parts of the band. Take only "
       "the ring's design from them: the rails and their steps, the fine grooves, the row of rhombus shapes, its "
       "proportions and the contrast of bright rhombuses against frosted triangles. Do not take the renders' white "
       "background, their lighting or camera angle. Faint pale rhombus-shaped logo marks float on the renders: ignore "
       "them completely, never draw letters, marks or logos. The references are black and white on purpose; the "
       "colour of the gold comes only from this text.")
SET_MED = ("A warm, quiet Mediterranean still life. Surfaces of pale travertine with small natural pores, white lime "
           "plaster, handmade paper or natural linen, in soft cream and greige.")
LIGHT_SUN = ("Light: real late-morning sunlight from one side, behind and to the left, white and slightly warm. The "
             "ring casts one crisp, clean shadow; a soft pattern of leaf shadows from a plant outside the frame falls "
             "across part of the surface. Highlights on the polished parts are bright but small; nothing glows.")
LIGHT_SOFT = ("Light: soft daylight from a large window to one side, white and slightly warm, with gentle, soft-edged "
              "shadows.")
CAUSTIC = ("Where the sunlight passes through the {accent} glass it throws a pale {accent} pool of light and a few fine "
           "bright ripples onto the stone right beside the glass. The light itself is white daylight, so the ring and "
           "any skin keep their true colours.")
HAND = ("A man's hand with natural skin texture and short, clean natural nails, relaxed, five fingers; the band on the "
        "ring finger; the only jewellery in the image.")
ONLY = "Only this one ring in the image, never redesigned."
PHOTO = ("Photorealistic product photograph, square, natural colour, the ring in sharp focus with gentle shallow depth "
         "of field. No text, no logo, no watermark.")
PHOTO_3 = PHOTO.replace("the ring in sharp focus", "all three rings in sharp focus")

# (id, purpose (shot list S#), metal, refs, scene)
FRAMES = [
    ("01-hero", "S2 hero, Etsy first photo: one ring, no text, no hands", "Y", ["upper", "lower"],
     "The ring stands upright on its edge on a slab of pale travertine, turned three-quarters so the row of rhombuses "
     "faces the camera across the front of the band and the polished inside shows through its opening, seen from "
     "slightly above, about 20 degrees. Beside it, a little behind and to the right, sits a small translucent aqua glass "
     "block. A sprig of white jasmine rests at the left edge of the frame, softly out of focus. The ring sits in the "
     "centre of the frame, about a third of the frame wide, with generous space on every side. " + LIGHT_SUN + " "
     + CAUSTIC.format(accent="aqua")),
    ("02-macro", "S6 macro of the pattern", "Y", ["field", "upper"],
     "A close macro of the front of the band standing upright on handmade paper with soft fibres: the row of bright "
     "rhombuses and the frosted triangles between them fill the middle of the frame from top to bottom, the fine cut "
     "lines and the two grooves crisp, the polished rails catching thin lines of light along both edges. The band "
     "curves away softly out of focus above and below. " + LIGHT_SOFT + " A warm, soft gold blur in the background."),
    ("03-pinch", "S3 fingertip pinch, scale", "Y", ["upper"],
     "A man's thumb and index finger hold the ring by its edges in front of a soft, out-of-focus pale aqua backdrop, the "
     "row of rhombuses facing the camera. The ring is about 2 cm across, the size of the fingertip, never larger. "
     "Natural skin texture, short clean natural nails. " + LIGHT_SOFT),
    ("04-pad", "S1 round pad from above", "Y", ["upper", "lower"],
     "The ring lies flat on a round butter-yellow pad that rests on pale travertine, seen from above at about 50 degrees, "
     "so the row of rhombuses shows along the near side of the band and the polished inside forms a bright ring of "
     "light. A sprig of white jasmine and a small green leaf lie at the upper right edge of the frame. " + LIGHT_SUN),
    ("05-worn-book", "S5 hand resting on a book, worn", "Y", ["upper"],
     HAND + " The hand rests flat on the pages of an open white book on natural linen, the band on the ring finger with "
     "its row of rhombuses facing the camera; a few sprigs of white jasmine at the top of the frame, softly out of focus. "
     "The 6 mm band reads as a substantial band, never thin. " + LIGHT_SOFT),
    ("06-white", "S2 white gold on aqua sea glass", "W", ["upper", "lower"],
     "The ring stands upright on a slab of frosted aqua sea glass that rests on pale travertine, turned three-quarters "
     "so the row of rhombuses faces the camera, seen from slightly above. A small olive sprig lies behind it, softly out "
     "of focus. " + LIGHT_SUN + " " + CAUSTIC.format(accent="aqua")),
    ("07-rose", "S1 rose gold on a dusty rose pad", "R", ["upper", "lower"],
     "The ring lies flat on a round dusty-rose pad on pale travertine, seen from above at about 50 degrees, the row of "
     "rhombuses along the near side of the band. A small translucent mauve glass cube sits at the upper left and a sprig "
     "of white jasmine at the lower right edge of the frame. " + LIGHT_SUN),
    ("08-curtain-glass", "S4 hand with a ribbed glass by a sheer curtain", "Y", ["upper"],
     HAND + " The hand holds a clear ribbed drinking glass beside a sheer white linen curtain, daylight passing through "
     "the curtain; the band on the ring finger shows its row of rhombuses. Soft leaf shadows on the curtain. "
     + LIGHT_SOFT),
    ("09-prism", "S9 light play, prism rainbow", "Y", ["upper", "lower"],
     "The ring stands upright on a travertine ledge, turned three-quarters toward the camera. At the right edge of the "
     "frame stands a clear glass block; the sunlight passing through it splits into a thin, small rainbow line that "
     "lies on the stone beside the block. A band of window shadow crosses the top of the frame. " + LIGHT_SUN
     + " The rainbow touches only the stone, never the ring."),
    ("10-three-colours", "three gold colours side by side", "3", ["upper", "lower"],
     "Three identical rings stand upright side by side on pale travertine, each turned three-quarters so its row of "
     "rhombuses faces the camera: warm yellow gold on the left, silver-white white gold in the middle, soft pink-copper "
     "rose gold on the right; identical in design, different only in the colour of their gold. A sprig of white jasmine "
     "lies in front, softly out of focus, and a clear ribbed glass stands behind, out of focus. " + LIGHT_SOFT),
]

VIDEO = {
    "model": "seedance_2_5", "mode": "omni_reference", "duration": 10, "aspect_ratio": "1:1",
    "resolution": "720p, upscaled to 1080x1080 locally (lanczos), audio stripped", "generate_audio": False,
    "references": ["01-hero", "02-macro", "05-worn-book"],
    "owner_direction": "2026-12-07: multi-scene, natural, commercial-like; every new listing gets a video",
    "prompt": (
        "A 10 second silent jewelry commercial in four cuts, natural and unhurried, for exactly this ring from the "
        "reference images: a 6 mm solid yellow gold wedding band with narrow mirror-polished rails and a centre row of "
        "bright polished rhombus shapes on a frosted ground, no stones. Cut 1 (0 to 2.5 s): extreme macro gliding "
        "slowly along the row of rhombuses of the ring lying on pale travertine; a soft band of late-morning sunlight "
        "travels across the band so each polished rhombus flashes in turn. Cut 2 (2.5 to 5 s): the ring stands upright "
        "on the travertine beside a small translucent aqua glass block; the camera makes a slow half orbit; the ring's "
        "crisp shadow and a pale aqua pool of light on the stone turn with the light. Cut 3 (5 to 7.5 s): close on a "
        "man's left hand with natural skin resting on natural linen; his right fingertips slide the ring onto his left "
        "ring finger in one natural movement. Cut 4 (7.5 to 10 s): his hand rests beside a clear ribbed glass near a "
        "sheer white curtain, a sprig of white jasmine softly out of focus; a gentle rack focus from the curtain to the "
        "ring, then hold. Clean straight cuts, no transition effects. Only this one ring, never redesigned: the same "
        "rails and the same row of rhombuses in every cut; no other jewelry, five fingers, natural skin texture. Warm "
        "Mediterranean daylight, white and slightly warm, true colour; colour only from the aqua glass and the jasmine, "
        "never coloured light on the ring or the skin. No text, no logo, no watermark, no music, no sound."),
}

THREE = ("Each ring: " + RING.replace("The ring: a", "a").rstrip(".") + ". The three are identical in design and differ "
         "only in the colour of their gold.")


def build():
    out = []
    for fid, purpose, metal, refs, scene in FRAMES:
        ring = THREE if metal == "3" else RING + " " + METAL[metal]
        only = "Only these three rings in the image, never redesigned." if metal == "3" else ONLY
        text = " ".join([SET_MED, scene, ring, REF, only, PHOTO_3 if metal == "3" else PHOTO])
        out.append({"id": fid, "purpose": purpose, "metal": metal, "refs": refs, "prompt": text})
    return out


def check(frames):
    for f in frames:
        p = f["prompt"]
        # "diamond" only inside the negation; never the competitor's name or watermark letters
        assert "diamond" not in p.lower(), f["id"]
        assert "No stones and no gems" in p and "TDN" not in p and "Muse" not in p, f["id"]
        assert ("all three rings in sharp focus" in p) == (f["metal"] == "3"), f["id"]
        assert "colour of the gold comes only from this text" in p, f["id"]
        assert p.endswith("No text, no logo, no watermark."), f["id"]
        if f["metal"] in METAL:
            assert METAL[f["metal"]] in p, f["id"]
        # caustics only with the glass that makes them in the frame
        if "pool of light" in p:
            assert "glass" in p.split("pool of light")[0], f["id"]
    v = VIDEO["prompt"]
    assert "diamond" not in v.lower()
    assert "no sound" in v and "four cuts" in v and "TDN" not in v


def main():
    frames = build()
    check(frames)
    json.dump({"frames": frames, "video": VIDEO}, open(os.path.join(HERE, "prompts.json"), "w"), indent=1,
              ensure_ascii=False)
    lines = ["# EON Harlequin band: prompts for review", "",
             "World: Mediterranean daylight (docs/eon/visual-language.md). Model nano_banana_2, 1:1, 2k, count 1 "
             "per frame. References: `ref/ref-upper-bw.jpg`, `ref/ref-lower-bw.jpg`, `ref/ref-field-bw.jpg`.", ""]
    for f in frames:
        lines += [f"## {f['id']} ({f['purpose']}, metal {f['metal']}, refs {', '.join(f['refs'])})", "", f["prompt"], ""]
    lines += ["## Video (seedance_2_5, omni_reference, 10 s, 1:1, silent; refs 01, 02, 05)", "", VIDEO["prompt"], ""]
    open(os.path.join(HERE, "PROMPTS-REVIEW.md"), "w").write("\n".join(lines))
    print(len(frames), "frames,", "max prompt length", max(len(f["prompt"]) for f in frames), "chars; video",
          len(VIDEO["prompt"]), "chars")


if __name__ == "__main__":
    main()
