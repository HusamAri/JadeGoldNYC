"""EON Harlequin band (TDN TL282008 "Muse 6mm Wide Diamond Pattern" form): price model, 2026-12-08.

Run: python3 -I docs/eon/listings/2026-12-08-eon-harlequin-band/price_model.py [--csv out.csv]

Grid (Alura limit, CLAUDE.md 2026-12-07): one listing, Metal (10K/14K/18K x Yellow/White/Rose) x Ring Size
(US 4-16, whole and half) = 225 variants, 6 mm wide, 1.5 mm thick (EON single-colour band rule).

Grams: the engine's own 1.5 mm table (docs/eon/eon-weight-tables.json, 6 mm column, whole sizes 4-16),
half sizes by linear interpolation. No maker quote exists for this pattern.

Two candidate rules, both checked against the Cyber floor (docs/eon/pricing/2026-11-15-cyber-rekabet-plani.md):
  A  Willow formula (EON's diamond-cut family, scripts/eon/gen_willow_package.mjs), today's spot:
     ((g + 1) x spot / 31.1034768 x fineness x 1.08 + 130 + 8 + 22) x 2.05 / 0.75, up to USD 5.
  B  The Cyber floor itself at the stress spot, up to USD 5.
Floor (Cyber plan): grams x 1.15 (no measured gram), landed L = (g + 1) x spot / 31.1035 x purity x 1.08
  + max(100, 23 x g) labour (decorated: diamond-cut lines + frosted ground) + 30 packaging/shipping;
  buyer B = 0.75 x list >= max((L + 0.45) / 0.802, worst Offsite break-even); stress spot USD 4,160.
"""
import json
import math
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", "..", ".."))

SPOT_LIVE = 3769.41      # gold-api.com XAU, 2026-12-08 18:31 UTC
SPOT_STRESS = 4160.0     # Cyber plan floor spot (live + 7% then; kept as the published floor basis)
WIDTH_MM = 6
SIZES = [4 + 0.5 * i for i in range(25)]
KARATS = ["10K", "14K", "18K"]
COLORS = [("Y", "Yellow Gold"), ("W", "White Gold"), ("R", "Rose Gold")]

# Willow formula constants (copied, not re-derived: gen_willow_package.mjs)
W_FINENESS = {"10K": 0.417, "14K": 0.585, "18K": 0.75}
W_TROY = 31.1034768
W_PREMIUM, W_CAST, W_LABOR, W_PACK, W_SHIP, W_MULT, W_SALE = 0.08, 1.0, 130.0, 8.0, 22.0, 2.05, 0.25

# Cyber floor constants (copied: 2026-11-15 plan)
C_PURITY = {"10K": 0.417, "14K": 0.583, "18K": 0.75}
C_TROY = 31.1035
C_SAFETY, C_CAST, C_SOURCING, C_PACKSHIP = 1.15, 1.0, 1.08, 30.0
C_LABOR_FLOOR, C_LABOR_PER_G = 100.0, 23.0
FEE_RATE, FEE_FIX, SALE = 0.098, 0.45, 0.75


def table():
    d = json.load(open(os.path.join(ROOT, "docs", "eon", "eon-weight-tables.json")))
    assert d["sizes"] == list(range(4, 17)), d["sizes"]
    return {k: d["weights_grams"][k][str(WIDTH_MM)]["1.5"] for k in KARATS}


def grams(tab, karat, us):
    col = tab[karat]
    lo = int(math.floor(us))
    if lo == us:
        return col[lo - 4]
    a, b = col[lo - 4], col[lo - 3]
    return round(a + (b - a) * (us - lo), 3)


def willow_list(karat, g, spot):
    per_g = spot / W_TROY
    landed = (g + W_CAST) * per_g * W_FINENESS[karat] * (1 + W_PREMIUM) + W_LABOR + W_PACK + W_SHIP
    promoted = landed * W_MULT / (1 - W_SALE)
    return math.ceil(promoted / 5 - 1e-9) * 5


def cyber_landed(karat, g, spot):
    gs = g * C_SAFETY
    metal = (gs + C_CAST) * spot / C_TROY * C_PURITY[karat] * C_SOURCING
    labor = max(C_LABOR_FLOOR, C_LABOR_PER_G * gs)
    return metal + labor + C_PACKSHIP


def floor_list(landed):
    b10 = (landed + 0.45) / 0.802
    b_off = (landed + 0.45) / 0.752
    if b_off > 666.67:
        b_off = (landed + 100.45) / 0.902
    return math.ceil(max(b10, b_off) / SALE - 1e-9)


def profits(lst, landed):
    buyer = SALE * lst
    organic = buyer * (1 - FEE_RATE) - FEE_FIX - landed
    offsite = organic - min(0.15 * buyer, 100.0)
    return round(organic), round(offsite)


def main():
    tab = table()
    rows = []
    for karat in KARATS:
        for us in SIZES:
            g = grams(tab, karat, us)
            l_live = cyber_landed(karat, g, SPOT_LIVE)
            l_stress = cyber_landed(karat, g, SPOT_STRESS)
            fl = floor_list(l_stress)
            a = willow_list(karat, g, SPOT_LIVE)
            b = math.ceil(fl / 5 - 1e-9) * 5
            assert a >= fl, (karat, us, a, fl)
            rows.append({"karat": karat, "us": us, "g": g, "landed_live": round(l_live, 2),
                         "landed_stress": round(l_stress, 2), "floor": fl, "A": a, "B": b,
                         "A_live": profits(a, l_live), "B_live": profits(b, l_live),
                         "A_stress": profits(a, l_stress), "B_stress": profits(b, l_stress)})
    show = [4, 7, 9, 10, 12, 16]
    print(f"spot live {SPOT_LIVE}, stress {SPOT_STRESS}; 6 mm x 1.5 mm; list prices, buyer = 75%")
    print("karat  US   g     floor   A (Willow)  B (floor)   A organic/offsite live   B organic/offsite live")
    for r in rows:
        if r["us"] in show:
            print(f"{r['karat']:4s} {r['us']:5.1f} {r['g']:5.2f}  {r['floor']:6d}  {r['A']:7d}    {r['B']:7d}"
                  f"      {r['A_live'][0]:5d} / {r['A_live'][1]:5d}            {r['B_live'][0]:5d} / {r['B_live'][1]:5d}")
    worst = min(min(r["A_stress"][1], r["B_stress"][1]) for r in rows)
    print("variants", 3 * len(rows), "(3 colours share the karat price); worst Offsite at stress spot:", worst)
    for k in KARATS:
        ks = [r for r in rows if r["karat"] == k]
        print(k, "A", ks[0]["A"], "-", ks[-1]["A"], "| B", ks[0]["B"], "-", ks[-1]["B"])
    if "--csv" in sys.argv:
        out = sys.argv[sys.argv.index("--csv") + 1]
        with open(out, "w") as f:
            f.write("karat,us,grams,landed_live,landed_stress,floor_list,A_list,B_list\n")
            for r in rows:
                f.write(f"{r['karat']},{r['us']},{r['g']},{r['landed_live']},{r['landed_stress']},"
                        f"{r['floor']},{r['A']},{r['B']}\n")


if __name__ == "__main__":
    main()
