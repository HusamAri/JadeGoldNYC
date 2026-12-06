"""EON lab-grown fiyat modeli: 01 Double Shared Prong (2026-11-04), 02 Vertical Baguette (2026-11-07),
03 Flush Round (2026-11-08), 04 Hammered Star (2026-11-10), 05 Half Eternity Pavé (2026-11-11),
06 Princess Channel (2026-11-13), 07 Two-Tone Milgrain Channel, 08 Double Pear (2026-11-14), 09 Satin Diamond Edge
(2026-11-21), 10 Greek Key Wedding Band Set (2026-12-05, `gks`).

Run: python3 -I docs/eon/lab-grown/price_model.py        (01 DSP, çıktısı 2026-11-04 ile birebir)
     python3 -I docs/eon/lab-grown/price_model.py vb     (02 Vertical Baguette)
     python3 -I docs/eon/lab-grown/price_model.py fr     (03 Flush Round)
     python3 -I docs/eon/lab-grown/price_model.py hs     (04 Hammered Star)
     python3 -I docs/eon/lab-grown/price_model.py hep    (05 Half Eternity Pavé)
     python3 -I docs/eon/lab-grown/price_model.py pc     (06 Princess Channel)

Girdi: üreticinin el yazısı notu (Model 1: 2,40 mm round, US7 toplam 0,8 ct, 13 taş, 14K $550,
taş takma $4) + canlı spot. Perakende formülü lib/pricing-engine/eon-cost.ts 457-472'nin birebir
kopyasıdır (engine = round(landed × çarpan); liste = ceil(engine / vitrin, 5); en kötü Offsite'ta
model-net kâr ≥ $50 olana dek +5). JS Math.round = floor(x + 0,5); Python round() banker's olduğu
için kullanılmaz.
"""
import math
import sys

SPOT = 4065.80            # gold-api.com, 2026-11-04 18:31 UTC (canlı); pricing_config 4399.90 (Ağustos, bayat)
TROY = 31.1035
PURITY = {"10K": 0.417, "14K": 0.585, "18K": 0.75}
DENS = {"10K": 0.892, "14K": 1.0, "18K": 1.137}      # alaşım yoğunluğu, 14K'ya oran (docs/artifact-studio/maker_cost.py)
PACK, SHIP, FIX = 8, 22, 0.45
MULT_NARROW = 1.55        # 2-7 mm dar bant; 2,75 mm bu band
MIN_PROFIT = 50
MAKER_14K_ALL_IN = 550    # üretici, US7, 13 taş dahil (bağımsız model okudu: ~$529)
STONES, SETTING_EACH = 13, 4

js_round = lambda x: math.floor(x + 0.5)
melt = lambda k: SPOT / TROY * PURITY[k]


def retail(landed, mult, sale):
    engine = js_round(landed * mult)
    lst = math.ceil((engine / sale - 1e-12) / 5) * 5
    prof = lambda L: 0.905 * (L * sale) - min(0.15 * L * sale, 100) - FIX - landed
    while prof(lst) < MIN_PROFIT:
        lst += 5
    return engine, lst, js_round(lst * sale), js_round(prof(lst))


floor_std = lambda landed: js_round((landed + FIX) / 0.895)
floor_offsite = lambda landed: js_round((landed + FIX) / 0.745)


def geom_g(w, thick, us, karat, fill=0.90, stone_void=0.88):
    """Bant gramı: iç çap 11,63 + 0,8128×US; orta çevre × kesit × doluluk; taş yuvaları %12 metal alır."""
    d = 11.63 + 0.8128 * us
    return w * thick * fill * math.pi * (d + thick) * stone_void / 1000 * 13.0 * DENS[karat]


def dsp():
    print(f"spot {SPOT}: melt 14K ${melt('14K'):.2f}/g  18K ${melt('18K'):.2f}/g")
    g7 = geom_g(2.75, 2.5, 7, "14K")
    indep = g7 * melt("14K") + 60 + 80 + STONES * SETTING_EACH
    print(f"US7 gram ~{g7:.2f} g -> altın ${g7*melt('14K'):.0f} + işçilik ~60 + taş 0,78 ct ~80 + takma {STONES*SETTING_EACH} = ${indep:.0f}  (üretici ${MAKER_14K_ALL_IN})")

    readings = {
        "A: $550 her şey dahil": MAKER_14K_ALL_IN,
        "B: $550 + takma 13x4": MAKER_14K_ALL_IN + STONES * SETTING_EACH,
        "C: $550 + takma + taş ~80": MAKER_14K_ALL_IN + STONES * SETTING_EACH + 80,
    }
    for sale, label in [(0.75, "vitrin %25"), (0.65, "vitrin %35 (12 Ekim'den beri ölçülen)"), (1.0, "indirim dışı")]:
        print(f"\n-- {label} --")
        for name, maker in readings.items():
            landed = maker + PACK + SHIP
            eng, lst, s, p = retail(landed, MULT_NARROW, sale)
            print(f"  {name:28s} landed {landed:4d}  liste {lst:5d}  alıcı {s:4d}  kâr(en kötü Offsite) {p:4d}  taban std {floor_std(landed)} / offsite {floor_offsite(landed)}")

    print("\n-- beden duyarlılığı, okuma A, alıcı $900, taş sayısı sabit 13 --")
    for us in [4, 7, 10, 13]:
        gold = geom_g(2.75, 2.5, us, "14K") * melt("14K")
        landed = MAKER_14K_ALL_IN + (gold - g7 * melt("14K")) + PACK + SHIP
        prof = 0.905 * 900 - 100 - FIX - landed
        print(f"  US{us:2d}: altın farkı {gold - g7*melt('14K'):+5.0f}  landed {landed:4.0f}  kâr@900 en kötü Offsite {prof:4.0f}")

    g18 = geom_g(2.75, 2.5, 7, "18K")
    landed18 = MAKER_14K_ALL_IN + (g18 * melt("18K") - g7 * melt("14K")) + PACK + SHIP
    eng, lst, s, p = retail(landed18, MULT_NARROW, 0.75)
    print(f"\n18K türetilmiş (yalnız altın payı ölçeklenir, taş/işçilik sabit): landed {landed18:.0f} -> liste {lst} alıcı {s} (üretici teklifi yok, TÜRETİLMİŞ)")


# ---- 02 Vertical Baguette (2026-11-07) -------------------------------------------------------
# Üretici notu Model 2 (birebir): "6 mm için Baguette. Minimum 2.20 mm thickness. Minimum 6 mm.
# 0.35 ct 6×2 taş ölçüsü. 8½ size 11,5 gram. taş fiyat 280$ 1 ct. 1150$. taş takma 10$"
# + WhatsApp 2026-11-07: "abi bizim ki 6mm" / "liste de 2 numara da hesabi yaziyor".
SPOT_VB = 4072.10          # gold-api.com 2026-11-07 09:34 UTC
VB_G85 = 11.5              # üreticinin kendi gramı: 6 × 2,20 mm, US 8½
VB_USD_G = 100.0           # üreticinin 14K liste fiyatı, işçilik dahil (maker_cost.py konvansiyonu)
VB_STONE_CT, VB_STONE_USD_CT, VB_SETTING = 0.35, 280.0, 10
VB_SIZES = [4, 5, 6, 7, 8, 8.5, 9, 10, 11, 12, 13, 14, 15, 16]


def vb_g(us):
    """Üreticinin bant listesinin beden eğrisi (maker_cost.list_g14), US 8½'te 11,5 g'a sabitlenmiş."""
    shape = lambda s: 0.836 + 0.0515 * s
    return VB_G85 * shape(us) / shape(8.5)


def vb_cost(us, reading):
    g = vb_g(us)
    if reading == "B":     # konvansiyon: gram × $100 (altın + işçilik), taş ve takma üstüne
        return g * VB_USD_G + VB_STONE_CT * VB_STONE_USD_CT + VB_SETTING
    return 1150 + (g - VB_G85) * VB_USD_G   # A: $1.150 her şey dahil, bedenle yalnız gram oynar


def vb():
    m14 = SPOT_VB / TROY * PURITY["14K"]
    lg = 6 * (0.836 + 0.0515 * 8.5) * 2.2 / 1.5
    print(f"spot {SPOT_VB}: melt 14K ${m14:.2f}/g; üretici $100/g içinde işçilik ~${VB_USD_G - m14:.2f}/g")
    print(f"üretici listesi formülü 6 mm × 2,2 mm US 8½: {lg:.2f} g (üretici 11,5 g, {11.5 / lg - 1:+.1%});"
          f" 11,5 × $100 = ${VB_G85 * VB_USD_G:.0f} (notta $1.150)")
    print(f"taş {VB_STONE_CT} ct × ${VB_STONE_USD_CT:.0f}/ct = ${VB_STONE_CT * VB_STONE_USD_CT:.0f}; takma ${VB_SETTING}")
    print("\n-- US 8½, iki okuma --")
    lists = {}
    for r, name in [("B", "B: gram×$100 + taş + takma (konvansiyon)"), ("A", "A: $1.150 her şey dahil")]:
        landed = vb_cost(8.5, r) + PACK + SHIP
        for sale, lbl in [(0.75, "%25"), (0.65, "%35"), (1.0, "indirimsiz")]:
            eng, lst, s, p = retail(landed, MULT_NARROW, sale)
            if sale == 0.75:
                lists[r] = lst
            print(f"  {name:42s} landed {landed:6.0f}  {lbl:10s} engine {eng}  liste {lst}  alıcı {s}  kâr(en kötü Offsite) {p}")
    print("\n-- tek fiyat (US 8½ motoru), bedene göre kâr, en kötü Offsite --")
    for r in ("B", "A"):
        lst = lists[r]
        for sale in (0.75, 0.65):
            row = []
            for us in VB_SIZES:
                landed = vb_cost(us, r) + PACK + SHIP
                buyer = lst * sale
                row.append(f"US{us:g} {0.905 * buyer - min(0.15 * buyer, 100) - FIX - landed:+.0f}")
            print(f"  {r} liste {lst} @ {1 - sale:.0%}: " + "  ".join(row))
    print("\n-- beden başına motor (B, %25): liste --")
    print("  " + "  ".join(f"US{us:g} {retail(vb_cost(us, 'B') + PACK + SHIP, MULT_NARROW, 0.75)[1]}" for us in VB_SIZES))
    print("  gram: " + "  ".join(f"US{us:g} {vb_g(us):.2f}" for us in VB_SIZES))

    print("\n-- 01 DSP (canlı, alıcı $900 @ %25) kapsam duyarlılığı: Model 2'nin gram×$100 aritmetiği DSP'ye uygulanırsa --")
    for name, maker in [("A $550 her şey dahil", 550), ("B + takma 13×$4", 602),
                        ("C + taş 0,78 ct × ~$100/ct", 680), ("C' + taş 0,78 ct × $280/ct (Model 2 oranı)", 820)]:
        landed = maker + PACK + SHIP
        p_off = 0.905 * 900 - min(0.15 * 900, 100) - FIX - landed
        p_std = 0.905 * 900 - FIX - landed
        print(f"  {name:44s} landed {landed}  kâr std {p_std:+.0f}  en kötü Offsite {p_off:+.0f}")


# ---- 03 Flush Round (2026-11-08) -------------------------------------------------------------
# Sahibin referansı etsy.com/listing/4512052520 (AarsanJewels, Hindistan, moissanite; okuma 2026-11-08,
# Google çeviri vekili; Etsy konteynere 403): 6,00 × 1,50 mm, fırçalanmış yüz, iki cilalı faset kenar, tek
# cilalı kanal (merkez dışı), 0,10 (±0,05) ct round brilliant flush (gypsy). Fotoğraflarda taş (kenarlığıyla)
# bant genişliğinin ~1/3'ü, yani ~2,0 mm (≈0,03 ct): ilan edilen 0,10 ct (3 mm) 1,5 mm duvara flush oturmaz
# (derinlik ~1,8 mm). Üretici teklifi YOK: maliyet üreticinin bant listesinden (maker_cost.list_g14, tam
# dikdörtgen kesit) + taş + takma. Faset + kanal ~%5 metal alır (US 8½'te ~$38); o pay ince işçilik
# (kanal, faset cilası) için tampon olarak maliyette bırakıldı.
SPOT_FR = 4072.10          # gold-api.com 2026-11-08 20:10 UTC (hafta sonu; 11-07 ile aynı)
FR_W, FR_T = 6.0, 1.5
FR_STONE_MM, FR_STONE_CT = 2.0, 0.03
FR_STONE_USD = 20          # bilinen tek lab oranı $280/ct (Model 2) → 0,03 ct $8,40; tek taş için $20 (kalibre değil)
FR_SETTING = 10            # Model 2'nin flush takma ücreti, taş başı
FR_SIZES = [4, 5, 6, 7, 8, 8.5, 9, 10, 11, 12, 13, 14, 15, 16]
FR_LISTS = [1600, 1705, 1780, 1800]


def fr_g(us):
    """Üreticinin 14K bant listesi: genişlik × (0,836 + 0,0515 × US) × kalınlık / 1,5."""
    return FR_W * (0.836 + 0.0515 * us) * FR_T / 1.5


def fr_cost(us):
    return fr_g(us) * VB_USD_G + FR_STONE_USD + FR_SETTING


def fr_profit(buyer, us):
    return 0.905 * buyer - min(0.15 * buyer, 100) - FIX - (fr_cost(us) + PACK + SHIP)


def fr():
    m14 = SPOT_FR / TROY * PURITY["14K"]
    g85 = fr_g(8.5)
    print(f"spot {SPOT_FR}: melt 14K ${m14:.2f}/g; üretici $100/g içinde işçilik ~${VB_USD_G - m14:.2f}/g")
    print(f"gram (liste, tam kesit) US 8½ {g85:.2f} g; faset 2 × 0,6 mm + kanal 0,3 × 0,3 mm ≈ %5 → ~{g85 * 0.95:.2f} g")
    print(f"taş {FR_STONE_MM} mm ≈ {FR_STONE_CT} ct: $280/ct ile ${FR_STONE_CT * 280:.2f}, ${FR_STONE_USD} yazıldı; takma ${FR_SETTING}")
    landed = fr_cost(8.5) + PACK + SHIP
    print(f"\n-- US 8½: maliyet ${fr_cost(8.5):.2f}  landed ${landed:.2f} --")
    for sale, lbl in [(0.75, "%25"), (0.65, "%35"), (1.0, "indirimsiz")]:
        eng, lst, s, p = retail(landed, MULT_NARROW, sale)
        print(f"  {lbl:10s} engine {eng}  liste {lst}  alıcı {s}  kâr(en kötü Offsite) {p}")
    worst = fr_cost(FR_SIZES[-1]) + PACK + SHIP
    need = (MIN_PROFIT + 100 + FIX + worst) / 0.905          # alıcı ≥ 1000 → Offsite tavanı $100
    floor_list = math.ceil((need / 0.75 - 1e-12) / 5) * 5
    print(f"  tek fiyatta US {FR_SIZES[-1]:g} de ≥ ${MIN_PROFIT} kalsın (%25): liste ≥ {floor_list} (alıcı {floor_list * 0.75:.2f})")
    print("\n-- tek fiyat, bedene göre kâr (en kötü Offsite) --")
    for lst in FR_LISTS:
        for sale in (0.75, 0.65):
            buyer = lst * sale
            row = "  ".join(f"US{us:g} {fr_profit(buyer, us):+.0f}" for us in FR_SIZES)
            print(f"  liste {lst} @ {1 - sale:.0%} (alıcı {buyer:.2f}): {row}")
    print("\n-- beden başına motor (%25): liste --")
    print("  " + "  ".join(f"US{us:g} {retail(fr_cost(us) + PACK + SHIP, MULT_NARROW, 0.75)[1]}" for us in FR_SIZES))
    print("  gram: " + "  ".join(f"US{us:g} {fr_g(us):.2f}" for us in FR_SIZES))


# ---- 04 Hammered Star (2026-11-10) -----------------------------------------------------------
# Sahibin referansı etsy.com/listing/4581494716 (BRIARLORE, San Marino CA, 925 gümüş + moissanite, $175,81;
# okuma 2026-11-10, Google çeviri vekili): "Band Width About 5 mm", iki round brilliant "starburst" (yıldız)
# yuvalı taş "About 2.3 mm each", "0.08 ctw DEW", her yüz dövme dokulu. Fotoğraflarda (ref01 önden, ref05
# parmakta) taş bant genişliğinin 0,27-0,33'ü, yani ~1,4-1,6 mm; yıldızın uçtan uca açıklığı 3,5-4,1 mm
# (genişliğin ~%75'i). 2,3 mm (derinlik ~1,4 mm) 1,5 mm duvara güvenle oturmaz; 1,5 mm (derinlik ~0,9 mm)
# oturur. Tasarım: 5 × 1,5 mm (EON tek renk bant kalınlığı), DÖRT 1,5 mm taş, bant çevresinde eşit aralıklı
# (çeyrek tur, 90°): sahip 2026-11-10, hero v1'den sonra "taşlar 4 adet eşit aralıkta konumlanmış olmalı".
# Referansın önden fotoğrafı (ref01, ±~40°) bununla tutarlı: önden bakınca dört yıldızın ikisi görünür.
# Üretici teklifi YOK: maliyet üreticinin bant listesi (tam kesit; dövme izleri ~%5 metal alır, US 8½'te
# ~$32, tampon olarak bırakıldı) + taş + yıldız takma (flush ücreti + ışın oyması) + dövme işçiliği.
SPOT_HS = 4023.50          # gold-api.com 2026-11-10 17:19 UTC
HS_W, HS_T = 5.0, 1.5
HS_STONES, HS_STONE_MM, HS_STONE_CT_EACH = 4, 1.5, 0.013   # 2026-11-10 sahip: 2 → 4, eşit aralıklı
HS_STONE_USD_EACH = 10     # $280/ct × 0,013 ct = $3,64; taş başı $10 yazıldı (kalibre değil)
HS_SETTING_EACH = 10       # Model 2'nin flush takma ücreti, taş başı
HS_ENGRAVE_EACH = 10       # yıldızın 8 ışını, taş başı (kalibre değil)
HS_TEXTURE = 30            # dövme doku işçiliği, halka başı (kalibre değil)
HS_SIZES = [4, 5, 6, 7, 8, 8.5, 9, 10, 11, 12, 13, 14, 15, 16]
HS_LISTS = [1700, 1800, 1900, 2100]
HS_EON_PLAIN_HAMMERED_5MM_US85 = 2005   # EON 4565377715 GLD-R-1013-14-05-085 liste (5,43 g), 2026-11-10 panel


def hs_g(us):
    """Üreticinin 14K bant listesi: genişlik × (0,836 + 0,0515 × US) × kalınlık / 1,5."""
    return HS_W * (0.836 + 0.0515 * us) * HS_T / 1.5


def hs_extras():
    return HS_STONES * (HS_STONE_USD_EACH + HS_SETTING_EACH + HS_ENGRAVE_EACH) + HS_TEXTURE


def hs_cost(us):
    return hs_g(us) * VB_USD_G + hs_extras()


def hs_profit(buyer, us):
    return 0.905 * buyer - min(0.15 * buyer, 100) - FIX - (hs_cost(us) + PACK + SHIP)


def hs():
    m14 = SPOT_HS / TROY * PURITY["14K"]
    g85 = hs_g(8.5)
    print(f"spot {SPOT_HS}: melt 14K ${m14:.2f}/g; üretici $100/g içinde işçilik ~${VB_USD_G - m14:.2f}/g")
    print(f"gram (liste, tam kesit) US 8½ {g85:.2f} g; dövme izleri ~%5 → ~{g85 * 0.95:.2f} g (fark ~${g85 * 0.05 * VB_USD_G:.0f} tampon)")
    print(f"taş {HS_STONES} × {HS_STONE_MM} mm ≈ {HS_STONES * HS_STONE_CT_EACH:.3f} ct: $280/ct ile ${HS_STONES * HS_STONE_CT_EACH * 280:.2f},"
          f" ${HS_STONES * HS_STONE_USD_EACH} yazıldı; yıldız takma {HS_STONES} × (${HS_SETTING_EACH} + ışın ${HS_ENGRAVE_EACH});"
          f" dövme ${HS_TEXTURE}; ekler toplamı ${hs_extras()}")
    landed = hs_cost(8.5) + PACK + SHIP
    print(f"\n-- US 8½: maliyet ${hs_cost(8.5):.2f}  landed ${landed:.2f} --")
    for sale, lbl in [(0.75, "%25"), (0.65, "%35"), (1.0, "indirimsiz")]:
        eng, lst, s, p = retail(landed, MULT_NARROW, sale)
        print(f"  {lbl:10s} engine {eng}  liste {lst}  alıcı {s}  kâr(en kötü Offsite) {p}")
    worst = hs_cost(HS_SIZES[-1]) + PACK + SHIP
    need = (MIN_PROFIT + 100 + FIX + worst) / 0.905          # alıcı ≥ 1000 → Offsite tavanı $100
    floor_list = math.ceil((need / 0.75 - 1e-12) / 5) * 5
    print(f"  tek fiyatta US {HS_SIZES[-1]:g} de ≥ ${MIN_PROFIT} kalsın (%25): liste ≥ {floor_list} (alıcı {floor_list * 0.75:.2f})")
    print(f"  EON düz dövme 14K 5 mm US 8½ (4565377715): liste {HS_EON_PLAIN_HAMMERED_5MM_US85} → %25 ile alıcı {HS_EON_PLAIN_HAMMERED_5MM_US85 * 0.75:.2f}")
    print("\n-- tek fiyat, bedene göre kâr (en kötü Offsite) --")
    for lst in HS_LISTS:
        for sale in (0.75, 0.65):
            buyer = lst * sale
            row = "  ".join(f"US{us:g} {hs_profit(buyer, us):+.0f}" for us in HS_SIZES)
            print(f"  liste {lst} @ {1 - sale:.0%} (alıcı {buyer:.2f}): {row}")
    print("\n-- beden başına motor (%25): liste --")
    print("  " + "  ".join(f"US{us:g} {retail(hs_cost(us) + PACK + SHIP, MULT_NARROW, 0.75)[1]}" for us in HS_SIZES))
    print("  gram: " + "  ".join(f"US{us:g} {hs_g(us):.2f}" for us in HS_SIZES))


# ---- 05 Half Eternity Pavé, stone of your choice (2026-11-11) -----------------------------------
# Sahibin referansı etsy.com/listing/685259244 (NyFineJewelry / Nobel Yates, 5,0 yıldız 320 yorum; okuma 2026-11-11,
# Google çeviri vekili): "Natural Diamond or Moissanite Wedding Band: 18K Gold Half Eternity Ring", "Shank: 1.35 mm
# width, 1.35 mm thickness", "Approx. 1.49 g", round taşlar "Approx. 0.184ctw"; Gemstone varyasyonu Natural Diamond /
# Lab Grown Diamond / Moissanite, metal 10K/14K/18K × 3 renk + platin. 14K alıcı fiyatı (vitrin %25 sonrası):
# moissanite $336,75, lab +$36,75 → ~$373,50, doğal +$137 → ~$473,75. Fotoğraflarda (03 sarı, 09 beyaz önden) taş
# bant genişliğine eşit, ~1,3 mm; ön yarıda ~21 taş (US 6 civarı) → 21 × 0,009 = 0,19 ct, ilanla tutarlı.
# Sahip 2026-11-11: "new model all stone choices as specialization option" + listing'in taş tablosu (20 taş).
# Kişiselleştirme fiyatı DEĞİŞTİREMEZ (Etsy add_on_price yalnız isteğe bağlı text_input'ta), bu yüzden tek fiyat
# tablodaki EN PAHALI taşı da karşılamalı.
# Tasarım: 14K, 1,5 × 1,5 mm bant (EON standart kalınlığı; referans 1,35), üst yarıda tek sıra ~1,3 mm round taş,
# paylaşımlı mikro tırnak (shared prong micro pavé). Taş sayısı bedenle ölçeklenir: yarım çevre / 1,45 mm adım
# (taş 1,3 + tırnak 0,15) → US 4 19, US 8½ 23, US 16 30 (kötümser; üreticiye sorulur, sabit sayı da olabilir).
# Üretici teklifi YOK: gram × $100 (altın + işçilik) + taş başı takma $4 (DSP notu) + taş.
SPOT_HEP = 4003.70         # gold-api.com 2026-11-11 17:23 UTC
HEP_W, HEP_T = 1.5, 1.5
HEP_STONE_MM, HEP_STONE_CT = 1.3, 0.009   # standart round tablosu: 1,3 mm ≈ 0,009 ct
HEP_PITCH = 1.45           # taş 1,3 mm + paylaşımlı tırnak ~0,15 mm
HEP_SETTING_EACH = 4       # üreticinin DSP notu "taş takma $4" (2,4 mm taş için; mikro pavé için kalibre değil)
HEP_STONE_USD = {          # taş başı, 1,3 mm, kalibre değil (üreticinin bilinen tek lab oranı $280/ct)
    "lab_diamond": 0.009 * 280,       # varsayılan taş ve fotoğraflardaki taş
    "cap": 5.00,                      # en pahalı seçim: doğal salt & pepper (~$500/ct → $4,50), tanzanit ~$4
    "cheap": 0.50,                    # akik, gül kuvars, oniks
}
HEP_SIZES = [4, 5, 6, 7, 8, 8.5, 9, 10, 11, 12, 13, 14, 15, 16]
HEP_LISTS = [925, 1000, 1050, 1150]
HEP_REF_14K_BUYER = {"Moissanite": 336.75, "Lab Grown Diamond": 373.50, "Natural Diamond": 473.75}


def hep_g(us):
    """Üreticinin 14K bant listesi: genişlik × (0,836 + 0,0515 × US) × kalınlık / 1,5 (tam kesit; taş yuvaları
    metal alır, tırnaklar ekler: tampon olarak tam kesit tutulur)."""
    return HEP_W * (0.836 + 0.0515 * us) * HEP_T / 1.5


def hep_stones(us):
    """Üst yarıdaki taş sayısı: dış çevrenin yarısı / adım (iç çap 11,63 + 0,8128 × US)."""
    d = 11.63 + 0.8128 * us
    return js_round(math.pi * (d + 2 * HEP_T) / 2 / HEP_PITCH)


def hep_cost(us, tier="lab_diamond"):
    return hep_g(us) * VB_USD_G + hep_stones(us) * (HEP_STONE_USD[tier] + HEP_SETTING_EACH)


def hep_profit(buyer, us, tier):
    return 0.905 * buyer - min(0.15 * buyer, 100) - FIX - (hep_cost(us, tier) + PACK + SHIP)


def hep_floor(us, tier, sale=0.75):
    """En kötü Offsite'ta kâr ≥ MIN_PROFIT olan en düşük liste (5'in katı)."""
    lst = 5
    while hep_profit(lst * sale, us, tier) < MIN_PROFIT:
        lst += 5
    return lst


def hep():
    m14 = SPOT_HEP / TROY * PURITY["14K"]
    print(f"spot {SPOT_HEP}: melt 14K ${m14:.2f}/g; üretici $100/g içinde işçilik ~${VB_USD_G - m14:.2f}/g")
    print("beden  gram  taş  ct    lab-pırlanta maliyeti  en pahalı taşla")
    for us in HEP_SIZES:
        n = hep_stones(us)
        print(f"  US{us:<4g} {hep_g(us):.2f}  {n:3d}  {n * HEP_STONE_CT:.3f}  ${hep_cost(us):7.2f}             ${hep_cost(us, 'cap'):7.2f}")
    landed = hep_cost(8.5) + PACK + SHIP
    print(f"\n-- US 8½, lab-grown pırlanta: maliyet ${hep_cost(8.5):.2f}  landed ${landed:.2f} --")
    for sale, lbl in [(0.75, "%25"), (0.65, "%35"), (1.0, "indirimsiz")]:
        eng, lst, s, p = retail(landed, MULT_NARROW, sale)
        print(f"  {lbl:10s} engine {eng}  liste {lst}  alıcı {s}  kâr(en kötü Offsite) {p}")
    for tier in ("lab_diamond", "cap"):
        f = hep_floor(HEP_SIZES[-1], tier)
        print(f"  tek fiyatta US {HEP_SIZES[-1]:g} {tier} ≥ ${MIN_PROFIT} (%25): liste ≥ {f} (alıcı {f * 0.75:.2f})")
    print("  referans 14K alıcı (vitrin %25 sonrası): " + ", ".join(f"{k} ${v}" for k, v in HEP_REF_14K_BUYER.items()))
    print("\n-- tek fiyat, bedene ve taşa göre kâr (en kötü Offsite) --")
    for lst in HEP_LISTS:
        for sale in (0.75, 0.65):
            buyer = lst * sale
            for tier in ("lab_diamond", "cap"):
                row = "  ".join(f"US{us:g} {hep_profit(buyer, us, tier):+.0f}" for us in (4, 8.5, 13, 14, 15, 16))
                print(f"  liste {lst} @ {1 - sale:.0%} (alıcı {buyer:.2f}) {tier:11s}: {row}")
    print("\n-- beden başına motor (%25, lab-grown pırlanta): liste --")
    print("  " + "  ".join(f"US{us:g} {retail(hep_cost(us) + PACK + SHIP, MULT_NARROW, 0.75)[1]}" for us in HEP_SIZES))


# ---- 06 Princess Channel, nine stones (2026-11-13) ---------------------------------------------
# Sahibin referansı 25karats.com WB9262 "Classic 9 Stone Princes Cut Diamond Anniversary Band (1/2 ct.t.w.)"
# (okuma 2026-11-13: site Cloudflare 403, Google çeviri vekili 429, r.jina.ai okuyucu vekili 200): 14K, 9 princess
# 0,05 ct / 2×2 mm (toplam 0,45 ct), doğal GH/VS, kanal yuva, comfort fit, "Approximately 2.9 grams", $1.669.
# Fotoğraflarda (beyaz önden, sıranın ortası kameraya dik) taş 69 px = 2 mm; iki ray ~0,35-0,6 mm → bant ~3,0 mm.
# 2 mm princess'in derinliği ~1,4 mm (~%70): kanal en az ~1,7-1,8 mm et ister; 2,9 g ancak ~3,0 × 1,6 mm konfor
# kesimli bir bantla tutar. Tasarım: 3,0 × 1,8 mm (taş altında ~0,4 mm taban), sıra yalnız ön üstte (9 × 2 mm =
# 18 mm), iki ucu düz duvar, bedenle sabit 9 taş. Üretici teklifi YOK: gram × $100 (tam kesit; kanal ~0,7 g metal
# alır, tampon olarak maliyette bırakıldı) + taş + taş başı kanal takma.
SPOT_PC = 3887.87          # gold-api.com 2026-11-13 16:44 UTC
PC_W, PC_T = 3.0, 1.8
PC_STONES, PC_STONE_MM, PC_STONE_CT_EACH = 9, 2.0, 0.05
PC_STONE_USD_EACH = 0.05 * 280   # bilinen tek lab oranı $280/ct (Model 2) → $14 (kalibre değil)
PC_SETTING_EACH = 10       # Model 2'nin kanal (baget) takma ücreti; DSP'nin $4'ü tırnak içindi (kalibre değil)
PC_CHANNEL_G = 9 * 2.0 * 2.0 * 1.4 * 13.5 / 1000   # kanal boşluğu 18 × 2 × 1,4 mm, 14K 13,5 g/cm³ → ~0,68 g
PC_SIZES = [4, 5, 6, 7, 8, 8.5, 9, 10, 11, 12, 13, 14, 15, 16]
PC_LISTS = [1450, 1500, 1550, 1600]
PC_REF_NATURAL_14K = 1669  # 25karats WB9262 14K beyaz, doğal GH/VS, indirimsiz, 2026-11-13


def pc_g(us):
    """Üreticinin 14K bant listesi: genişlik × (0,836 + 0,0515 × US) × kalınlık / 1,5 (tam kesit)."""
    return PC_W * (0.836 + 0.0515 * us) * PC_T / 1.5


def pc_cost(us):
    return pc_g(us) * VB_USD_G + PC_STONES * (PC_STONE_USD_EACH + PC_SETTING_EACH)


def pc_profit(buyer, us):
    return 0.905 * buyer - min(0.15 * buyer, 100) - FIX - (pc_cost(us) + PACK + SHIP)


def pc_floor(us, sale=0.75):
    """En kötü Offsite'ta kâr ≥ MIN_PROFIT olan en düşük liste (5'in katı)."""
    lst = 5
    while pc_profit(lst * sale, us) < MIN_PROFIT:
        lst += 5
    return lst


def pc():
    m14 = SPOT_PC / TROY * PURITY["14K"]
    print(f"spot {SPOT_PC}: melt 14K ${m14:.2f}/g; üretici $100/g içinde işçilik ~${VB_USD_G - m14:.2f}/g")
    print(f"taş {PC_STONES} × {PC_STONE_MM} mm princess = {PC_STONES * PC_STONE_CT_EACH:.2f} ct: ${PC_STONES * PC_STONE_USD_EACH:.0f};"
          f" kanal takma {PC_STONES} × ${PC_SETTING_EACH}; kanal boşluğu ~{PC_CHANNEL_G:.2f} g (tampon)")
    print("beden  gram(tam)  gram(kanalsız)  maliyet")
    for us in PC_SIZES:
        print(f"  US{us:<4g} {pc_g(us):.2f}      {pc_g(us) - PC_CHANNEL_G:.2f}           ${pc_cost(us):.2f}")
    landed = pc_cost(8.5) + PACK + SHIP
    print(f"\n-- US 8½: maliyet ${pc_cost(8.5):.2f}  landed ${landed:.2f} --")
    for sale, lbl in [(0.75, "%25"), (0.65, "%35"), (1.0, "indirimsiz")]:
        eng, lst, s, p = retail(landed, MULT_NARROW, sale)
        print(f"  {lbl:10s} engine {eng}  liste {lst}  alıcı {s}  kâr(en kötü Offsite) {p}")
    for sale in (0.75, 0.65):
        f = pc_floor(PC_SIZES[-1], sale)
        print(f"  tek fiyatta US {PC_SIZES[-1]:g} ≥ ${MIN_PROFIT} (%{(1 - sale) * 100:.0f}): liste ≥ {f} (alıcı {f * sale:.2f})")
    print(f"  referans (doğal GH/VS, 14K, indirimsiz): ${PC_REF_NATURAL_14K}")
    print("\n-- tek fiyat, bedene göre kâr (en kötü Offsite) --")
    for lst in PC_LISTS:
        for sale in (0.75, 0.65):
            buyer = lst * sale
            row = "  ".join(f"US{us:g} {pc_profit(buyer, us):+.0f}" for us in (4, 7, 8.5, 12, 14, 16))
            print(f"  liste {lst} @ {1 - sale:.0%} (alıcı {buyer:.2f}): {row}")
    print("\n-- beden başına motor (%25): liste --")
    print("  " + "  ".join(f"US{us:g} {retail(pc_cost(us) + PACK + SHIP, MULT_NARROW, 0.75)[1]}" for us in PC_SIZES))


# ---- 07 Two-Tone Milgrain Channel (2026-11-13) --------------------------------------------------------------
# Girdi: sahibin 4 fotoğrafı (gerçek parça, atölye; 2026-11-13) + "10k 14k ve 18k 3 varyantlı". Tasarım: beyaz altın
# raylar, her rayın iç kenarında beyaz milgrain boncuk hattı (tam tur), arada kubbeli cilalı sarı altın orta; ön üstte
# sarı ortaya kesilmiş tek kanalda dokuz round taş kenar kenara, kanal son taşın biraz ötesinde yuvarlak uçla biter.
# Ölçü (fotoğraflardan, piksel oranı): taş / milgrain arası 0,56-0,59 (3 fotoğraf), taş / bant ~0,40, bant / dış çap
# 0,28-0,30 (iki asılı fotoğraf), taş / dış çap 0,116 (iki fotoğrafta aynı); dokuz taş çemberin ~üçte birini kaplar
# (yan fotoğrafta uç taşların kısalması ~117-130°). Numune bedeni bilinmiyor; erkek bedeni (dış çap ~23-24 mm) ile
# bant ~6,4-7,3 mm, taş ~2,7-2,8 mm. Tasarım: 7,0 mm, kubbe merkezde 2,0 mm (2,75 mm round ~1,68 mm derin), taş
# 2,75 mm ≈ 0,08 ct. Üretici teklifi YOK.
# Maliyet: iki okumanın YÜKSEĞİ, ayar ve beden başına:
#   (a) üretici konvansiyonu: 14K gram × $100 (altın + işçilik); 10K/18K $/g lib/gold-cost.ts derivePurchaseCentsPerGram
#       (metal spotla saflıkla ölçeklenir, 14K'nın işçilik primi sabit), gram × yoğunluk oranı (×0,892 / ×1,137);
#   (b) EON iki tonlu kuralı (CLAUDE.md, V4.laborTwoToneUsd): melt × 1,07 + $250 (V4 saflıkları 0,417/0,583/0,75).
# Gram tam dikdörtgen kesit (kanal ~2,1 g metal alır, tampon olarak maliyette kalır), + 9 taş + 9 kanal takma.
SPOT_TMC = 3883.17         # gold-api.com 2026-11-13 19:12 UTC
TMC_SPECS = {              # genişlik, kubbe kalınlığı, taş mm, taş ct (tasarım 7 mm; 6 mm alternatif)
    7.0: (2.0, 2.75, 0.08),
    6.0: (1.8, 2.40, 0.05),
}
TMC_STONES = 9
TMC_STONE_USD_CT = 280     # üreticinin bilinen tek lab oranı (Model 2 baget), kalibre değil
TMC_SETTING_EACH = 10      # Model 2'nin kanal (baget) takma ücreti, taş başı (kalibre değil)
TMC_KARATS = ("10K", "14K", "18K")
TMC_GC_PURITY = {"10K": 0.416, "14K": 0.585, "18K": 0.75}   # lib/gold-cost.ts KARAT_PURITY
TMC_V4_PURITY = {"10K": 0.417, "14K": 0.583, "18K": 0.75}   # lib/pricing/gold-index.ts V4.purity
TMC_V4_FIRE, TMC_V4_TWO_TONE = 0.07, 250
TMC_SIZES = [4, 5, 6, 7, 8, 8.5, 9, 10, 11, 12, 13, 14, 15, 16]
TMC_LISTS = {              # aday tek fiyatlar (ayar başına, her beden)
    "10K": [2305, 2400, 2405],
    "14K": [2980, 3100, 3125],
    "18K": [3830, 4000, 4035],
}


def tmc_rate_cents(karat, spot=SPOT_TMC):
    """lib/gold-cost.ts derivePurchaseCentsPerGram birebir (cent/g, JS Math.round): 14K = $100/g."""
    if karat == "14K":
        return 10000
    pure = spot * 100 / TROY
    premium = max(0.0, 10000 - pure * TMC_GC_PURITY["14K"])
    return js_round(pure * TMC_GC_PURITY[karat] + premium)


def tmc_g(us, karat, w=7.0):
    """Üreticinin 14K bant listesi × kubbe kalınlığı / 1,5 (tam kesit) × alaşım yoğunluk oranı."""
    t = TMC_SPECS[w][0]
    return w * (0.836 + 0.0515 * us) * t / 1.5 * DENS[karat]


def tmc_gold(us, karat, w=7.0, spot=SPOT_TMC):
    """(dolar, okuma): üretici konvansiyonu ile iki tonlu $250 kuralının yükseği."""
    g = tmc_g(us, karat, w)
    conv = g * tmc_rate_cents(karat, spot) / 100
    two_tone = g * spot / TROY * TMC_V4_PURITY[karat] * (1 + TMC_V4_FIRE) + TMC_V4_TWO_TONE
    return (conv, "üretici") if conv >= two_tone else (two_tone, "iki-ton")


def tmc_extras(w=7.0):
    ct = TMC_SPECS[w][2]
    return TMC_STONES * (ct * TMC_STONE_USD_CT + TMC_SETTING_EACH)


def tmc_cost(us, karat, w=7.0):
    return tmc_gold(us, karat, w)[0] + tmc_extras(w)


def tmc_profit(buyer, us, karat, w=7.0):
    return 0.905 * buyer - min(0.15 * buyer, 100) - FIX - (tmc_cost(us, karat, w) + PACK + SHIP)


def tmc_floor(karat, w=7.0, sale=0.75):
    """Her bedende en kötü Offsite kârı ≥ MIN_PROFIT olan en düşük liste (5'in katı); bağlayan beden US 16."""
    lst = 5
    while min(tmc_profit(lst * sale, us, karat, w) for us in TMC_SIZES) < MIN_PROFIT:
        lst += 5
    return lst


def tmc():
    pure = SPOT_TMC / TROY
    print(f"spot {SPOT_TMC}: saf ${pure:.4f}/g; 14K melt ${pure * 0.585:.2f}/g, $100/g içinde işçilik "
          f"${100 - pure * 0.585:.2f}/g")
    print("$/g (derivePurchaseCentsPerGram): " + "  ".join(f"{k} {tmc_rate_cents(k) / 100:.2f}" for k in TMC_KARATS))
    for w in (7.0, 6.0):
        t, smm, sct = TMC_SPECS[w]
        print(f"\n==== {w:g} mm × {t} mm, {TMC_STONES} × {smm} mm round ≈ {TMC_STONES * sct:.2f} ct: taş "
              f"${TMC_STONES * sct * TMC_STONE_USD_CT:.2f} + kanal takma ${TMC_STONES * TMC_SETTING_EACH} = ${tmc_extras(w):.2f}")
        print("beden   " + "   ".join(f"{k}: gram  altın (okuma)" for k in TMC_KARATS))
        for us in TMC_SIZES:
            cells = []
            for k in TMC_KARATS:
                gd, rd = tmc_gold(us, k, w)
                cells.append(f"{tmc_g(us, k, w):6.2f} {gd:8.2f} ({rd})")
            print(f"  US{us:<4g} " + "   ".join(cells))
        for k in TMC_KARATS:
            landed = tmc_cost(8.5, k, w) + PACK + SHIP
            eng, lst, s, p = retail(landed, MULT_NARROW, 0.75)
            print(f"  {k} US 8½: maliyet ${tmc_cost(8.5, k, w):.2f} landed ${landed:.2f} | motor {eng} liste {lst} "
                  f"alıcı {s} kâr {p} | her beden ≥ ${MIN_PROFIT} tabanı (%25) {tmc_floor(k, w)}, (%35) {tmc_floor(k, w, 0.65)}")
    print("\n-- 7 mm aday tek fiyatlar: bedene göre kâr (en kötü Offsite) --")
    for k in TMC_KARATS:
        for lst in TMC_LISTS[k]:
            for sale in (0.75, 0.65):
                buyer = lst * sale
                row = "  ".join(f"US{us:g} {tmc_profit(buyer, us, k):+.0f}" for us in (4, 8.5, 12, 16))
                print(f"  {k} liste {lst} @ {1 - sale:.0%} (alıcı {buyer:.2f}): {row}")


# ---- 08 Double Pear Toi et Moi (2026-11-14) -----------------------------------------------------------------
# Girdi: sahibin linki Etsy 1522527544 "1.55 TC Double Pear Cut Two Stone Ring" (TheAmericanGoldHouse; taşlar
# MOISSANITE: 8×6 mm armut "1.25 CT" + 5×3,5 mm armut "0.30 CT", bant "1.8 MM (Bottom)"; 14K satış $537,11).
# Tasarım (7 fotoğraf): ince düz cilalı bant, üstte yan yana iki armut taş, ZIT yönde (büyüğün ucu bir yana, küçüğün
# ucu öbür yana; gövdeleri neredeyse değiyor), her taş üç tırnakta (uçta bir, yuvarlak tarafta iki), alçak sepet.
# Lab-grown elmas armut karatı ≈ boy × en × derinlik(%60 en) × 0,0060: 8×6 → ~1,04 ct ("about 1 ct"), 5×3,5 → ~0,22 ct.
# Üretici teklifi YOK. Taş: üreticinin tek taş ölçeği (taş başına) 1 ct $200; küçük taş bilinen tek lab oranı $280/ct.
# Gram: bant üreticinin 14K bant listesinden, 1,8 × 1,6 mm TAM dikdörtgen kesit (gerçek profil yuvarlak, dolayısıyla
# tampon) + iki sepet ve altı tırnak ~1,0 g (8×6 sepet + 3 tırnak ~0,6 g, 5×3,5 ~0,3 g, yukarı yuvarlandı; kalibre değil).
SPOT_DP = 3887.60          # gold-api.com 2026-11-14 17:12 UTC
DP_W, DP_T = 1.8, 1.6
DP_HEADS_G = 1.0
DP_STONES = [("8 × 6 mm pear", 1.00, 200.0), ("5 × 3.5 mm pear", 0.22, 0.22 * 280)]   # ad, ct, USD
DP_SETTING_EACH = 20       # tırnak + sepet takma, taş başı (kalibre değil; bilinenler DSP $4 mikro, Model 2 $10 baget)
DP_SIZES = [4, 5, 6, 7, 8, 8.5, 9, 10, 11, 12, 13, 14, 15, 16]
DP_LISTS = [1400, 1450, 1500, 1550]
DP_REF_14K_SALE = 537.11   # referans 14K moissanite, indirimli fiyat (2026-11-14)


def dp_g(us):
    """Bant (üreticinin 14K listesi, 1,8 × 1,6 mm tam kesit) + iki sepet."""
    return DP_W * (0.836 + 0.0515 * us) * DP_T / 1.5 + DP_HEADS_G


def dp_extras():
    return sum(usd for _, _, usd in DP_STONES) + len(DP_STONES) * DP_SETTING_EACH


def dp_cost(us):
    return dp_g(us) * VB_USD_G + dp_extras()


def dp_profit(buyer, us):
    return 0.905 * buyer - min(0.15 * buyer, 100) - FIX - (dp_cost(us) + PACK + SHIP)


def dp_floor(sale=0.75):
    """Her bedende en kötü Offsite kârı ≥ MIN_PROFIT olan en düşük liste (5'in katı); bağlayan beden US 16."""
    lst = 5
    while min(dp_profit(lst * sale, us) for us in DP_SIZES) < MIN_PROFIT:
        lst += 5
    return lst


def dp():
    m14 = SPOT_DP / TROY * PURITY["14K"]
    print(f"spot {SPOT_DP}: melt 14K ${m14:.2f}/g; üretici $100/g içinde işçilik ~${VB_USD_G - m14:.2f}/g")
    for name, ct, usd in DP_STONES:
        print(f"  taş {name}: ~{ct:.2f} ct, ${usd:.2f}")
    print(f"  toplam ~{sum(ct for _, ct, _ in DP_STONES):.2f} ct; tırnak takma {len(DP_STONES)} × ${DP_SETTING_EACH}; "
          f"ekler ${dp_extras():.2f}")
    print("beden  gram   maliyet  landed")
    for us in DP_SIZES:
        print(f"  US{us:<4g} {dp_g(us):.2f}   ${dp_cost(us):.2f}  ${dp_cost(us) + PACK + SHIP:.2f}")
    landed = dp_cost(8.5) + PACK + SHIP
    print(f"\n-- US 8½: maliyet ${dp_cost(8.5):.2f}  landed ${landed:.2f} --")
    for sale, lbl in [(0.75, "%25"), (0.65, "%35"), (1.0, "indirimsiz")]:
        eng, lst, s, p = retail(landed, MULT_NARROW, sale)
        print(f"  {lbl:10s} engine {eng}  liste {lst}  alıcı {s}  kâr(en kötü Offsite) {p}")
    for sale in (0.75, 0.65):
        print(f"  her beden ≥ ${MIN_PROFIT} (%{(1 - sale) * 100:.0f}): liste ≥ {dp_floor(sale)}")
    print(f"  referans 14K moissanite indirimli: ${DP_REF_14K_SALE}")
    print("\n-- tek fiyat, bedene göre kâr (en kötü Offsite) --")
    for lst in DP_LISTS:
        for sale in (0.75, 0.65):
            buyer = lst * sale
            row = "  ".join(f"US{us:g} {dp_profit(buyer, us):+.0f}" for us in (4, 7, 8.5, 12, 16))
            print(f"  liste {lst} @ {1 - sale:.0%} (alıcı {buyer:.2f}): {row}")
    print("\n-- duyarlılık (US 8½, liste 1400 @ %25) --")
    base = dp_profit(1050, 8.5)
    for lbl, dcost in [("1 ct taş $300 (üreticinin ölçeği aşılırsa)", 100), ("küçük taş $100", 100 - 0.22 * 280),
                       ("takma $10/taş", -20), ("sepet 1,5 g", 50), ("bant 2,0 × 1,8 mm", 2.0 * 1.27375 * 1.8 / 1.5 * 100 - 1.8 * 1.27375 * 1.6 / 1.5 * 100)]:
        print(f"  {lbl}: kâr {base - dcost:+.0f} (taban {base:+.0f})")


# ---- 09 Satin Diamond Edge, full circle (2026-11-21) --------------------------------------------------------
# Girdi: sahibin 4 gerçek fotoğrafı + 6,8 sn video (2026-11-19, atölye: kırmızı yüzük tutucu, havlu) ve "new model.
# this model do not accept resizing due to its diamonds are whole circle ... 3karat, all us and half sizes, 3 gold color".
# Tasarım (fotoğraf 4 + video kareleri 1, 61, 114): düz bant, dış yüz fırçalı saten (çizgiler bant boyunca); BİR kenarda
# köşe 45° cilalı bir pahla kesilmiş ve bu pahta tek sıra round taş, taşlar arasında küçük cilalı boncuk (bead), sıra
# halkanın ÇEVRESİNİ TAM dolaşıyor (tam tur, resize olmaz); sıranın iç tarafında ince cilalı iç dudak; öbür kenar taşsız,
# yalnız dar cilalı pah; iç yüzey cilalı. Ölçek nesnesi yok, oranla ölçüldü: fotoğraf 4'te taş ~32 px, merkezden
# merkeze ~36 px (adım/taş 1,13), görünen yüz ~92-131 px (taş/yüz 0,25-0,35); 6 mm bant ve ~1,3 mm taşla tutarlı.
# Görünen yarım yayda ~21 taş → tam turda ~42 (numune ~US 8½ ile uyumlu).
# Üretici teklifi YOK. Konvansiyon (VB6/TMC9 ile aynı üretici): 14K gram × $100 (altın + işçilik), 10K/18K $/g
# lib/gold-cost.ts derivePurchaseCentsPerGram; taş + taş başı takma ayrı. Gram tam dikdörtgen kesit (pah ve yuvalar
# metal alır; tampon olarak maliyette kalır).
SPOT_SDE = 3539.00         # gold-api.com 2026-11-21 07:44 UTC
SDE_W, SDE_T = 6.0, 1.8
SDE_STONE_MM, SDE_STONE_CT = 1.3, 0.009    # standart round tablosu: 1,3 mm ≈ 0,009 ct (HEP ile aynı)
SDE_STONE_USD = SDE_STONE_CT * 280         # üreticinin bilinen tek lab oranı $280/ct → $2,52 (kalibre değil)
SDE_SETTING_EACH = 4       # üreticinin DSP notu "taş takma $4" (tırnak); boncuk (bead) takma için kalibre değil
SDE_PITCH = 1.5            # taş 1,3 mm + boncuk ~0,2 mm (fotoğrafta adım/taş 1,13)
SDE_ROW_OFFSET = 2.0       # sıranın çapı = iç çap + 2,0 mm (taş merkezi iç yüzeyden ~1,0 mm dışarıda, pahın ortası)
SDE_ROWS = 2               # sahip kartı 2026-11-21 "Both edges": İKİ kenarda da pah + tam tur sıra (simetrik)
SDE_KARATS = ("10K", "14K", "18K")
SDE_SIZES = [4 + 0.5 * i for i in range(25)]   # US 4-16, yarım bedenler (25)
SDE_LISTS = {              # aday tek fiyatlar (ayar başına, her beden); 2100/2600/3250 tek sıra için onaylanmıştı
    "10K": [2100, 2550, 2600, 2950],
    "14K": [2600, 3050, 3100, 3500],
    "18K": [3250, 3700, 3750, 4150],
}


def sde_stones(us):
    """Tam tur taş sayısı (kötümser, yukarı yuvarlanır): sıra çevresi / adım; iç çap 11,63 + 0,8128 × US."""
    d = 11.63 + 0.8128 * us
    return math.ceil(math.pi * (d + SDE_ROW_OFFSET) / SDE_PITCH - 1e-9)


def sde_g(us, karat):
    """Üreticinin 14K bant listesi × kalınlık / 1,5 (tam kesit) × alaşım yoğunluk oranı."""
    return SDE_W * (0.836 + 0.0515 * us) * SDE_T / 1.5 * DENS[karat]


def sde_extras(us):
    return SDE_ROWS * sde_stones(us) * (SDE_STONE_USD + SDE_SETTING_EACH)


def sde_cost(us, karat):
    return sde_g(us, karat) * tmc_rate_cents(karat, SPOT_SDE) / 100 + sde_extras(us)


def sde_profit(buyer, us, karat):
    return 0.905 * buyer - min(0.15 * buyer, 100) - FIX - (sde_cost(us, karat) + PACK + SHIP)


def sde_floor(karat, sale=0.75):
    """Her bedende en kötü Offsite kârı ≥ MIN_PROFIT olan en düşük liste (5'in katı); bağlayan beden US 16."""
    lst = 5
    while min(sde_profit(lst * sale, us, karat) for us in SDE_SIZES) < MIN_PROFIT:
        lst += 5
    return lst


def sde():
    pure = SPOT_SDE / TROY
    print(f"spot {SPOT_SDE}: saf ${pure:.4f}/g; 14K melt ${pure * 0.585:.2f}/g, $100/g içinde işçilik "
          f"${100 - pure * 0.585:.2f}/g")
    print("$/g (derivePurchaseCentsPerGram): " + "  ".join(f"{k} {tmc_rate_cents(k, SPOT_SDE) / 100:.2f}" for k in SDE_KARATS))
    print(f"taş {SDE_STONE_MM} mm ≈ {SDE_STONE_CT} ct × $280/ct = ${SDE_STONE_USD:.2f} + takma ${SDE_SETTING_EACH} = "
          f"${SDE_STONE_USD + SDE_SETTING_EACH:.2f}/taş; adım {SDE_PITCH} mm, sıra çapı iç çap + {SDE_ROW_OFFSET} mm")
    print(f"sıra sayısı {SDE_ROWS} (taş sütunu iki sıranın toplamı)")
    print("beden  taş   ct     ekler    " + "   ".join(f"{k}: gram  maliyet" for k in SDE_KARATS))
    for us in SDE_SIZES:
        n = SDE_ROWS * sde_stones(us)
        cells = "   ".join(f"{sde_g(us, k):6.2f} {sde_cost(us, k):8.2f}" for k in SDE_KARATS)
        print(f"  US{us:<4g} {n:3d}  {n * SDE_STONE_CT:.3f}  ${sde_extras(us):7.2f}   {cells}")
    for k in SDE_KARATS:
        landed = sde_cost(8.5, k) + PACK + SHIP
        eng, lst, s, p = retail(landed, MULT_NARROW, 0.75)
        print(f"  {k} US 8½: maliyet ${sde_cost(8.5, k):.2f} landed ${landed:.2f} | motor {eng} liste {lst} alıcı {s} "
              f"kâr {p} | her beden ≥ ${MIN_PROFIT} tabanı (%25) {sde_floor(k)}, (%35) {sde_floor(k, 0.65)}")
    print("\n-- aday tek fiyatlar: bedene göre kâr (en kötü Offsite) --")
    for k in SDE_KARATS:
        for lst in SDE_LISTS[k]:
            for sale in (0.75, 0.65):
                buyer = lst * sale
                row = "  ".join(f"US{us:g} {sde_profit(buyer, us, k):+.0f}" for us in (4, 8.5, 12, 14, 16))
                print(f"  {k} liste {lst} @ {1 - sale:.0%} (alıcı {buyer:.2f}): {row}")


# ---- 10 Greek Key Wedding Band Set, his + hers (2026-12-05) -------------------------------------------------
# Girdi: sahibin linki tdnstores.com "Amphion 7mm Wide, Diamond Wedding Ring Set 0.15 Ctw" (SKU HH286267; sayfa doğrudan
# okundu 2026-12-05, 7 render indi, repoya alınmadı): "new listing with this couple ring".
# Referans (sayfanın kendi tablosu): iki yüzük de 7 mm × 2,00 mm, konfor kesim, "Satin & Shiny"; kadın yüzüğünde 5 round
# doğal pırlanta 0,03 ct (toplam 0,15 ct, G-H / VS1-VS2, "pave"); erkek yüzüğü taşsız. Render'dan: düz bant, ortası fırçalı
# saten, iki kenarda cilalı pah; saten alana oyulmuş Yunan anahtarı (meander) çizgisi. Erkek yüzüğünde desen tam tur; kadın
# yüzüğünde desen yanlarda ve arkada, önde düz saten bir panel ve panelin ortasında bant boyunca tek sıra beş taş, her
# taş kendi kare yuvasında, köşelerde boncuk. Taş / bant genişliği 0,26-0,29 → ~1,8-2,0 mm (0,03 ct = 2,0 mm ile tutarlı).
# Referans fiyat (10K, iki beden de US 4): $2.274; 14K +$208, 18K +$538; beden başı (yüzük başına, tam beden) 10K +$10,
# 14K +$16,36, 18K +$25,45. 10K→14K farkı ($208) setin ~20 g'ında saf altını ~$62/g'dan sayıyor (≈ $1.920/ons): liste
# eski altın fiyatıyla duruyor, bugünkü piyasa çapası olarak ihtiyatla okunur.
# Üretici teklifi YOK (README "Diğer teklifler" tarandı: çift/set/Yunan anahtarı kalemi yok). Konvansiyon (VB6/TMC9/SDE6):
# 14K gram × $100 (altın + işçilik), 10K/18K $/g lib/gold-cost.ts derivePurchaseCentsPerGram; taş, takma ve desen ayrı.
# Gram tam dikdörtgen kesit (pah, konfor iç yüzey, desen olukları ve taş yuvaları metal alır; tampon olarak maliyette kalır).
SPOT_GKS = 3795.15         # gold-api.com 2026-12-05 20:19 UTC
GKS_W = 7.0
GKS_T = (2.0, 1.8, 1.5)    # 2,0 mm referans; 1,8 mm PC9/SDE6 emsali (2 mm taş için et); 1,5 mm EON'un standart bant kalınlığı
GKS_STONES, GKS_STONE_CT = 5, 0.03
GKS_STONE_USD = GKS_STONE_CT * 280   # üreticinin bilinen tek lab oranı $280/ct → $8,40 (kalibre değil)
GKS_SETTING_EACH = 10      # Model 2'nin kanal (baget) takma ücreti; kare yuva + boncuk için kalibre değil
GKS_KEY_EACH = 40          # yüzük başına Yunan anahtarı oyma payı (kalibre değil; Tamsan'da süslü − düz işçilik = $36)
GKS_PACK_SHIP = 2 * PACK + SHIP      # iki kutu, tek gönderi
GKS_KARATS = ("10K", "14K", "18K")
GKS_SIZES = [4 + 0.5 * i for i in range(25)]   # US 4-16, yarım bedenler (25); iki yüzük için de
GKS_ANCHOR = (6.5, 10.0)   # tipik çift (kadın 6½, erkek 10); toplam gram 2 × US 8¼
GKS_REF = {                # referans, tipik çiftte (taban + beden farkları), doğal pırlanta
    "10K": 2274 + 2.5 * 10 + 6.0 * 10,
    "14K": 2274 + 208 + 2.5 * 16.36 + 6.0 * 16.36,
    "18K": 2274 + 538 + 2.5 * 25.45 + 6.0 * 25.45,
}
GKS_LISTS = {              # aday tek fiyatlar (ayar başına, her beden çifti ve renk); kalınlığa göre
    2.0: {"10K": [3900], "14K": [5300], "18K": [7050]},
    1.8: {"10K": [3550], "14K": [4800], "18K": [6400]},
    1.5: {"10K": [3050], "14K": [4100], "18K": [5400]},
}


def gks_g(us, karat, t):
    """Üreticinin 14K bant listesi × kalınlık / 1,5 (tam kesit) × alaşım yoğunluk oranı; tek yüzük."""
    return GKS_W * (0.836 + 0.0515 * us) * t / 1.5 * DENS[karat]


def gks_extras():
    return GKS_STONES * (GKS_STONE_USD + GKS_SETTING_EACH) + 2 * GKS_KEY_EACH


def gks_cost(her, his, karat, t):
    return (gks_g(her, karat, t) + gks_g(his, karat, t)) * tmc_rate_cents(karat, SPOT_GKS) / 100 + gks_extras()


def gks_cost_piece(her, his, karat, t):
    """Çapraz okuma: EON'un fatura kalibreli parça başı modeli (melt × 1,07 + $74 süslü işçilik, V4 saflıkları)."""
    melt_g = SPOT_GKS / TROY * TMC_V4_PURITY[karat] * (1 + TMC_V4_FIRE)
    return (gks_g(her, karat, t) + gks_g(his, karat, t)) * melt_g + 2 * 74 + GKS_STONES * (GKS_STONE_USD + GKS_SETTING_EACH)


def gks_profit(buyer, her, his, karat, t, offsite=True):
    fee = min(0.15 * buyer, 100) if offsite else 0.0
    return 0.905 * buyer - fee - FIX - (gks_cost(her, his, karat, t) + GKS_PACK_SHIP)


def gks_floor(karat, t, her_max=16.0, his_max=16.0, sale=0.75):
    """En büyük çiftte en kötü Offsite kârı ≥ MIN_PROFIT olan en düşük liste (5'in katı)."""
    lst = 5
    while gks_profit(lst * sale, her_max, his_max, karat, t) < MIN_PROFIT:
        lst += 5
    return lst


def gks():
    pure = SPOT_GKS / TROY
    print(f"spot {SPOT_GKS}: saf ${pure:.4f}/g; 14K melt ${pure * 0.585:.2f}/g, $100/g içinde işçilik ${100 - pure * 0.585:.2f}/g")
    print("$/g (derivePurchaseCentsPerGram): " + "  ".join(f"{k} {tmc_rate_cents(k, SPOT_GKS) / 100:.2f}" for k in GKS_KARATS))
    print(f"ekler: {GKS_STONES} taş × (${GKS_STONE_USD:.2f} + takma ${GKS_SETTING_EACH}) + 2 × desen ${GKS_KEY_EACH} = ${gks_extras():.2f}; "
          f"paket+kargo ${GKS_PACK_SHIP}")
    her, his = GKS_ANCHOR
    for t in GKS_T:
        print(f"\n==== 7 mm × {t} mm ====")
        print("çift (kadın, erkek)   " + "   ".join(f"{k}: gram   maliyet" for k in GKS_KARATS))
        for a, b in [(4, 7), (5, 8.5), (6.5, 10), (8, 11.5), (10, 14), (16, 16)]:
            cells = "   ".join(f"{gks_g(a, k, t) + gks_g(b, k, t):6.2f} {gks_cost(a, b, k, t):9.2f}" for k in GKS_KARATS)
            print(f"  US {a:<4g} + US {b:<5g}  {cells}")
        for k in GKS_KARATS:
            landed = gks_cost(her, his, k, t) + GKS_PACK_SHIP
            eng, lst, s, p = retail(landed, MULT_NARROW, 0.75)
            piece = gks_cost_piece(her, his, k, t)
            print(f"  {k} tipik çift: maliyet ${gks_cost(her, his, k, t):.2f} (parça başı okuma ${piece:.2f}) landed ${landed:.2f} | "
                  f"motor {eng} liste {lst} alıcı {s} kâr {p} | taban her çift ≤16/16: %25 {gks_floor(k, t)}, %35 {gks_floor(k, t, sale=0.65)}; "
                  f"çift ≤10/14: %25 {gks_floor(k, t, 10, 14)} | referans (doğal, tipik çift) ${GKS_REF[k]:.0f}")
        print("  -- aday tek fiyatlar: çifte göre kâr (en kötü Offsite | Offsite'sız) --")
        for k in GKS_KARATS:
            for lst in GKS_LISTS[t][k]:
                for sale in (0.75, 0.65):
                    buyer = lst * sale
                    row = "  ".join(f"{a:g}+{b:g} {gks_profit(buyer, a, b, k, t):+.0f}|{gks_profit(buyer, a, b, k, t, False):+.0f}"
                                    for a, b in [(4, 7), (6.5, 10), (10, 14), (16, 16)])
                    print(f"  {k} liste {lst} @ {1 - sale:.0%} (alıcı {buyer:.2f}, referansın {buyer / GKS_REF[k]:.2f} katı): {row}")


if __name__ == "__main__":
    {"vb": vb, "fr": fr, "hs": hs, "hep": hep, "pc": pc, "tmc": tmc, "dp": dp, "sde": sde, "gks": gks}.get(
        sys.argv[1] if len(sys.argv) > 1 else "", dsp)()
