"""EON-GKS7 (eşleşen alyans seti: iki 7 × 1,8 mm bant, fırçalı saten yüz, iki kenarda cilalı dar pah ve hemen içinde ince oluk,
yüze kesilmiş Yunan anahtarı; taşlı yüzükte önde cilalı çerçevede bant boyunca tek sıra beş ~2 mm round lab-grown taş, anahtarlı
yüzük taşsız) Etsy galerisi: 9 Higgsfield prompt'u + yerelde dizilen ölçü kartı (10. kare, kredisiz).

Run: python3 -I docs/eon/lab-grown/10-greek-key-set/images/prompts.py   -> prompts.json + PROMPTS-REVIEW.md

Dil EON lab-grown hattından (HS5/HEP/PC9/TMC9/PEAR2/SDE6): tek pencere gün ışığı, nötr renk; metal sahnedeki tek doygun öğe, zemin
onun tamamlayıcısı düşük doygunlukta (sarı → mavi-gri karo / arduvaz / kömür grisi; beyaz → sıcak kumtaşı; rose → adaçayı; üçü
birden → nötr kireçtaşı; 09 siyah bazalt). Set olduğu için el karesi bir erkek ve bir kadın eli.

Tasarım referansı: sahibin linkindeki TDN render'larından (hh286267-y/-a, 700 px, repoya alınmadı) her yüzüğe sıkı kırpım:
refHer (taşlı yüzüğün önü: çerçevede yukarıdan aşağı beş taş, üstte ve altta anahtar), refHis (anahtarlı yüzüğün yüzü). Büyük
"TDN Stores" filigranı kırpımların dışında; soluk tekrar eden eşkenar dörtgen logo izleri kırpımlarda kalıyor, prompt onları
adıyla yok saydırır. Beyaz, rose ve üç-renk karelerine siyah-beyaz kırpım (renk yalnız metinden).

Dersler (second-brain): taş sırasının yönü kadrajın kendi terimleriyle ve poza göre yazılır (dik yüzük: yukarıdan aşağı; yatık
yüzüğün ön duvarı: soldan sağa; parmakta: parmağın üstünde bir yandan öbürüne) ve "vertical" yasak; taş sayısı ve boyu sayıyla;
ortak blok her karede doğru olmalı (tek yüzüklü karede ikinci yüzük anlatılmaz); "eternity", "pave", "sparkle", "macro",
"wedding" jargonu yok; yansıma cümlesi; oran sayıyla.
"""
import hashlib
import json
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent

COMMON = (
    "about 7 mm wide and about 1.8 mm thick, with a flat outer face. Along each edge of the outer face runs a narrow, "
    "polished, flat bevel, and just inside each bevel a thin straight groove runs all the way around the ring, parallel to "
    "the edge. Between the two grooves the face has a fine brushed satin finish whose brush lines run around the ring, and "
    "into this brushed zone a Greek key pattern is cut: one continuous meander of linked square spirals, each spiral turning "
    "inward at right angles and joining the next, outlined by narrow crisp grooves whose walls catch the light, while the "
    "metal between the grooves keeps the brushed satin finish. Each square spiral is about as long as the patterned zone is "
    "wide, so the pattern repeats about every 4.5 mm around the ring. The inside of the ring is smooth, high-polished gold."
)
KEY_RING = "On the Greek key ring the key pattern runs all the way around the band without a break; this ring has no stones."
STONE_RING = (
    "On the five-stone ring the same Greek key pattern runs around the band but stops at the front of the ring, where the "
    "brushed face is plain for a short section and holds a narrow rectangular panel outlined by a thin polished rim, about a third of the "
    "band's width wide and about 11 mm long, centred across the band and running along it. Inside the panel sit exactly five "
    "small round brilliant cut stones in one straight line along the band, following its curve, side by side; each stone is "
    "about 2 mm across, a little less than a third of the band's width, and sits in its own small square seat, separated "
    "from its neighbours by thin polished bars and held by tiny beads at the seat's corners. Plain brushed satin shows on "
    "both sides of the panel, and a short plain gap separates each end of the panel from the Greek key pattern."
)
DIAMONDS = "The five stones are colourless lab-grown diamonds, bright and clear, each showing crisp white and dark facets."
ONLY = {
    "pair": ("These are the only stones in the image: exactly five small round stones in one line on the five-stone ring; none on "
             "the Greek key ring, no stones in the Greek key pattern, no larger stone, no second row, no engraved letters, no "
             "hallmark, no text."),
    "stone": ("These are the only stones: exactly five small round stones in one line inside the panel; no stones in the Greek "
              "key pattern, no larger stone, no second row, no engraved letters, no hallmark, no text."),
    "three": ("Each ring has exactly five small round stones in one line inside its panel and no others: no stones in the Greek "
              "key pattern, no larger stone, no second row, no engraved letters, no hallmark, no text."),
    "key": "This ring has no stones at all: no stones anywhere, no engraved letters, no hallmark, no text.",
}
METAL = {
    "Y": "The gold is warm, soft yellow gold; the brushed faces are a pale, even satin yellow and the polished bevels, groove "
         "walls and insides are brighter warm yellow.",
    "W": "The gold is white gold: bright, cool silver-white; the brushed faces are a soft pale grey-white satin and the "
         "polished parts are bright silver-white. There is no yellow tint anywhere.",
    "R": "The gold is rose gold: a soft pink-copper colour; the brushed faces are a muted dusty-rose satin and the polished "
         "parts are a brighter warm pink.",
    "3": "The three rings are identical in design and differ only in the colour of their gold: the left ring is warm yellow "
         "gold, the middle ring is cool silver-white white gold and the right ring is soft pink-copper rose gold.",
}
PROPORTION = {
    "pair": ("Each band's 7 mm width is about a third of its ring's outer diameter: about 21 mm across for the five-stone ring and "
             "about 23 mm for the Greek key ring, so the five-stone ring is a little smaller."),
    "single": "The band's 7 mm width is about a third of the ring's outer diameter of about 22 mm.",
}


def ring(kind, metal):
    if kind == "pair":
        body = ("The set: two solid gold rings that match, a five-stone ring and a Greek key ring. Each is " + COMMON + " "
                + KEY_RING + " " + STONE_RING + " " + METAL[metal] + " Both rings are the same gold colour. " + DIAMONDS)
    elif kind == "stone":
        body = "The ring: a solid gold band, " + COMMON + " " + STONE_RING + " " + METAL[metal] + " " + DIAMONDS
    elif kind == "key":
        body = "The ring: a solid gold band, " + COMMON + " " + KEY_RING + " " + METAL[metal]
    else:  # three
        body = "Each ring: a solid gold band, " + COMMON + " " + STONE_RING + " " + METAL[metal] + " " + DIAMONDS
    return body + " " + ONLY[kind]


LIGHT = (
    "Light: natural daylight only, from one large window to one side, soft and slightly directional, in true neutral colour, "
    "with no coloured tint, no coloured light patches and no studio-flash look. Real soft shadows fall away from the window. "
    "The metal keeps its true natural colour and real reflections, with highlights but none blown out, no mirror-chrome look "
    "and no glow; on the polished insides only the soft window reflects, no person, no camera and no hands."
)
LIGHT_STONES = " The stones show real facets, never a blur or a glow. Real metal and real stones, never smooth plastic or a computer render."
LIGHT_PLAIN = " Real metal, never smooth plastic or a computer render."
PHOTO = (
    "Photorealistic product photograph, natural colour, sharp focus on the jewellery, gentle shallow depth of field. "
    "No text, no logo, no watermark, no packaging."
)
# Referanslar: TDN render'larından yüzük başına sıkı kırpım; tasarım alınır, sahne ve filigran alınmaz.
_WM = ("Do not take the renders' white background, their lighting or their camera angle. The renders carry a faint repeated "
       "watermark of small pale rhombus-shaped logo marks; ignore it completely: no pale patches, no marks and no logo on "
       "the rings.")
_TAKE = ("Take only the rings' design: the narrow polished bevels and the thin grooves along both edges, the brushed satin "
         "face, the shape and scale of the Greek key pattern and the polished panel with its five stones in square seats. "
         + _WM)
# Anahtarlı yüzüğün tek başına olduğu karede ortak blok taş çerçevesini anmaz (ortak blok her karede doğru olmalı).
_TAKE_KEY = ("Take only the ring's design: the narrow polished bevels and the thin grooves along both edges, the brushed "
             "satin face and the shape and scale of the Greek key pattern. " + _WM)
_BW = (" The reference images are black and white on purpose: take only the rings' shape and design from them; the colour of "
       "the gold comes only from this text.")
_PAIR = ("Reference images: product renders of this exact set, each cropped to one ring: the first shows the front of the "
         "five-stone ring standing upright, with the five stones in their panel running from top to bottom and the Greek key "
         "pattern above and below them; the second shows the face of the Greek key ring with its continuous pattern. ")
REF_PAIR = _PAIR + _TAKE
REF_PAIR_BW = _PAIR + _TAKE + _BW
_STONE = ("Reference images: product renders of this exact set, cropped to one ring each: the first shows the front of the "
          "five-stone ring standing upright, with the five stones in their panel running from top to bottom; the second shows "
          "the matching Greek key ring only as a guide to the pattern's scale: that ring is not in this image. ")
REF_STONE = _STONE + _TAKE
REF_STONE_BW = _STONE + _TAKE + _BW
# Anahtar karesi yalnız kendi kırpımını alır: taşlı yüzüğün kırpımı, metin "o yüzük bu karede yok" dese de taşı sızdırabilir.
REF_KEY = ("Reference image: a product render of this exact set, cropped to the Greek key ring: it shows the face of the ring "
           "with its continuous pattern. " + _TAKE_KEY)

# Taş sırasının yönü poza göre, kadrajın terimleriyle.
UPRIGHT = "runs from top to bottom down the middle of the visible front of its band"
FLAT = "runs from left to right across the middle of this front wall"

FRAMES = [
    ("01-hero", "the set at a glance (Etsy first photo: one product, no text)", "pair", "Y", REF_PAIR,
     "The two rings stand upright on their edges side by side on a smooth, matte, pale blue-grey ceramic tile, seen from "
     "the front and slightly above, at about 20 degrees. The five-stone ring stands in front on the left, turned so that the "
     "front of its band faces the camera: on this upright ring the panel with the line of five stones " + UPRIGHT + ", with "
     "the Greek key pattern curving away above and below it, and through its opening the polished inside is visible. The "
     "Greek key ring stands just behind it on the right, turned three-quarters so that its continuous key pattern shows on "
     "the curving front of its band, its polished inside showing through its opening. Daylight comes from a window on the "
     "left: the stones show crisp facets, the polished bevels and the walls of the grooves catch thin lines of light, and "
     "the brushed faces stay soft and matte. The two rings sit in the centre of the frame and together fill about half of "
     "the frame's width, with generous space all around so that a square crop keeps both rings whole. Behind them a pale "
     "blue-grey plaster wall is softly out of focus. Colour: the tile and the wall are muted cool blue-grey, so the warm "
     "yellow gold is the only warm, saturated colour in the image. The two rings are the only objects in the image."),
    ("02-stones", "the five stones up close", "stone", "Y", REF_STONE,
     "Close-up of the stones. The five-stone ring lies flat on blue-grey slate and the camera is low and close, level with the "
     "ring, looking straight at the front of its band: the band fills the width of the frame like a low curved wall about "
     "7 mm tall, its polished bevels running along its top and bottom edges. In the middle of this front wall the polished "
     "panel with the five stones " + FLAT.replace("this front wall", "the wall") + ", the stones side by side in one line, "
     "each in its own square seat; to the left and right of the panel the brushed face is plain for a short gap, and then "
     "the Greek key pattern begins and curves away out of focus. The five stones are in sharp focus. Low daylight from one "
     "side: each stone shows crisp facets, the beads and bars catch tiny highlights and the brush lines of the face are "
     "visible. Behind the ring the slate is out of focus. Colour: the slate is a muted cool blue-grey, so the warm yellow "
     "gold is the only warm colour in the image. The ring is the only object in the image."),
    ("03-key", "the Greek key face at eye level: 7 mm width", "key", "Y", REF_KEY,
     "The Greek key ring lies flat on matte charcoal slate and the camera is low and close, level with the ring, looking "
     "straight at the front of the band: the band fills the middle of the frame like a low curved wall about 7 mm tall, "
     "with a polished bevel and a thin groove along its top edge and the same along its bottom edge. Between them the Greek "
     "key pattern runs from left to right across the brushed face, one square spiral linked to the next, and continues "
     "around the curve until it softens toward the left and the right. Above the front of the band the polished inside of "
     "the back of the ring is just visible. Daylight from the left draws thin lines of light along the groove walls and one "
     "long soft sheen along the brushed face. Colour: the charcoal slate is a cool dark grey, so the gold reads warm and "
     "bright against it. The ring is the only object in the image."),
    ("04-hands", "the set worn: a man's and a woman's hand", "pair", "Y", REF_PAIR,
     "A man's left hand and a woman's left hand rest side by side, palm-down, on soft charcoal-grey wool, almost touching, "
     "seen from slightly above and from the side of the fingertips; the woman's hand is a little in front. The man wears the "
     "Greek key ring on his ring finger, the fourth finger, between the middle finger and the little finger, near the base "
     "of the finger. The woman wears the five-stone ring on her ring finger, the fourth finger, near the base, with its panel "
     "of five stones on top of her finger facing the camera: the line of stones runs across the top of her finger from one "
     "side to the other. Each hand wears exactly one ring; all other fingers and both wrists are bare, no watch and no "
     "bracelet. Each band is 7 mm wide: about a third of the width of the man's finger and almost half of the width of the "
     "woman's finger. Natural skin texture, short clean natural nails. Colour: the wool is a muted cool charcoal grey and the "
     "skin natural, so the gold is the warmest accent in the image."),
    ("05-white", "the set in white gold", "pair", "W", REF_PAIR_BW,
     "The two white gold rings lie flat side by side on a slab of warm, matte sandstone, a little apart, seen from the front "
     "and above at about 40 degrees: the five-stone ring in front on the left, the Greek key ring behind it on the right. On "
     "each ring the brushed face forms the front wall of the band, facing the camera; on the five-stone ring the panel with the "
     "line of five stones " + FLAT + ", and on the Greek key ring the key pattern runs along its front wall; through each "
     "opening the polished inside of the back of the band is visible. Daylight from the left. Colour: the sandstone is a "
     "warm, muted honey-beige, the complement of the cool white gold, so the silver-white metal and the clear stones stand "
     "out against it. The two rings are the only objects in the image."),
    ("06-rose", "the set in rose gold", "pair", "R", REF_PAIR_BW,
     "The two rose gold rings rest on soft, muted sage-green linen: the Greek key ring lies flat, and the five-stone ring "
     "stands upright on its edge leaning against the side of it, turned so that the front of its band faces the camera: the "
     "panel with the line of five stones " + UPRIGHT + ". The key pattern shows along the front wall of the lying ring. Seen "
     "from the front and slightly above, at about 25 degrees. Daylight from the left, the linen weave softly visible. "
     "Colour: the sage green is the muted complement of the warm pink gold, so the rose gold is the only warm colour in the "
     "image. The two rings are the only objects in the image."),
    ("07-three", "the five-stone ring in yellow, white and rose gold", "three", "3", REF_STONE_BW,
     "Three of the five-stone rings lie flat side by side in a row on a slab of pale, matte, neutral limestone, a little apart, "
     "seen from the front and above at about 40 degrees: from left to right yellow gold, white gold and rose gold. On each "
     "ring the brushed face forms the front wall of the band, facing the camera: the panel with its line of five stones "
     + FLAT + ", with the Greek key pattern curving away on either side; through each opening the polished inside is "
     "visible. All three are the same size and completely in view, evenly lit by daylight from the left. Colour: the "
     "limestone is a neutral pale grey-beige, so each gold keeps its own true colour. These three rings are the only objects "
     "in the image."),
    ("08-scale", "real size in a man's palm", "pair", "Y", REF_PAIR,
     "Real-size view. A man's open hand, palm up, is seen from slightly above, the fingers relaxed and slightly curled; the "
     "two rings lie flat side by side in the middle of the palm. On each ring the brushed face forms the front wall of the "
     "band, facing the camera: on the five-stone ring, a little in front, the panel with the line of five stones " + FLAT + ", "
     "and on the Greek key ring beside it the key pattern runs along its front wall. The rings sit on the palm at their real "
     "size: each ring's whole width, about 22 mm, is about a quarter of the width of the palm, a little more than the width "
     "of one finger at its base. Natural skin texture, short clean nails. Behind the hand, soft blue-grey linen is out of "
     "focus."),
    ("09-dark", "the Greek key ring in front, on black stone", "pair", "Y", REF_PAIR,
     "On a slab of matte black basalt, the Greek key ring stands upright on its edge in front, turned three-quarters so that "
     "its continuous key pattern faces the camera on the curving front of its band, its polished inside showing through its "
     "opening; just behind it and to the right the five-stone ring lies flat, its brushed face forming the front wall of its "
     "band, facing the camera, where the panel with the line of five stones " + FLAT + ". The camera is low, a little above "
     "the stone, looking slightly down. A single soft window light comes from the right; the black stone stays matte and "
     "dark and the gold and the stones stand out quietly against it. The two rings sit in the centre of the frame and "
     "together fill about half of the frame's width. Colour: the basalt is a neutral matte black, so the yellow gold keeps "
     "its own true colour. The two rings are the only objects in the image."),
]

WANT_REF = {"01-hero": REF_PAIR, "02-stones": REF_STONE, "03-key": REF_KEY, "04-hands": REF_PAIR, "05-white": REF_PAIR_BW,
            "06-rose": REF_PAIR_BW, "07-three": REF_STONE_BW, "08-scale": REF_PAIR, "09-dark": REF_PAIR}
REF_FILES = {REF_PAIR: ["refHer", "refHis"], REF_PAIR_BW: ["refHer_bw", "refHis_bw"], REF_STONE: ["refHer", "refHis"],
             REF_STONE_BW: ["refHer_bw", "refHis_bw"], REF_KEY: ["refHis"]}
WHERE = {  # her karede taş sırasının bu pozdaki yeri ya da yokluğu
    "01-hero": UPRIGHT, "06-rose": UPRIGHT, "02-stones": "runs from left to right across the middle of the wall",
    "05-white": FLAT, "07-three": FLAT, "08-scale": FLAT, "09-dark": FLAT,
    "04-hands": "the line of stones runs across the top of her finger from one side to the other",
    "03-key": "this ring has no stones at all",
}
PALETTE = {"01-hero": "blue-grey ceramic tile", "02-stones": "blue-grey slate", "03-key": "charcoal slate",
           "04-hands": "charcoal-grey wool", "05-white": "sandstone", "06-rose": "sage-green linen",
           "07-three": "neutral limestone", "08-scale": "blue-grey linen", "09-dark": "black basalt"}

# 05 v1 (2026-12-05): yatık taşlı yüzük deseni kaybetti, düz fırçalı bant + panel çizildi. Henüz üretilmemiş taşlı
# karelere (04, 06-09) desenin panelin İKİ yanında göründüğünü söyleyen tek cümle eklenir; 01-03 ve 05 değişmez.
KEY_BESIDE = {
    "one": ("On the five-stone ring the Greek key pattern is clearly visible on the band on both sides of the panel, beyond "
            "a short plain gap; the panel takes up only the middle of the ring's front, never the whole of it."),
    "three": ("On each of the three rings the Greek key pattern is clearly visible on the band on both sides of the panel, "
              "beyond a short plain gap; the panel takes up only the middle of each ring's front, never the whole of it."),
}
KEY_BESIDE_FRAMES = {"04-hands": "one", "06-rose": "one", "07-three": "three", "08-scale": "one", "09-dark": "one"}

prompts = []
for fid, feature, kind, metal, ref, frame in FRAMES:
    R = ring(kind, metal)
    LIGHT_F = LIGHT + (LIGHT_PLAIN if kind == "key" else LIGHT_STONES)
    prop = PROPORTION["pair" if kind == "pair" else "single"] if fid not in ("02-stones", "03-key", "04-hands") else ""
    kb = KEY_BESIDE[KEY_BESIDE_FRAMES[fid]] if fid in KEY_BESIDE_FRAMES else ""
    parts = [frame] + ([kb] if kb else []) + ([prop] if prop else []) + [R, LIGHT_F, PHOTO, ref]
    p = " ".join(parts)
    low = p.lower()
    for blk in (R, LIGHT_F, PHOTO, ref):
        assert p.count(blk) == 1, (fid, blk[:30])
    assert ref is WANT_REF[fid], (fid, "referans cümlesi")
    # bilinen tuzaklar: yüzeye taş yayan / kardeş listing / jargon / sahne sızıntısı / düğün sahnesi / kaynak adı
    for bad in ("eternity", "pave", "pavé", "sparkle", "macro", "channel", "milgrain", "two tone", "two-tone", "dome",
                "princess", "baguette", "halo", "bezel", "solitaire", "engagement", "wedding", "anniversary", "classic",
                "same metal", "exact copy", "comfort", "hammer", " star", "moissanite", "vertical", "bride", "groom",
                "bouquet", "pillow", "tdn", "diamond ring", "rectangular frame", "loveweddingbands", "teal", "amber", "travertine", "in one colour",
                "half of the circle", "red holder", "towel"):
        assert bad not in low, (fid, bad)
    for bad in (r"\bpears?\b", r"\brails?\b", r"\bbeveled edges\b"):
        assert not re.search(bad, low), (fid, bad)
    # tasarım pinleri
    for pin in ("about 7 mm wide and about 1.8 mm thick", "narrow, polished, flat bevel", "thin straight groove",
                "fine brushed satin finish", "greek key pattern is cut", "linked square spirals", "about every 4.5 mm",
                "high-polished gold", "no engraved letters", "no person, no camera and no hands"):
        assert pin in low, (fid, pin)
    if kind != "key":
        for pin in ("exactly five small round brilliant cut stones in one straight line along the band", "about 2 mm across",
                    "square seat", "tiny beads", "colourless lab-grown diamonds"):
            assert pin in low, (fid, pin)
    else:
        assert not re.search(r"\bfive\b|\bstones? (in|on|sit|show)\b|five-stone ring|real stones", low), (fid, "anahtarlı yüzük karesinde taş")
    if kind == "pair":
        assert "both rings are the same gold colour" in low and "runs all the way around the band without a break" in low, fid
    assert WHERE[fid] in low, (fid, "taş sırasının yeri")
    assert ("clearly visible on the band on both sides of the panel" in low) == (fid in KEY_BESIDE_FRAMES), (fid, "desen panelin iki yanında (yalnız 04, 06-09)")
    assert PALETTE[fid] in low, (fid, "renk kuramı zemini yok")
    assert "natural daylight only" in low and "no coloured light patches" in low, fid
    assert (metal in ("W", "R", "3")) == ("black and white on purpose" in low), (fid, "renk karesi siyah-beyaz referans")
    if metal == "W":
        assert "white gold rings" in low and "no yellow tint" in low, fid
    if metal == "R":
        assert "rose gold rings" in low, fid
    hands = bool(re.search(r"\bhands?\b", frame.lower()))
    assert hands == (fid in ("04-hands", "08-scale")), (fid, "el yalnız el karelerinde")
    if fid == "04-hands":
        assert "a man's left hand and a woman's left hand" in low and "fourth finger, between the middle finger and the little finger" in low
        assert "each hand wears exactly one ring" in low, fid
    if fid == "08-scale":
        assert "a man's open hand" in low and "about a quarter of the width of the palm" in low, fid
    if not hands:
        assert "only object" in low or "only objects" in low, (fid, "tek nesne cümlesi")
    assert re.search(r"product renders? of this exact set", low) and "rhombus-shaped logo marks" in low, (fid, "referans + filigran")
    assert kind != "key" or REF_FILES[ref] == ["refHis"], (fid, "anahtar karesine taşlı yüzüğün kırpımı gitmez")
    prompts.append({"id": fid, "feature": feature, "kind": kind, "metal": metal, "refs": REF_FILES[ref], "prompt": p,
                    "words": len(p.split()), "md5": hashlib.md5(p.encode()).hexdigest()})

assert len(prompts) == 9 and len({x["prompt"] for x in prompts}) == 9
(HERE / "prompts.json").write_text(json.dumps(prompts, indent=2, ensure_ascii=False) + "\n")

md = ["# EON-GKS7 galeri prompt'ları: inceleme sayfası (2026-12-05)", "",
      "Kaynak `prompts.py` → `prompts.json` (bu sayfa ondan üretildi; elle düzenlemeyin). Model `nano_banana_2`, 2k, 4:3, "
      "`count` 1, kare başı 2 kredi. Plan: önce yalnız **01 hero** (2 kredi), referans kırpımlarıyla yan yana kontrol; tutarsa "
      "kalan 8 kare (16 kredi). Yeniden çekim payıyla tahmin **~26 kredi**, tavan 40. 10. kare ölçü kartı yerelde dizilir "
      "(kredisiz).", "",
      "Referanslar (sahibin linkindeki TDN render'larından yüzük başına sıkı kırpım, repoya alınmadı): `refHer` taşlı yüzüğün "
      "önü, `refHis` anahtarlı yüzüğün yüzü; beyaz, rose ve üç-renk karelerinde siyah-beyaz kopyaları. 03 (anahtarlı yüzük "
      "tek başına) yalnız `refHis` alır: taşlı kırpım taşı sızdırabilir. Büyük filigran kırpımların dışında; soluk tekrar "
      "eden logo izlerini prompt yok saydırır.", "",
      "Her prompt = **kareye özgü metin** + oran cümlesi + YÜZÜK bloğu + LIGHT + PHOTO + referans cümlesi.", "",
      "## YÜZÜK bloğu: set (sarı; diğer renklerde yalnız renk cümlesi değişir, tek yüzüklü karelerde yalnız o yüzük anlatılır)",
      "", ring("pair", "Y"), "", "## LIGHT (taşlı karelerde + taş cümlesi)", "", LIGHT + LIGHT_STONES, "", "## PHOTO", "", PHOTO, ""]
for x, (fid, feature, kind, metal, ref, frame) in zip(prompts, FRAMES):
    md += [f"## {fid}: {feature}", "", f"md5 `{x['md5']}`, {x['words']} kelime, yüzük `{kind}`, metal {metal}, referans "
           f"{', '.join(x['refs'])}.", "", f"**Kare:** {frame}", ""]
(HERE / "PROMPTS-REVIEW.md").write_text("\n".join(md) + "\n")
for x in prompts:
    print(f"{x['id']:10s} {x['words']} words md5 {x['md5'][:8]} refs {x['refs']}")
