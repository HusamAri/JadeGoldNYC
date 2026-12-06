"""EON-GKS7 galerisinin 10. karesi: ölçü kartı, YERELDE dizilir (kredi yok, metni ve ölçüyü model yazmaz).

Run: python3.13 -I docs/eon/lab-grown/10-greek-key-set/images/spec_card.py OUT.png

Tek kaynak: ../listing.json (iki yüzük, 7,0 × 1,8 mm düz bant, iki kenarda dar cilalı pah ve içinde ince oluk, fırçalı
yüze kesilmiş Yunan anahtarı; taşlı yüzükte önde ~2,5 × 11 mm cilalı panelde bant boyunca beş ~2 mm round lab-grown taş,
kare yuvada köşe boncuklarıyla). Çizimler ölçekli: (1) iki yüzüğün dış yüzü düz açılmış (1 mm = 42 px, 32 mm uzunluk):
pah 0,7 mm, oluk 0,8-1,05 mm, desen zonu 4,9 mm; anahtar birimi 4,5 mm (tek dönüşlü kenetli kanca, sürekli çizgi:
referans render ve 03 karesiyle aynı varyant); taşlı yüzükte panelin iki yanında 1,5 mm düz boşluk, sonra iki birim desen.
(2) bant kesiti, 1 mm = 60 px: 7,0 × 1,8 mm, üst köşelerde 0,5 mm 45° pah, her pahın içinde ince oluk.
Karat ve gram yazılmaz (kamuya açık metinde yok; üretici teyidine kadar). Kural (second-brain 2026-09-11): yazı/ölçü
taşıyan görsel modele bırakılmaz, elle dizilir.
"""
import json
import re
import sys
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

HERE = Path(__file__).resolve().parent
L = json.loads((HERE.parent / "listing.json").read_text())
B, S, D = L["band"], L["stone"], L["description"]
assert (B["widthMm"], B["thicknessMm"], S["count"], S["sizeMm"], S["shape"], S["origin"]) == (7, 1.8, 5, "2.0", "round", "lab")
assert (L["sizes"]["from"], L["sizes"]["to"], L["sizes"]["step"]) == (4, 16, 0.5)
for phrase in ("about 7 mm wide and about 1.8 mm thick", "exactly five round lab grown diamonds, about 2 mm each",
               "narrow polished bevel along each edge and a thin groove just inside it", "fine brushed satin finish",
               "Greek key (meander) pattern of linked square spirals", "The Greek key ring: the pattern runs all the way "
               "around the band. It has no stones.", "US 4 to US 16, including half sizes",
               "Two solid gold rings in 10K, 14K or 18K, in yellow, white or rose gold"):
    assert phrase in D, phrase

W, H = 2400, 1792
BG, INK, SOFT, RULE = (245, 242, 237), (42, 40, 38), (122, 116, 108), (222, 216, 207)
YG, YG_EDGE, YG_HI, YG_SHADE = (214, 182, 118), (150, 118, 62), (238, 216, 168), (182, 148, 88)
BRUSH_A, BRUSH_B = (206, 178, 122), (199, 170, 113)
STONE, FACET = (229, 234, 239), (160, 170, 182)


def font(paths, size):
    for p in paths:
        try:
            return ImageFont.truetype(p, size)
        except OSError:
            continue
    return ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf", size)


SERIF = ["/root/.fonts/Prata-Regular.ttf", "/usr/share/fonts/truetype/dejavu/DejaVuSerif.ttf"]
SANS = ["/usr/share/fonts/opentype/inter/Inter-Regular.otf"]
SANS_M = ["/usr/share/fonts/opentype/inter/Inter-Medium.otf"]
F_TITLE, F_SUB, F_LABEL, F_DIM, F_KEY, F_VAL, F_FOOT = (
    font(SERIF, 92), font(SANS, 34), font(SANS_M, 30), font(SANS, 28), font(SANS_M, 31), font(SANS, 31),
    font(SANS, 26))

img = Image.new("RGB", (W, H), BG)
d = ImageDraw.Draw(img)
boxes = []  # yazı kutuları: çakışma kapısı


def text(xy, s, f, fill=INK, anchor="la"):
    d.text(xy, s, font=f, fill=fill, anchor=anchor)
    boxes.append((s, d.textbbox(xy, s, font=f, anchor=anchor)))


def dim_h(x0, x1, y, label, tick=14, below=False):
    d.line([(x0, y), (x1, y)], fill=SOFT, width=2)
    for x in (x0, x1):
        d.line([(x, y - tick), (x, y + tick)], fill=SOFT, width=2)
    text(((x0 + x1) / 2, y + 24 if below else y - 22), label, F_DIM, SOFT, "ma" if below else "ms")


def dim_v(x, y0, y1, label, tick=14):
    d.line([(x, y0), (x, y1)], fill=SOFT, width=2)
    for y in (y0, y1):
        d.line([(x - tick, y), (x + tick, y)], fill=SOFT, width=2)
    text((x + 26, (y0 + y1) / 2), label, F_DIM, SOFT, "lm")


# ---- başlık
SUB = "Two matching solid gold bands: a Greek key ring and a five-stone ring with lab grown diamonds"
text((150, 120), "The details", F_TITLE)
text((154, 250), SUB, F_SUB, SOFT)
d.line([(150, 318), (W - 150, 318)], fill=RULE, width=2)

# ---- (1) iki yüzüğün dış yüzü, düz açılmış (1 mm = 42 px)
K = 42
LEN = 32.0
BEVEL, G0, G1 = 0.7, 0.8, 1.05            # pah, oluk başı/sonu (mm, kenardan)
UNIT = 4.5                                 # anahtar birimi (mm)
u = UNIT / 4                               # birim ızgarası: 4 u genişlik, 3 u yükseklik
ZONE = B["widthMm"] - 2 * G1
MARGIN = (ZONE - 3 * u) / 2
assert abs(ZONE - 4.9) < 1e-9 and MARGIN > 0.5, (ZONE, MARGIN)
PANEL_L, PANEL_W, GAP = 11.0, 2.5, 1.5
PITCH = PANEL_L / S["count"]               # 2,2 mm yuva
assert abs(PITCH - 2.2) < 1e-9 and float(S["sizeMm"]) < PITCH
SIDE = (LEN - PANEL_L - 2 * GAP) / 2
assert abs(SIDE - 2 * UNIT) < 1e-9, SIDE   # taşlı yüzükte her yanda tam iki birim desen
X0 = 150
mm = lambda v: v * K

# Tek dönüşlü kenetli kanca, sürekli çizgi (y yukarı, birim içinde u ızgarası):
# (0,0)→(0,3)→(3,3)→(3,1)→(2,1)→(2,2)→(1,2)→(1,0)→(4,0); kesişme yok, (4,0) bir sonraki birimin başı.
UNIT_PTS = [(0, 0), (0, 3), (3, 3), (3, 1), (2, 1), (2, 2), (1, 2), (1, 0), (4, 0)]


def key_run(y_top, x_from_mm, x_to_mm, phase_mm=0.0):
    """x_from..x_to arasına desen çizer (strip içi mm koordinatı); kırpma dikdörtgenle yapılır."""
    zone_bottom = y_top + mm(B["widthMm"] - G1 - MARGIN)
    layer = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    ld = ImageDraw.Draw(layer)
    start = x_from_mm - ((x_from_mm - phase_mm) % UNIT)
    x = start
    while x < x_to_mm:
        pts = [(X0 + mm(x + px * u), zone_bottom - mm(py * u)) for px, py in UNIT_PTS]
        ld.line(pts, fill=YG_EDGE + (255,), width=9, joint="curve")
        x += UNIT
    mask = Image.new("L", (W, H), 0)
    ImageDraw.Draw(mask).rectangle([X0 + mm(x_from_mm), y_top + mm(G1), X0 + mm(x_to_mm), y_top + mm(B["widthMm"] - G1)], fill=255)
    img.paste(layer, (0, 0), Image.composite(layer, Image.new("RGBA", (W, H)), mask).split()[3])


def strip(y_top):
    x1 = X0 + mm(LEN)
    y1 = y_top + mm(B["widthMm"])
    d.rectangle([X0, y_top, x1, y1], fill=YG)
    for yy in range(int(y_top + mm(G1)), int(y1 - mm(G1)), 4):          # fırçalı yüz: bant boyunca ince çizgiler
        d.line([(X0 + 2, yy), (x1 - 2, yy)], fill=BRUSH_A if (yy // 4) % 2 else BRUSH_B, width=2)
    for a, b in ((0, BEVEL), (B["widthMm"] - BEVEL, B["widthMm"])):        # cilalı pahlar
        d.rectangle([X0, y_top + mm(a), x1, y_top + mm(b)], fill=YG_HI)
    for g in (G0, B["widthMm"] - G1):                                       # ince oluklar
        d.rectangle([X0, y_top + mm(g), x1, y_top + mm(g + (G1 - G0))], fill=YG_SHADE)
    d.rectangle([X0, y_top, x1, y1], outline=YG_EDGE, width=3)
    return x1, y1


# Yunan anahtarlı yüzük
YA = 430
xa1, ya1 = strip(YA)
key_run(YA, 0.0, LEN, phase_mm=0.25)
d.rectangle([X0, YA, xa1, ya1], outline=YG_EDGE, width=3)
text((X0, YA - 26), "Greek key ring", F_LABEL, INK, "ls")
ux0 = X0 + mm(0.25 + 3 * UNIT)
dim_h(ux0, ux0 + mm(UNIT), YA - 46, f"repeats about every {UNIT:g} mm")
dim_v(xa1 + 34, YA, ya1, f"{B['widthMm']:g} mm")

# Beş taşlı yüzük
YB = YA + mm(B["widthMm"]) + 105
xb1, yb1 = strip(YB)
key_run(YB, 0.0, SIDE)
key_run(YB, LEN - SIDE, LEN, phase_mm=LEN - SIDE)
px0, px1 = SIDE + GAP, SIDE + GAP + PANEL_L
py0 = (B["widthMm"] - PANEL_W) / 2
d.rectangle([X0 + mm(px0), YB + mm(py0), X0 + mm(px1), YB + mm(py0 + PANEL_W)], fill=YG_HI, outline=YG_EDGE, width=3)
stone_mm = float(S["sizeMm"])
cy = YB + mm(B["widthMm"] / 2)
stone_tops = []
for i in range(S["count"]):
    sx = X0 + mm(px0 + PITCH * (i + 0.5))
    half = mm(PITCH) / 2 - 5
    d.rectangle([sx - half, cy - half, sx + half, cy + half], outline=YG_EDGE, width=2)            # kare yuva
    r = mm(stone_mm) / 2
    d.ellipse([sx - r, cy - r, sx + r, cy + r], fill=STONE, outline=FACET, width=2)
    t = r * 0.5
    d.polygon([(sx - t, cy), (sx, cy - t), (sx + t, cy), (sx, cy + t)], outline=FACET)        # tabla
    for bx in (-1, 1):                                                                        # köşe boncukları
        for by in (-1, 1):
            cx_, cy_ = sx + bx * (half - 7), cy + by * (half - 7)
            d.ellipse([cx_ - 5, cy_ - 5, cx_ + 5, cy_ + 5], fill=YG_HI, outline=YG_EDGE, width=1)
    stone_tops.append((sx, cy - r))
d.rectangle([X0, YB, xb1, yb1], outline=YG_EDGE, width=3)
text((X0, YB - 26), "Five-stone ring", F_LABEL, INK, "ls")
lx, ly = stone_tops[3][0] + 260, YB - 40
d.line([(lx - 8, ly + 6), stone_tops[3]], fill=SOFT, width=2)
text((lx, ly), f"five stones, about {stone_mm:g} mm each", F_DIM, SOFT, "ls")
text(((X0 + xb1) / 2, yb1 + 44), "The outer face of each band, laid flat", F_LABEL, INK, "ma")

# ---- (2) bant kesiti (1 mm = 60 px): 7,0 × 1,8 mm, üst köşelerde 0,5 mm 45° pah, her pahın içinde ince oluk
Q = 60
w, t, c = B["widthMm"] * Q, B["thicknessMm"] * Q, 0.5 * Q
x0, y0 = 1760, 700
x1, y1 = x0 + w, y0 + t
gw, gd, gi = 0.25 * Q, 0.18 * Q, 0.8 * Q   # oluk genişliği, derinliği, kenardan uzaklığı
poly = [(x0, y1), (x0, y0 + c), (x0 + c, y0),
        (x0 + gi, y0), (x0 + gi + gw / 2, y0 + gd), (x0 + gi + gw, y0),
        (x1 - gi - gw, y0), (x1 - gi - gw / 2, y0 + gd), (x1 - gi, y0),
        (x1 - c, y0), (x1, y0 + c), (x1, y1)]
d.polygon(poly, fill=YG, outline=YG_EDGE)
d.line(poly + [poly[0]], fill=YG_EDGE, width=3)
d.line([(x0 + 8, y1 - 10), (x1 - 8, y1 - 10)], fill=YG_HI, width=4)    # cilalı iç
d.line([(x0 + gi + gw + 4, y0 - 34), (x1 - gi - gw - 4, y0 - 34)], fill=SOFT, width=2)
for xx in (x0 + gi + gw + 4, x1 - gi - gw - 4):
    d.line([(xx, y0 - 46), (xx, y0 - 22)], fill=SOFT, width=2)
text(((x0 + x1) / 2, y0 - 56), "brushed face", F_DIM, SOFT, "ms")
dim_h(x0, x1, y1 + 54, f"{B['widthMm']:g} mm", below=True)
dim_v(x1 + 44, y0, y1, f"{B['thicknessMm']:g} mm")
assert x1 + 44 + 26 + d.textlength(f"{B['thicknessMm']:g} mm", font=F_DIM) < W - 40, "kesit ölçüsü taşıyor"
text(((x0 + x1) / 2, y1 + 150), "Cross-section of each band", F_LABEL, INK, "ma")
text(((x0 + x1) / 2, y1 + 200), "Polished bevels, a thin groove inside each.", F_DIM, SOFT, "ma")

# ---- künye: iki sütun, sütun başına dört satır
RULE_Y = 1240
rows = [
    ("Metal", "Solid 10K, 14K or 18K gold"),
    ("Colors", "Yellow, white or rose gold, both alike"),
    ("Set", "Two rings, same karat and color"),
    ("Stones", f"Five round lab grown diamonds, about {stone_mm:g} mm"),
    ("Pattern", "Greek key cut into the brushed face"),
    ("Band", f"About {B['widthMm']:g} mm wide and {B['thicknessMm']:g} mm thick"),
    ("Sizes", f"US {L['sizes']['from']} to US {L['sizes']['to']} for each ring, half sizes"),
    ("Finish", "Brushed face, polished bevels and inside"),
]
d.line([(150, RULE_Y), (W - 150, RULE_Y)], fill=RULE, width=2)
for i, (k, v) in enumerate(rows):
    col, r = divmod(i, 4)
    x, y = 150 + col * 1080, RULE_Y + 56 + r * 80
    right_edge = (150 + 1080 - 40) if col == 0 else (W - 150)
    assert x + 190 + d.textlength(v, font=F_VAL) <= right_edge, f"taşan satır: {v}"
    text((x, y), k, F_KEY)
    text((x + 190, y), v, F_VAL, SOFT)
FOOT = "Drawings show the proportions of the design; sizes are approximate. The stones are on one ring only."
text((150, H - 96), FOOT, F_FOOT, SOFT)
assert 150 + d.textlength(FOOT, font=F_FOOT) < W - 150

# ---- kapılar: yazılar çakışmaz, çizimler künyeye binmez; FTC niteleyicisi, karat/gram/moissanite yok
for i in range(len(boxes)):
    for j in range(i + 1, len(boxes)):
        a, b = boxes[i][1], boxes[j][1]
        assert a[2] <= b[0] or b[2] <= a[0] or a[3] <= b[1] or b[3] <= a[1], ("yazı çakışması", boxes[i][0], boxes[j][0])
assert yb1 + 44 + 40 < RULE_Y and y1 + 200 + 40 < RULE_Y, "çizim yazıları künyeye biniyor"
assert xb1 + 34 + 26 + d.textlength(f"{B['widthMm']:g} mm", font=F_DIM) < x0 - 20, "7 mm ölçüsü kesite biniyor"
words = " ".join(v for _, v in rows) + " " + SUB + " " + FOOT + f" five stones, about {stone_mm:g} mm each"
assert not re.search(r"(?<!lab grown )\bdiamonds?\b", words, re.I)
assert not re.search(r"\bct\b|carat|moissanite|gram|comfort|resiz", words, re.I)

out = Path(sys.argv[1]) if len(sys.argv) > 1 else HERE / "spec_card.png"
img.save(out)
print(f"wrote {out} {img.size}")
