# EON-GKS7 Yunan anahtarlı alyans seti: fiyat (2026-12-05)

Kaynak: `price_model.py gks` (Python) ve `scripts/eon/gen_lab_grown_gks_migration.mjs` (JS, panelin kendi ayar kuralını içe
aktarır). İkisi bağımsız hesaplar; `listing.json`'daki her sayı üreteçte yeniden üretilir.

## Girdi
- Sahip: "new listing with this couple ring create images with higgsfield eon visual language" + TDN Stores
  "Amphion 7mm Wide, Diamond Wedding Ring Set 0.15 Ctw" (HH286267). Sayfa doğrudan okundu; yedi 700 px render indi (repoya
  alınmadı).
- Sayfanın tablosu: iki yüzük de 7 mm × 2,00 mm, konfor kesim, "Satin & Shiny"; kadın yüzüğünde 5 round doğal pırlanta
  0,03 ct (toplam 0,15 ct, G-H / VS1-VS2); erkek yüzüğü taşsız. Aynı tasarımı LoveWeddingBands da satıyor (11_9913500,
  5 × 0,05 ct, 1,7 ya da 2,0 mm).
- Render'dan okunan: düz bant, iki kenarda cilalı dar pah, hemen içinde ince oluk, arada fırçalı saten ve ona kesilmiş
  Yunan anahtarı (bağlı kare spiraller). Taşlı yüzükte anahtar önde durur; cilalı dar panelde bant boyunca beş taş, her biri
  kendi kare yuvasında. Taş / bant genişliği 0,26-0,29 → ~1,9-2,0 mm (referansın 0,03 ct'siyle tutarlı).
- Üretici teklifi YOK (README "Diğer teklifler" tarandı: set ya da Yunan anahtarı kalemi yok).

## Yapı
- Tek listing, iki yüzük, aynı ayar ve renk. Eksen **Karat × Metal Color = 9 varyant** (`EON-GKS7-{10K,14K,18K}-{YG,WG,RG}`).
- Bedenler varyasyon olamaz: iki kişi × 25 beden = 625 çift > Etsy'nin 400 ürün sınırı. Her yüzük için **zorunlu açılır
  liste** (Etsy kişiselleştirmesi, 25 seçenek US 4-16, etiket ≤20 kr). Kişiselleştirme fiyatı değiştiremez, bu yüzden ayar başına
  tek fiyat en büyük çifti (US 16 + US 16) da karşılamalı.
- Protokol `ring_band` (Bands 1232; prod'da canlı, zorunlu eksen yok). `wedding_band` her varyantta Width × Ring Size ister,
  iki bedenli set onu taşıyamaz.

## Maliyet (ayar başına, iki yüzük)
- Gram: üreticinin 14K bant listesi `7 × (0,836 + 0,0515 × US) × t / 1,5`, tam dikdörtgen kesit (pah, oluk, desen ve yuvalar
  metal alır, fark tampon olarak maliyette kalır), × alaşım yoğunluğu (10K 0,892 / 18K 1,137).
- $/g: 14K $100 (altın + işçilik, üretici konvansiyonu); 10K $79,38 / 18K $120,13 (`derivePurchaseCentsPerGram`, spot
  $3.795,15, gold-api.com 2026-12-05 20:19 UTC).
- Ekler $172: 5 taş × ($8,40 [0,03 ct × $280/ct] + takma $10) + yüzük başı anahtar kesme $40 (kalibre değil; Tamsan'da süslü −
  düz işçilik $36). Paket 2 × $8 + kargo $22.
- Tipik çift (US 6½ + US 10), 1,8 mm: 10K 18,89 g → landed $1.709,88; 14K 21,18 g → $2.328,27; 18K 24,08 g → $3.103,30.
  Çapraz okuma (EON'un fatura kalibreli parça başı modeli, eritme × 1,07 + yüzük başı $74): 14K $1.852; konvansiyon daha
  yüksek, kullanılan odur.

## Adaylar (%25 vitrin, ayar başına her beden çifti tek fiyat)
| Kalınlık | 10K liste / alıcı | 14K | 18K | Her çift ≥ $50 tabanı | 16 + 16 en kötü Offsite kârı |
|---|---|---|---|---|---|
| **1,8 mm (öneri)** | **3.550 / 2.662,50** | **4.800 / 3.600** | **6.400 / 4.800** | 3.445 / 4.640 / 6.145 | +124 / +159 / +224 |
| 2,0 mm (referans) | 3.900 / 2.925 | 5.300 / 3.975 | 7.050 / 5.287,50 | 3.765 / 5.100 / 6.770 | +143 / +188 / +242 |
| 1,5 mm (EON düz bant) | 3.050 / 2.287,50 | 4.100 / 3.075 | 5.400 / 4.050 | 2.960 / 3.955 / 5.210 | +114 / +148 / +180 |

- 1,8 mm, tipik çiftte en kötü Offsite kârı: 10K +599, 14K +829, 18K +1.140.
- %35 vitrinde 1,8 mm fiyatları 10 + 14'e kadar artıda, 16 + 16'da zararda (−197 / −276 / −355). %35'te her çifti koruyan
  tabanlar 3.970 / 5.355 / 7.090.
- Neden 1,8 mm: 2 mm round taşın ~1,2 mm derinliği ve kesilen desen olukları 1,5 mm duvarda çok az et bırakır; PC9 ve SDE6 da
  1,8 mm. 2,0 mm referansın kendisi.

## Piyasa
- TDN (referans, doğal 0,15 ct): 10K $2.274 (US 4 + US 4), 14K +$208, 18K +$538, tam beden başı yüzük başına +$10 / +$16,36 /
  +$25,45 → tipik çift 10K $2.359 / 14K $2.621 / 18K $3.028. 10K→14K farkı ~$1.920/ons altına denk: ayar fiyatları bayat.
- LoveWeddingBands (aynı tasarım, doğal 5 × 0,05 ct): 10K $2.574 (US 4 + US 4) → $3.074 (US 13 + US 7¼); 14K $3.581 → $4.373.
- 25karats HH-FC101012 (taşsız Yunan anahtarlı set, 5,5 mm, 10K çift 10,98 g): $1.858.
- 1,8 mm önerinin alıcı fiyatı 14K'da LoveWeddingBands aralığının alt ucunda, TDN'nin bayat fiyatının 1,37 katı.

## Açık
- Üretici: kalınlık, anahtar kesme ücreti, taş boyu (2,0 mm) ve takma ücreti, lab-grown, 10K/18K $/g, beyaz altında rodyum,
  iç yüzey (konfor mu düz mü), beden değişimi, üretim süresi.
- Etsy yayını için yapılmış bir parçanın en az bir düzenlenmemiş gerçek fotoğrafı (playbook 04).
