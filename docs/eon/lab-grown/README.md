# EON lab-grown pırlanta hattı

Üretici: WhatsApp'ta "abi" diye yazan atölye (el yazısı not 2026-11-04). Konvansiyon by Artifact
Studio'nun üreticisiyle aynı: 14K bant = gram × $100 işçilik dahil, ek kalemler ayrı
(`docs/artifact-studio/maker_cost.py`). Taşlı modellerde teklif parça başına her şey dahil geldi.

## 01 Double Shared Prong (EON-DSP), 2026-11-04
- Fiyat kararı (sahip): liste **$1.200** → %25 vitrin → alıcı **$900**; rakip $945. Kanıt:
  `2026-11-04-double-shared-prong-pricing.md` + `price_model.py`.
- Kapsam v1 (sahip): 14K, Metal Color (Yellow/White/Rose) × Ring Size (US 4–10, yarım bedenler),
  yarım tur 13 taş ≈ 0,78 ct, **her beden tek fiyat**. 18K / dörtte üç tur / platin yeni teklif ister.
- Panel taslağı: `supabase/migrations/0175_eon_lab_grown_dsp.sql` (canlıda MCP adı `0173_eon_lab_grown_dsp`; main'de 0173/0174 başkasına ait, dosya 0175'e taşındı; üreteç
  `scripts/eon/gen_lab_grown_dsp_migration.mjs`, girdi `01-double-shared-prong/listing.json`).
  Ürün `EON-DSP` (`product_type = 'ring'`, protokol `listing_metadata.listingProtocol = ring_band`),
  39 varyant `EON-DSP-14K-{YG,WG,RG}-US040..100`,
  taş künyesi `products.stone_*` + `product_variants.stone_carat/stone_cost_cents` (`manual`, teklifin
  içinde ayrıştırılmamış ~$6/taş). Gram geometriden (`estimated`, US4 3,87 g → US10 4,95 g).
- Mühür: `93cbbc41e4f3cd1e28d8d41db67e1ac4`
  ```sql
  select md5(string_agg(sku||'|'||(properties->>'Metal Color')||'|'||(properties->>'Ring Size')||'|'
    ||price_cents||'|'||to_char(weight_grams,'FM990.00'), E'\n' order by sku collate "C"))
  from product_variants where sku like 'EON-DSP-%';
  ```
- **Sınıf: bant, alyans DEĞİL (sahip, 2026-11-04).** Protokol `ring_band` (canlıda var olan kayıt,
  Jewelry > Rings > Bands 1232, zorunlu eksen yok, gravür yok). Başlık "14K Gold Lab Grown Diamond
  Band, Double Shared Prong, Half Eternity, 2.75mm". Vaka: ilk sürüm yalnız bu PR'da duran
  `diamond_band` id'sini taşıyordu; prod tanımadığı id'yi `product_type = ring`'e düşürdü ve alyans
  kuralı panel push'unu "her varyant Width ve Ring Size içermelidir" ile durdurdu (Etsy'ye yazılmadı).
  Düzeltme canlıda tek satır UPDATE (koşullu, audit_log), regresyon `tests/listing-protocol.test.ts`.
- Panelde: **Listing Önerileri > Panel Taslakları** (EON seçiliyken), satır linki
  `/tasarimlar/listing/f0896e3c-7127-4c89-815d-b9344810d6e1`.
- **Galeri = sahibin panel yüklemesi** (2026-11-04 19:25–19:27, Supabase storage): 10 karenin 8'i
  (01, 02, 03, 04, 06, 08, 09, 10; 05 ve 07 yüklenmedi), MD5 ile eşlendi. Kapak düzeltmesi:
  `products.image_url` ilk yüklenen 09'u (yazılı) gösteriyordu ve push önce onu yükler; galeri sırası
  0'daki 01'e (yazısız) çekildi. Repo kopyası ve galeri migration'ı tutulmadı (çift görsel olurdu).
- Görsel QA: ölçü kareleri 2,50 mm / 2,75 mm listing'le aynı; "LAB-GROWN DIAMONDS" niteleyicili.
  Bulgu: yüzden bakış karesi (04) **11 taş** gösteriyor, ürün 13; tüm kareler sarı altın.
  Açıklamada AI/görsel beyanı yok (sahip kuralı 2026-10-27/31; `publicTextProblem` 0 sorun).
- **Etsy:** panel "Etsy'ye gönder" TASLAK açar (sahibin eylemi). `draftTransfer` hold'u yalnız
  `ops/drafts-push`'u bağlar, panel butonu onu okumaz. **Yayına alma** için en az bir gerçek,
  düzenlenmemiş ürün fotoğrafı şart; AI kare ilk fotoğraf olamaz (playbook 01/04).

## 02 Vertical Baguette (EON-VB6), 2026-11-07
- Girdi: üreticinin WhatsApp fotoğrafı (PISSARRO filigranlı, üçüncü taraf) + "abi bizim ki 6mm" + notun Model 2'si.
- Fiyat kararı (sahip): liste **$2.665** → %25 vitrin → alıcı **$1.999**, her beden tek fiyat. Kanıt:
  `2026-11-07-vertical-baguette-pricing.md` + `price_model.py vb`. Okuma B: 11,5 g × $100 + taş $98 + takma $10.
- Kapsam v1 (sahip): 14K, Metal Color × Ring Size **US 4–16** yarım bedenler, 75 varyant
  `EON-VB6-14K-{YG,WG,RG}-US040..160`, `ring_band`. Gram üreticinin beden eğrisi, 11,5 g @ US 8½ (`estimated`).
- Panel taslağı: `supabase/migrations/0176_eon_lab_grown_vb6.sql` (üreteç `scripts/eon/gen_lab_grown_vb_migration.mjs`,
  ortak metin kapıları `scripts/eon/lab_grown_gates.mjs`). Ürün id `0a054271-36ad-490d-a073-954cb0d54fc1`.
- Mühür: `5af23988109992c54d50bb2de6cfd385` (sorgu DSP'ninkiyle aynı, `sku like 'EON-VB6-%'`).
- Galeri: Higgsfield, 10 kare, `02-vertical-baguette/images/` (prompts.py → prompts.json, jobs.json, status.json).
  Kural: taş "vertical" değil fiziksel tarifle yazılır ("crosswise, at right angles to the band", kare köşe, 3:1);
  "set vertically" modelde resim düzlemine göre okundu ve 01 v1'de taşı boylamasına, emerald kesimle çizdi.
- Açıklamada karat YOK (6 × 2 mm için notta 0,35 ct, tipik 0,15-0,20 ct; üretici teyidi bekliyor).
- Galeri dosyaları `public/eon/lab-grown-vb6/01-10.jpg` (2400×1792, sRGB, meta verisi sökülmüş, <1 MB), panel
  satırları `0177_eon_lab_grown_vb6_gallery.sql` (üreteç `scripts/eon/gen_lab_grown_vb_gallery_migration.mjs`).
  **0177 ancak prod dağıtımından ve 10 URL'in 10'u 200 döndükten sonra uygulanır**; push önce `image_url`'i
  (01, yazısız hero) yükler. 14 üretim / 28 kredi: 10 kabul, 4 ret (gerekçeler `images/status.json`).

## 03 Flush Round (EON-FR6), 2026-11-08
- Girdi: sahibin Etsy linki 4512052520 (AarsanJewels, moissanite, 14K $800,91 indirimli). Etsy konteynere 403 veriyor;
  sayfa **Google çeviri vekiliyle** (`www-etsy-com.translate.goog/listing/<id>/<slug>?_x_tr_sl=tr&_x_tr_tl=en`) okundu,
  fotoğraflar `i.etsystatic.com`'dan doğrudan indi (JSON-LD: başlık, açıklama, fiyat aralığı, görsel URL'leri;
  `variation-selector-*` seçenekleri ve fiyatları).
- Tasarım: 6 × 1,5 mm, fırçalanmış yüz, iki cilalı faset kenar, merkez dışı (~3 : 2) tek cilalı kanal, kanalın üstüne
  flush oturan tek round. Referans 0,10 ct diyor; fotoğrafta taş bant genişliğinin ~1/3'ü = **~2,0 mm (≈0,03 ct)**
  (0,10 ct ≈ 3 mm, 1,5 mm duvara flush oturmaz). Açıklamada karat YOK, "about 2 mm" var.
- Fiyat kararı (sahip): liste **$1.800** → %25 vitrin → alıcı **$1.350**, her beden tek fiyat (US 16 dahil en kötü Offsite
  ≥ $50). Üretici teklifi YOK: liste gramı (`list_g14`, US 8½ 7,64 g) × $100 + taş $20 + takma $10. Kanıt:
  `2026-11-08-flush-round-pricing.md` + `price_model.py fr`.
- Panel taslağı: `supabase/migrations/0179_eon_lab_grown_fr6.sql` (üreteç `scripts/eon/gen_lab_grown_fr_migration.mjs`;
  onay `listing.json`'a yazılmadan çalışmaz). Ürün id `7675f0e3-9fae-4f6a-bca3-81b1562a6c17`, 75 varyant
  `EON-FR6-14K-{YG,WG,RG}-US040..160`, `ring_band`. Mühür `2f1eccd3a9bc2d9344ed06818a43456f` (sorgu DSP'ninkiyle
  aynı, `sku like 'EON-FR6-%'`). `EON-FROST-*` önekiyle çakışmaz (`EON-FR6-` ayırıcılı).
- Ortak modüller: `scripts/eon/lab_grown_band.mjs` (varyant satırları, mühür, taslak SQL) ve
  `scripts/eon/lab_grown_gallery.mjs` (galeri kapıları + SQL); 0176 ve 0177 taşındıktan sonra bayt bayt aynı üretildi.
- Galeri: Higgsfield, 10 kare, `03-flush-round/images/` (prompts.py → prompts.json, jobs.json, status.json,
  PROMPTS-REVIEW.md). Referans kırpımlar ref06'dan; "Aarsan" filigranı morfolojik kapamayla silindi, kırpımlar repoya
  ALINMADI. 15 üretim / 30 kredi: 10 kabul, 5 ret (gerekçeler `status.json`). Dosyalar `public/eon/lab-grown-fr6/01-10.jpg`,
  panel satırları `0180_eon_lab_grown_fr6_gallery.sql`; **0180 ancak prod dağıtımından ve 10 URL'in 10'u 200 döndükten
  sonra uygulanır.**

## 04 Hammered Star (EON-HS5), 2026-11-10
- Girdi: sahibin Etsy linki 4581494716 (BRIARLORE, 925 gümüş + moissanite, $175,81). Sayfa yine Google çeviri
  vekiliyle okundu. Referans: 5 mm, iç içe yuvarlak dövme izleriyle kaplı düz yüz, iki kenarda dar cilalı kenar,
  sekiz uçlu oyma yıldızların ortasında round taş. Referansın 2,3 mm iddiası fotoğrafla çelişiyor (taş genişliğin
  ~1/3'ü ≈ 1,5 mm; 2,3 mm taş 1,5 mm duvara güvenle oturmaz).
- **Sahip düzeltmesi (hero v1'den sonra):** "taşlar 4 adet eşit aralıkta konumlanmış olmalı" → DÖRT taş, bant çevresinde
  çeyrek tur (90°) arayla. Hiçbir açıdan dördü birden görünmez; önden bakınca ikisi görünür (referansın ilk fotoğrafı
  da böyle). Üreticinin 2026-11-04 notundaki **Model 3** (yıldız tasarım, 6 mm, 4 taş, 14K US10 $850, "casting ≈ $110")
  bu tasarıma çok yakın; tahminimiz 5 mm US10'da $825 maliyet, yani teklifle tutarlı (5 mm için muhafazakâr).
- Fiyat kararı (sahip, iki kart): liste **$1.800** → %25 vitrin → alıcı **$1.350**, her beden tek fiyat. Dört taşla
  maliyet US 8½'te $787 (6,37 g × $100 + taş $40 + takma $40 + ışın $40 + dövme $30); en kötü Offsite kârı en düşük
  US 16'da +$111; %35 vitrinde US 14 başabaş, US 16 −$52 (sahip bunu görerek $1.800'ü korudu). Kanıt:
  `2026-11-10-hammered-star-pricing.md` + `price_model.py hs`.
- Panel taslağı: `0182_eon_lab_grown_hs5.sql` (iki taşlı ilk hâl, uygulandığı gibi DONUK; üreteç md5 kapısıyla korur) +
  `0183_eon_lab_grown_hs5_four_stones.sql` (koşullu UPDATE: metin, `stone_count` 4, `setting_fee_cents` 2000 taş başı
  = yuva + ışın, meta veri, varyantlarda taş 0,05 ct / $40). Üreteç `scripts/eon/gen_lab_grown_hs_migration.mjs` artık
  0183'ü yazar. Ürün id `6414f890-0ffd-4325-a60f-b5ce121c00e0`, 75 varyant `EON-HS5-14K-{YG,WG,RG}-US040..160`,
  `ring_band`, mühür `84001e3e3e8310a04d5a86f7249c6fd3` (fiyat ve gram değişmediği için iki migration'da aynı).
  Panelin `variant_stone_cost` görünümü taş tarafını $120 görür; $30 dövme işçiliğinin alanı yok, meta veride durur.
- Galeri: `04-hammered-star/images/`. Doğal pencere ışığı; her metal kendi tamamlayıcı renginde zemin (sarı → mavi-gri
  arduvaz, çivit, denim, kobalt; beyaz → kumtaşı; rose → adaçayı; üçü birden → nötr kireçtaşı); renk karelerine
  siyah-beyaz referans. 23 üretim / 46 kredi: 10 kabul (3'ü kendi karesinin bant-genişliği düzenlemesi), 13 ret;
  gerekçeler `status.json`, düzenleme prompt'ları `jobs.json` → `edits`. Dosyalar `public/eon/lab-grown-hs5/01-10.jpg`,
  panel satırları `0184_eon_lab_grown_hs5_gallery.sql`; **0184 ancak prod dağıtımından ve 10 URL'in 10'u 200 döndükten
  sonra uygulanır.** Uygulandı 2026-11-11 (`20261111171123`, 10 URL canlıda 200 ve repoyla md5 birebir): 10 satır
  (pozisyon 0–9), mühür `5edd3c14d72a68f904b8ad95c2f71143`
  (`md5(string_agg(position||'|'||url||'|'||alt, E'\n' order by position))`), kapak 01, denetimde 10 + 1.

## 05 Half Eternity Pavé, taş seçimli (EON-HEP), 2026-11-11
- Girdi: sahibin Etsy linki 685259244 (NyFineJewelry / Nobel Yates, 5,0 yıldız, 320 yorum; 14K lab ~$373,50 alıcı) ve
  aynı listing'in 20 taşlık "Stone Available" tablosu: "new model all stone choices as specialization option". Sayfa
  Google çeviri vekiliyle okundu; fotoğraflar repoya alınmadı.
- Tasarım: 14K, 1,5 × 1,5 mm, üst yarıda tek sıra ~1,3 mm round taş, paylaşımlı mikro tırnak, alt yarı düz cilalı.
  Taş sayısı bedenle: yarım dış çevre / 1,45 mm → US 4 19, US 8½ 23, US 16 30 (kötümser; sabit sayı da olabilir).
- **Taş seçimi kişiselleştirmede, varyasyonda değil:** açılır liste "Stone" (zorunlu, 20 seçenek, varsayılan Lab Grown
  Diamond) `listing_metadata.personalizationQuestions` içinde; `lib/etsy/create-listing.ts personalizationFor` onu
  protokolün sorusu yerine Etsy'ye yazar. Etsy (canlı OpenAPI + personalization migration rehberi, 2026-11-11): 1–30
  seçenek, etiket ≤20 kr, dropdown'da `instructions` yok, `add_on_price` yalnız isteğe bağlı text_input'ta. Yani
  **kişiselleştirme fiyatı değiştiremez, tek fiyat en pahalı taşı da karşılar**; 20 taş × 75 varyant = 1.500 > 400
  ürün sınırı, varyasyon olamazdı. Etiketler ve FTC eşlemesi (lab taş "Lab Grown"/"Lab Created"/"Created" ile, doğal
  pırlantalar açıklamada "natural" ile, işlemler beyanlı): `2026-11-11-half-eternity-pave-pricing.md`.
- Fiyat kararı (sahip kartı): liste **$1.050** → %25 vitrin → alıcı **$787,50**, her beden ve her taş tek fiyat; US 16'da
  en pahalı taşla ($5/taş) en kötü Offsite kârı +$63. Taş eşlemesi önerildiği gibi kaldı. Kanıt: fiyat belgesi +
  `price_model.py hep`.
- Panel taslağı: `0185_eon_lab_grown_hep.sql`, uygulandı 2026-11-11 (`20261111175933`); gövdesi DONUK, üreteç
  `scripts/eon/gen_lab_grown_hep_migration.mjs` md5 kapısıyla korur (düzeltme yeni bir koşullu UPDATE migration'ıdır).
  Ürün id `306333d4-0903-46ea-af40-2b3e4602add6`, 75 varyant `EON-HEP-14K-{YG,WG,RG}-US040..160`, `ring_band`, mühür
  `54bb79369f3ccc574c28f829c9ede406` (canlı = meta veri = beklenen), kişiselleştirmede 20 taş. Varyant başına taş karatı
  ve taş + takma maliyeti (`products.setting_fee_cents` 0, çünkü taş sayısı bedenle değişir). Ortak modül
  `bandCells(…, stoneAt)` ve `bandMeta` kişiselleştirme alanlarını öğrendi; 0175–0184 bayt bayt aynı üretiliyor. Metin
  kapısı `checkListingText(L, { allowNatural })`; yedi negatif kontrol (niteliksiz diamond, 21 kr etiket, niteleyicisiz
  lab taş, tavanı aşan taş, eksik seçenek, silinen işlem beyanı, en pahalı taşta zarar eden fiyat) yakalandı.
- Galeri: `05-half-eternity-pave/images/`: 9 Higgsfield karesi (`prompts.py` → `prompts.json`, `PROMPTS-REVIEW.md`)
  + 10. kare taş tablosu, `stone_chart.py` ile yerelde dizilir (kredisiz, metni model yazmaz). **Sahip düzeltmesi (v1
  setinden sonra):** "taşlar yarım tur tam tur değil". v1'in 9 karesinin 6'sında sıra yarımı aşıp arka yarıya
  taşmıştı. Düzeltme: her poz için saat yüzü (yatık: 9 → 6 → 3, 6 kameraya en yakın; dik: 9 → 12 → 3), halka
  bloğunda "exactly half and no more", referans listing'in bütün-halka kırpımı yerine yalnız sıra kırpımları (o kırpım
  yarımdan geniş görünen kendi kaplamasını taşıyordu); 06 alçak yan görünümde iki kez taştı, dik poza geçti; 09 v3'te
  onaylı hero v2'nin gri kırpımı. 17 üretim / 34 kredi: 9 kabul (02, 04, 08 v1; 01, 03, 05, 07 v2; 06, 09 v3), 8 ret;
  gerekçeler `status.json`, her kabulün prompt'u gönderilen metinle birebir (`promptMd5`). Dosyalar
  `public/eon/lab-grown-hep/01-10.jpg`, panel satırları `0186_eon_lab_grown_hep_gallery.sql`; **0186 ancak prod
  dağıtımından ve 10 URL'in 10'u 200 döndükten sonra uygulanır.** Uygulandı 2026-11-12 (`20261112052839`; prod yayını
  `41fb224` READY, 10 URL canlıda 200 ve repoyla md5 birebir): 10 satır (pozisyon 0–9), mühür
  `8f76d63e40811b7e3ed7b87f8380afe0` (`md5(string_agg(position||'|'||url||'|'||alt, E'\n' order by position))`), kapak 01,
  `num_images` 10, varyant mührü değişmedi, denetimde 10 + 1.

## 06 Princess Channel, dokuz taş (EON-PC9), 2026-11-13
- Girdi: sahibin linki 25karats.com WB9262 "Classic 9 Stone Princes Cut Diamond Anniversary Band (1/2 ct.t.w.)" (14K,
  doğal GH/VS 0,45 ct, ~2,9 g, $1.669): "new model". Site Cloudflare 403, Google çeviri vekili 429 verdi; sayfa `r.jina.ai`
  okuyucu vekiliyle okundu, 4 fotoğraf doğrudan indi; repoya alınmadı.
- Tasarım: 14K, 3,0 × 1,8 mm düz üstlü bant; üstte iki ince cilalı ray arasında tek kanal, içinde dokuz 2 mm prenses
  lab-grown taş kenar kenara (~18 mm, çemberin ~dörtte biri, her bedende 9 taş); sıranın iki ucu düz cilalı duvar,
  gövdenin geri kalanı düz cilalı. Ölçü fotoğraftan (taş 69 px = 2 mm, raylar ~0,4 mm); 2 mm prensesin ~1,4 mm
  derinliği için 1,8 mm et (referans ~1,6 mm, konfor kesim).
- Fiyat önerisi: liste **$1.500** → %25 vitrin → alıcı **$1.125**, her beden tek fiyat. Kötümser maliyet (tam kesit gram,
  taş $14, kanal takma taş başı $10) US 8½'te $674,55; en kötü Offsite kârı en düşük US 16'da +$74; her beden ≥ $50 tabanı
  $1.465. Piyasa: Allurez'in aynı tasarımdaki lab-grown bandı $1.033 (indirimli). Kanıt:
  `2026-11-13-princess-channel-pricing.md` + `price_model.py pc`.
- Karar (sahip kartı 2026-11-13): fiyat "$1.500 → $1.125 (Önerilen)", galeri "9 kare + ölçü kartı (Önerilen)";
  `listing.json` `approval.authority`.
- Panel taslağı: `0189_eon_lab_grown_pc9.sql` canlıda (MCP 2026-11-13, sürüm `20261113171517`): ürün `9e1bb52e`, 75 varyant
  bağlı, mühür `26fcaf93e593bfceaa0bd5a26ae6ca6d`, başlık/açıklama/tag/malzeme md5'i listing.json ile aynı, audit 1 + 75.
  Üreteç uygulanan gövdeyi md5 ile kilitler (`701a7b1e…`); düzeltme yeni koşullu UPDATE migration'ıdır. Yedi negatif
  kontrol (niteliksiz diamond, konfor kesim iddiası, taban altı liste, bayat kâr tablosu, metinde karat, vesile tag'i,
  eksik tasarım cümlesi) yakalandı.
- Galeri: `06-princess-channel/images/`: 9 Higgsfield karesi (`prompts.py` → `prompts.json`, `PROMPTS-REVIEW.md`,
  parametreler `jobs.json`, seçilen/reddedilen çekimler `status.json`) + 10. kare ölçü kartı (`spec_card.py`, yerelde,
  kredisiz). Hero v1 referansla tuttu; set incelemesi dört karede tek kusur adlandırdı: 03 ve 06'da (dik) sıra kameraya
  bakan yan yüzden kumaşa indi (11-13 taş), 08'de halka parmaklara göre ~1,5 kat büyüktü, 09'da bütün halka kadrajda
  yatınca bant ~5 mm okundu. v2 03/06/09'u (bitiş "orta yükseklikteki iki en geniş noktanın çok üstünde", kamera ~40°;
  09 kadraj dışı halka) ve 08'in ölçeğini düzeltti; 08 sıkıştırma pozunda iki kez 8 taş verdi (simetrik sayı cümlesi de
  tutmadı), v4'te halka avuç içine yatırıldı ve 9 taş + ölçek tuttu. 15 üretim, 30 kredi (5.650,76 → 5.620,76).
  Dosyalar `public/eon/lab-grown-pc9/01-10.jpg` (2400×1792, meta veri sökülmüş, <1 MB). Galeri migration'ı
  `0190_eon_lab_grown_pc9_gallery.sql` (üreteç `scripts/eon/gen_lab_grown_pc_gallery_migration.mjs`) **canlıda**
  (MCP 2026-11-14, sürüm `20261114065902`): PR #505 merge edildikten sonra prod'da 10 URL'in 10'u 200 döndü ve indirilen
  dosyaların md5'i `status.json` ile birebir tuttu; ön koşul (taslak, Etsy'de yok, `image_url` boş, 0 görsel) sağlandı. Ürün
  `9e1bb52e`: 10 `listing_images` (sıra 0-9, 01-10.jpg), `image_url` 01.jpg, `num_images` 10, galeri mührü
  `md5(url|alt, sıraya göre)` = `52c1ea6a2fdc8f26d2855bc1d2c610ad` = status.json; audit 12 satır (ürün 2 + görsel 10).

## 07 Two-Tone Milgrain Channel, dokuz taş, 10K/14K/18K (EON-TMC9), 2026-11-13
- Girdi: sahibin 4 gerçek fotoğrafı (yapılmış parça, atölyede) + "New model. 10k 14k ve 18k 3 varyantlı". Repoya alınmadı.
- Tasarım: iki tonlu bant, beyaz altın raylar, her rayın iç kenarında beyaz milgrain hattı (tam tur), arada kubbeli cilalı sarı
  orta; önde sarı ortaya kesilmiş tek kanalda dokuz round taş kenar kenara, kanal son taşın biraz ötesinde yuvarlak uçla
  biter. Ölçek nesnesi yok, oranla ölçüldü (taş/milgrain arası 0,56-0,59, bant/dış çap 0,28-0,30, taş/dış çap 0,116, sıra
  çemberin ~üçte biri): **7,0 × 2,0 mm, 9 × 2,75 mm round lab-grown (~0,08 ct, toplam ~0,72 ct)**. Renk eksen değil, sabit;
  eksen **Karat (10K/14K/18K) × Ring Size US 4-16** yarım bedenler, 75 varyant `EON-TMC9-{10K,14K,18K}-US040..160`, `ring_band`.
- Fiyat önerisi (ayar başına her bedende tek fiyat, %25 vitrin): **10K $2.400 → $1.800, 14K $3.100 → $2.325, 18K $4.000 →
  $3.000**. Maliyet ayar ve beden başına üretici konvansiyonu (14K gram × $100; 10K/18K `derivePurchaseCentsPerGram`) ile
  iki tonlu $250 kuralının yükseği + taş $201,60 + kanal takma $90. Her beden ≥ $50 tabanları 2.305 / 2.980 / 3.830. Piyasa:
  Cirelli dokuz taşlı iki tonlu 1 ctw $2.425, Kay 6,7 mm iki tonlu milgrain $2.310 (indirimli). Kanıt:
  `2026-11-13-two-tone-milgrain-channel-pricing.md` + `price_model.py tmc`.
- Paket `07-two-tone-milgrain-channel/listing.json`; üreteç `scripts/eon/gen_lab_grown_tmc_migration.mjs` (ayar eksenli satırlar
  `scripts/eon/lab_grown_karat_band.mjs`; ayar kuralı ve V4 panelden doğrudan içe aktarılır). Kuru koşu mührü
  `e535d9acc96dd1e77d6c03e307eef31c`; sorgu DSP'ninki gibi, `Metal Color` yerine `Karat`. Sekiz negatif kontrol yakalandı.
- Karar (sahip 2026-11-14, "1a 2a 3a"): 1a fiyat ve 7 mm ölçü yukarıdaki gibi; 2a galeri 9 kare (önce hero, sahibin
  fotoğraflarıyla yan yana kontrol) + ölçü kartı, ~30 kredi, tavan 40; 3a sahibin ilk fotoğrafı (yakın çekim) son kare,
  düzenlenmeden. `listing.json` `approval.authority`.
- Panel taslağı: `0191_eon_lab_grown_tmc9.sql` canlıda (MCP 2026-11-14, sürüm `20261114075355`): ürün `c71b8664`, 75 varyant,
  mühür `e535d9ac…`, fiyatlar 2.400/3.100/4.000 (ürün satırı en düşük ayar), başlık/açıklama/tag/malzeme md5'i listing.json
  ile aynı, audit 1 + 75. Üreteç uygulanan gövdeyi md5 ile kilitler (`dcc554ed…`).
- Galeri planı: `07-two-tone-milgrain-channel/images/` (prompts.py → prompts.json, PROMPTS-REVIEW.md, jobs.json): 9 kare,
  referans sahibin fotoğraflarından yalnız yüzüğe kırpılmış renkli kesitler; 10. kare ölçü kartı (kredisiz). Sahibin
  düzenlenmemiş fotoğrafı Etsy'nin "en az bir gerçek fotoğraf" kuralını karşılayabilir (sahip kararı).
- Galeri (2026-11-14, `images/status.json`): 14 üretim = 28 kredi (tavan 40). Hero v1 sekiz taş verdi, kendisinden yalnız
  taş sayısı düzenlenerek dokuza çıktı. Set incelemesi: 08'de yedi taş ve pembe orta, tek düzenleme ikisini düzeltti; 06
  (yatan yüzüğün alçak önden görünüşü) iki kez sekiz taş verdi ve 01/07'yi tekrarlıyordu, profil karesine döndü (dik, kenar
  önde: 7 mm boyunca ray, milgrain, kubbe; tepede iki-üç taş ve kanalın yuvarlak ucu). Profilin tek kusuru cilalı sarıda
  fotoğrafçı ve kamera yansımasıydı, kendisinden tek düzenlemeyle silindi. Sıra: 01 hero, 02 sıra, 03 dik, 04 el, 05 düz
  arka, 06 profil, 07 koyu zemin, 08 avuçta ölçek, 09 kanal ucu, 10 ölçü kartı (`images/spec_card.py`, listing.json'dan,
  metin kapılı), 11 sahibin fotoğrafı (1512×2016, pikseller aynı; yalnız EXIF ve APP13 segmentleri söküldü).
  Dosyalar `public/eon/lab-grown-tmc9/01-11.jpg`; migration `0192_eon_lab_grown_tmc9_gallery.sql` (üreteç
  `scripts/eon/gen_lab_grown_tmc_gallery_migration.mjs`, md5 `847c283a…`). **Canlıda** (MCP 2026-11-14, sürüm
  `20261114163837`), #506 merge'ünden ve prod dağıtımından sonra: 11 URL canlıda 200 ve md5'leri status.json ile aynı;
  ön koşul tuttu (taslak, Etsy'de değil, galeri boş, son audit 0191). Ürün `c71b8664`: 11 `listing_images` (sıra 0-10),
  `image_url` 01.jpg, `num_images` 11, galeri mührü `md5(sıra|url|alt)` = `0cf49667…` = status.json, 75 varyant
  dokunulmadı. Paneldeki `listing_metadata.approval.blockers` içindeki "Gallery not attached yet" satırı 0191'in kilitli
  gövdesinden gelir ve artık bayattır; panel bu listeyi göstermez ve itişi bloke etmez.

## 08 Double Pear Toi et Moi, iki armut taş (EON-PEAR2), 2026-11-14
- Girdi: sahibin linki Etsy 1522527544 "1.55 TC Double Pear Cut Two Stone Ring • You N Me Wedding Ring" (moissanite,
  14K $537,11): "new model". Etsy 403 verdi; sayfa Google çeviri vekiliyle okundu (JSON-LD + varyasyon seçicileri),
  7 fotoğraf doğrudan indi; repoya alınmadı.
- Tasarım: 14K, 1,8 × 1,6 mm ince düz bant; üstte yan yana iki armut lab-grown taş, 8 × 6 mm (~1,0 ct) ve 5 × 3,5 mm
  (~0,22 ct). Uzun eksenler parmak boyunca, uçlar zıt yönde ve öbür taşa doğru hafif eğik; her taş alçak sepette üç
  tırnakla tutuluyor (uçta V, yuvarlak uçta iki). Referansın "1.25 + 0.30 ct" beyanı fiziğe göre ~%25 fazla (Allurez de
  8 × 6 mm armuta 1,00 ct diyor); karat, üretici teyidinden önce kamuya açık metne girmez.
- Fiyat önerisi: liste **$1.450** → %25 vitrin → alıcı **$1.087,50**, her beden tek fiyat. Kötümser maliyet US 8½'te
  $646,16: tam kesit gram + sepetler 1,0 g, 1 ct taş $200 (üreticinin ölçeği), 0,22 ct $280/ct, tırnak takma taş başı
  $20. En kötü Offsite kârı en düşük US 16'da +$133; %35 vitrinde de her beden ≥ 0. Her beden ≥ $50 tabanı $1.330.
  Piyasa: 1 ct lab-grown toi et moi $786–1.925. Kanıt: `2026-11-14-double-pear-pricing.md` + `price_model.py dp`.
- Paket `08-double-pear/listing.json` (`sculptural_ring`, Jewelry > Rings; toi et moi bant değil, Width ekseni yok).
  Üreteç `scripts/eon/gen_lab_grown_pear_migration.mjs` → `0193_eon_lab_grown_pear2.sql`, satırlar ortak
  `lab_grown_band.mjs`. Kuru koşu mührü `f6db68fcc34f248c9054a194f5a67ed7`. Beş negatif kontrol yakalandı: moissanite,
  metinde karat, kardeş listing sözcüğü, bayat kâr tablosu, niteliksiz diamond tag'i. Sahip onayı (`approval.authority`)
  yazılmadan migration dosyası yazılmaz.
- Galeri planı: `08-double-pear/images/` (prompts.py → prompts.json, PROMPTS-REVIEW.md, jobs.json). 9 kare; referanslar
  sahibin linkindeki fotoğraflardan siyah-beyaz sıkı kırpımlar (refPair, refTop, refFront, refSide), renk yalnız metinden.
  10. kare ölçü kartı (kredisiz). Prompt kapıları: iki taş, üç tırnak, zıt yön ve iç içe duruş, her pozda uçların yönü, el
  yalnız el karelerinde, yansıma cümlesi, yasak sözcükler (toi et moi, engagement, solitaire, moissanite, halo, sparkle,
  carat…). Kredi harcamadan önce kendi okumam üç kusur düzeltti: 07'de birbiriyle çelişen duruş ("on its side" +
  "looks down"), 04 ve 09'da taşları ~%40 büyük çizdirecek ölçek oranları.
- Karar (sahip 2026-11-14, "1a,2a,3a"): 1a fiyat $1.450 → $1.087,50 ve yukarıdaki ölçü/kapsam; 2a galeri 9 kare (önce
  hero, referans kırpımlarıyla yan yana kontrol) + ölçü kartı, ~20–26 kredi, tavan 40; 3a karat, üretici teyidine kadar
  kamuya açık metne girmez. `listing.json` `approval.authority`.
- Panel taslağı: `0193_eon_lab_grown_pear2.sql` canlıda (MCP 2026-11-14, sürüm `20261114175218`): ürün `4ea794fa`, taslak,
  Etsy'de değil, 75 varyant, mühür `f6db68fc…`, başlık/açıklama/tag/malzeme/onay md5'i listing.json ile aynı, audit
  1 + 75. Üreteç uygulanan gövdeyi md5 ile kilitler (`85007f77…`). Varyanttaki `stone_carat` (1,22) yalnız iç maliyet
  verisi; Etsy itişi onu okumaz (`lib/` içinde tek okuyucu uyarı merkezi).
- Galeri (2026-11-14, `images/status.json`): 18 üretim = 36 kredi (tavan 40; bakiye 5.083,4 → 5.047,4, fark yok). Hero v1
  referans kırpımlarıyla tuttu, ilk parti gitti; sahip "görsellerde damlaların yönü doğru değil" dedi. Yön yalnız taşların
  kameraya yüzünü döndüğü 02 (tepeden) ve 07'de (yatık, önden) doğruydu; halkanın dik durup önden ya da 45°'den göründüğü
  01/03/05/06/09'da model damlaları bant boyunca, çapraz ya da aynı yöne dizdi, 04'te büyük taş ele baktı. v2 ("devam"):
  her poz taşları kameraya yüzü dönük gösterir; yön fotoğrafın kendi düzleminde ve referansın el yönünde yazılır (bant
  yatayken büyük taş solda ucu aşağıda, küçük sağda ucu yukarıda; 07 v1 bunun aynasıydı). v2 01/03/06/07/09'da tuttu;
  04 v3'te (parmaklar yukarı, bant yatay: referans fotoğrafın kadrajı) ve 05 v3'te (v2 üç yüzükte de iki damlayı aşağı
  çevirdi; kabul edilen hero'nun taş kırpımı siyah-beyaz referans verildi) tuttu. Sıra: 01 hero (yatık, mavi-gri karo),
  02 taşlar tepeden, 03 yukarıdan (şambre), 04 elde, 05 üç metal, 06 beyaz, 07 rose, 08 profil, 09 iki parmak arası,
  10 ölçü kartı (`images/spec_card.py`, listing.json'dan, metin kapılı, karat yok). Dosyalar
  `public/eon/lab-grown-pear2/01-10.jpg` (2400×1792, meta veri yok, <1 MB); migration
  `0194_eon_lab_grown_pear2_gallery.sql` (üreteç `scripts/eon/gen_lab_grown_pear_gallery_migration.mjs`, md5
  `d78c61b4…`, galeri mührü `md5(sıra|url|alt)` = `5e9bcc95…`). **Canlıda** (MCP 2026-11-14, sürüm `20261114191133`),
  #507 merge'ünden ve prod dağıtımından (READY, alan adı bağlı) sonra: 10 URL canlıda 200 ve md5'leri status.json ve
  repo dosyasıyla aynı; ön koşul tuttu (taslak, Etsy'de değil, galeri boş, son audit 0193). Ürün `4ea794fa`: 10
  `listing_images` (sıra 0-9), `image_url` 01.jpg, `num_images` 10, galeri mührü `5e9bcc95…` = status.json; 75 varyant
  dokunulmadı (varyant mührü önce ve sonra `0ea11e47…`); uygulanan gövdenin md5'i dosyayla aynı (`d78c61b4…`); audit
  10 + 1. Paneldeki `listing_metadata.approval.blockers` içindeki ilk satır ("Photos come from a separate gallery
  migration…") 0193'ün kilitli gövdesinden gelir ve artık bayattır; panel bu listeyi göstermez ve itişi bloke etmez.

## 09 Satin Diamond Edge, iki kenar tam tur, resize olmaz (EON-SDE6), 2026-11-21
- Girdi: sahibin 4 gerçek fotoğrafı + 6,8 sn video (2026-11-19, atölye: kırmızı tutucu, havlu; repoya alınmadı) + "new model.
  but this model do not accept resizing due to its diamonds are whole circle ... 3karat, all us and half sizes, 3 gold color".
- Tasarım: 6,0 × 1,8 mm düz bant, ortası fırçalı saten (çizgiler bant boyunca, ~4 mm); **İKİ** kenarda 45° cilalı pah ve her pahta
  tam tur tek sıra ~1,3 mm round lab-grown taş, taşlar arası küçük boncuk, sıraların içinde ince cilalı dudak; iç cilalı. Ölçek
  nesnesi yok, oranla ölçüldü (taş ~32 px, adım ~36 px). İlk okumam tek kenardı; sahip kartında (2026-11-21) "Both edges" dedi
  (foto 2'nin alt kenarı ve video kareleri 131-137 ikinci sırayı kenardan gösteriyordu). Taş: 2 × (US 4 36, US 8½ 44, US 16 56).
  Resize olmaz (açıklamada ayrı bölüm + gerekçe + beden ölçtürme önerisi).
- Eksen Karat × Metal Color × Ring Size US 4-16 yarım bedenler = 225 varyant (Etsy üç eksen ≤ 400, slot 516/513/514),
  `EON-SDE6-{10K,14K,18K}-{YG,WG,RG}-US040..160`, `ring_band`. Ortak modül `scripts/eon/lab_grown_karat_color_band.mjs`,
  üreteç `scripts/eon/gen_lab_grown_sde_migration.mjs` → `0195_eon_lab_grown_sde6.sql` (onaysız kuru koşu; mühür
  `caa0e2ed9f235d8e0682254b5df3feab`, sorgu TMC9'unki gibi + `Metal Color`).
- Fiyat (iki sıra; ayar başına her beden ve renkte tek fiyat, %25 vitrin): sahip kartı 2 onaylı **10K $2.650 → $1.987,50,
  14K $3.150 → $2.362,50, 18K $3.850 → $2.887,50**; tabanlar 2.615 / 3.105 / 3.720. Kart 1'de tek sıra için seçilen
  2.100 / 2.600 / 3.250 iki sırada US 12'den zarar ediyordu, kullanılmadı. Piyasa: Blue Nile 6,5 mm iki kenarda sıralı doğal
  1/2 ct, resize olmaz, $2.541. Kanıt: `2026-11-21-satin-diamond-edge-pricing.md` + `price_model.py sde`.
- Panel taslağı **0195 canlıda** (`20261121083508`): 1 ürün + 225 varyant, mühür `caa0e2ed…` birebir, başlık/açıklama/tag md5
  `listing.json` ile aynı, audit 1 + 225 insert. Etsy'ye yazılmadı.
- Metin kapıları: ortak lab-grown kapısı (niteliksiz "diamond" ilk taslakta resize bölümünde yakalandı), tek kenar metni sızıntı
  kapısı (eski metinle negatif kontrol), panelin `specProblems` ve `publicTextProblem` kapıları temiz.
- Kart (2026-11-21): galeri 9 kare + ölçü kartı onaylı (~26 kredi, tavan 40); gerçek fotoğraf foto 4, son kare; tasarım iki kenar.
  Galeri planı `09-satin-diamond-edge/images/` (prompts.py → prompts.json, PROMPTS-REVIEW.md, jobs.json), iki sıraya göre yeniden
  yazıldı: hero, sıra yakın, göz hizası profil (iki sıra), erkek eli (iki ışık çizgisi), üç renk, beyaz, rose, avuçta ölçek, taşlı
  kenar karşıdan tam daire.
- Galeri (2026-11-21): 11 üretim, 22 kredi (tavan 40), 9 kabul. Hero v1 sahibin kırpımlarıyla yan yana tuttu. Set kontrolü: 05 v1
  üst sırayı bandların iç duvarına çizdi → v2 kabul edilen hero'nun siyah-beyaz kırpımı referans + "üst sıra dışta, iç duvar
  taşsız" cümlesi; 08 v1 avuçta ~%30 büyük ve sarı karede rose tonu (hue 25) → v2 ölçek tek parmak genişliğine sabitlendi
  ("asla avucun üçte biri değil"), "yellow gold, not rose gold", sarı hero kırpımı referans. Yeniden çekimler `retakes.py`
  (v1'den assert'li cümle değişimi). 10. kare `spec_card.py` (eksenden tam daire + 45° pahlı kesit, ölçekli, karat/gram yok),
  11. kare sahibin foto 4'ü bayt bayt (meta veri segmenti yoktu). `public/eon/lab-grown-sde6/01-11.jpg`, kayıt `status.json`.
  Galeri migration'ı `0196_eon_lab_grown_sde6_gallery.sql` (üreteç `scripts/eon/gen_lab_grown_sde_gallery_migration.mjs`)
  **canlıda** (sürüm `20261121113453`; bu satır 2026-12-06'ya kadar "uygulanmaz" diyordu, bayattı).
- Etsy (2026-12-06 okundu): ürün `2c624729` 2026-11-21 22:33'te Etsy'ye taslak olarak çıktı (`etsy.listing_create`, listing
  4622771708) ve şu an **aktif**; Etsy senkronu `products.sku`'yu boşalttı, `image_url`'i Etsy CDN'ine çevirdi, 11 galeri satırı
  duruyor. Başlık Etsy'de iki kez değişti: 11-24 aynasında "Mens Eternity Band, 10K 14K or 18K Gold, 6mm Brushed With Lab Grown
  Diamond Edges", 11-30 aynasında "Eternity Ring 14K Solid Gold Men's Diamond Band, 6mm Brushed Finish". Son başlıkta "lab grown"
  yok, dört tag'de niteliksiz "diamond" var (açıklama hâlâ lab grown diyor; FTC §23.12 niteleyiciyi ister). Sahibe bildirildi,
  Etsy'ye yazılmadı.

## 10 Greek Key Wedding Band Set, eşleşen iki yüzük (EON-GKS7), 2026-12-05
- Girdi: sahibin linki TDN Stores "Amphion 7mm Wide, Diamond Wedding Ring Set 0.15 Ctw" (HH286267) + "new listing with this
  couple ring create images with higgsfield eon visual language". Sayfa doğrudan okundu (Magento; seçenek fiyatları
  `Product.Options` JSON'unda), yedi 700 px render indi; repoya alınmadı. Aynı tasarım LoveWeddingBands'de (11_9913500).
- Tasarım: iki 7 mm bant, fırçalı saten yüz, iki kenarda cilalı dar pah ve hemen içinde ince oluk, yüze kesilmiş Yunan anahtarı;
  taşlı yüzükte anahtar önde durur, cilalı dar panelde bant boyunca beş ~2 mm round lab-grown taş (her biri kare yuvada);
  anahtarlı yüzük taşsız. Kalınlık önerisi 1,8 mm (referans 2,0).
- Yapı: tek listing, iki yüzük aynı ayar ve renk; Karat × Metal Color = 9 varyant (`EON-GKS7-{10K,14K,18K}-{YG,WG,RG}`), bedenler
  iki zorunlu açılır listede (`listing_metadata.personalizationQuestions`, 25 seçenek US 4-16). 625 beden çifti varyasyon olamaz
  (Etsy ≤ 400). `ring_band`, Bands 1232. Kişiselleştirme fiyatı değiştiremez: ayar başına tek fiyat 16 + 16 çiftini de karşılar.
- Fiyat önerisi (1,8 mm, %25 vitrin): **10K $3.550 → $2.662,50, 14K $4.800 → $3.600, 18K $6.400 → $4.800**; her çift ≥ $50
  tabanları 3.445 / 4.640 / 6.145. Alternatifler 2,0 mm 3.900 / 5.300 / 7.050 ve 1,5 mm 3.050 / 4.100 / 5.400. Kanıt:
  `2026-12-05-greek-key-set-pricing.md` + `price_model.py gks`.
- Paket `10-greek-key-set/listing.json`; üreteç `scripts/eon/gen_lab_grown_gks_migration.mjs` → `0197_eon_lab_grown_gks7.sql`
  (onay yazılmadan kuru koşu; mühür `a7efca75773d0a9b886d3efce4615a58`, sorgu `sku|Karat|Metal Color|price|gram`). Panel kapıları
  (`specProblems`, `publicTextProblem`) temiz; altı negatif kontrol (niteliksiz diamond, metinde karat, bayat kâr tablosu, konfor
  kesim, eksik beden seçeneği, taban altı fiyat) yakalandı.
- Galeri planı `10-greek-key-set/images/` (prompts.py → prompts.json, PROMPTS-REVIEW.md): 9 kare + ölçü kartı. Referans TDN
  render'larından yüzük başına sıkı kırpım (`refHer`, `refHis`; büyük filigran dışarıda, soluk tekrar eden logo izleri prompt'ta
  adıyla yok sayılır). Taş sırasının yönü poza göre (dik: yukarıdan aşağı; yatık ön duvar: soldan sağa; parmakta: bir yandan
  öbürüne); "diamond ring" yerine "five-stone ring", panel "frame" değil (kadrajla karışıyordu).
- Eski taslak: `EON-AMPHION-7MM-SET` (2026-11-08, başka bir araçtan; varyantsız, fiyatsız, doğal taş ve AI beyanı taşıyan metin,
  10 görsel Supabase depolamasında). Dokunulmadı.
- **Engel (2026-12-05):** Supabase projesi kısıtlı (`exceed_storage_size_quota`; org `free` planda, depolama 4,99 GB, DB 821 MB);
  REST, auth ve storage 402 döndürüyor, yani panel ve her Etsy itiş rotası kapalı. Son başarılı cron 2026-11-30 08:44.
  2026-12-06 17:06Z yeniden sınandı: hâlâ 402.
- **Sahip kartı 2026-12-05:** 1,8 mm, 10K $3.550 / 14K $4.800 / 18K $6.400 (alıcı %25 vitrinle $2.662,50 / $3.600 / $4.800); gravür
  yok; galeri "hero önce" (~26 kredi, tavan 40); panel kapalı için "temizlik planı". Panel taslağı **0197 uygulandı**
  (canlı ad `20261205211337 0197_eon_lab_grown_gks7`; ürün `b9c83d2f-8d39-4045-9a31-5817804c7b0a`, 9 varyant, mühür `a7efca75…`;
  başlık, açıklama, tag, malzeme ve `listing_metadata` md5'leri dosyayla birebir, 10 audit satırı). Uygulamadan önce açıklamadaki
  "set flush" taş iddiası düzeltildi (tasarım: kare yuvada köşe boncukları) ve üreteç açıklamada flush iddiasını reddediyor.
- **Galeri:** 9 Higgsfield karesi + yerelde dizilmiş ölçü kartı → `public/eon/lab-grown-gks7/01-10.jpg`, galeri migration'ı
  **0198** (merge + prod dağıtımı + 10 URL 200 olmadan uygulanmaz). 26 kredi (13 çekim). Hero dört çekim: v1 taş/bant 0,45
  (tasarım 0,29) → tek değişiklikli düzenlemelerle v2 boy, v3 tek panel, v4 anahtar deseni referansın büyük kenetli kancasına
  (03 referans varyantını gösterince). 05 v1 taşlı yüzükte deseni kaybetti → düzenleme; çekilmemiş 04, 06-09'a "desen panelin
  iki yanında görünür" cümlesi eklendi, beşi de tuttu. Oranlar tam çözünürlükte koordinatla ölçüldü. Kayıt: `images/jobs.json`,
  `images/status.json`; ölçü kartı `images/spec_card.py`.
- **Galeri canlıda** (MCP 2026-12-06, sürüm `20261206171105`), #512 merge'ünden (`7c66fd4`) ve prod dağıtımından (READY, alan adı
  bağlı) sonra: 10 URL canlıda 200, md5'leri main'deki dosyayla ve status.json ile aynı; ön koşul tuttu (taslak, Etsy'de değil, galeri
  boş, `image_url` boş). Ürün `b9c83d2f`: 10 `listing_images` (sıra 0-9, source url), `image_url` 01.jpg, `num_images` 10, galeri
  mührü `md5(sıra|url|alt)` = `396d435a…` = status.json; 9 varyant dokunulmadı; uygulanan gövde, dosyanın sondaki satır sonu hariç
  birebir aynısı (`a5d71426…`); audit 10 insert + 1 update. `listing.json` ve paneldeki "Gallery not attached yet" satırı 0197'nin
  gövdesinden gelir ve artık bayattır (TMC9/PEAR2 ile aynı); panel bu listeyi göstermez ve itişi bloke etmez.
- **Etsy taslağı** (2026-12-06, sahip: "Merged, push the listing to etsy as draft"): Supabase hâlâ 402, yani `ops/drafts-push`
  koşamaz. Taslak sahibin Alura bağlantısıyla açıldı (`create_my_listing`, yalnız taslak): **listing 4633782254**, durum `draft`.
  Sözleşme panelin `createDraftListingFromProduct`'ından birebir: içerik canlı satırdan (repo ile DB md5'leri eşit), açıklama panelin
  `stripPublicDescription` zincirinden geçti (değişmedi), Karat × Metal Color custom slot 513/514 (fiyat ve SKU slotlarda, SKU
  sırası), iki zorunlu beden açılır listesi, Bands 1232, `who_made i_did`, `made_to_order`, kargo profili mağazanın tek profili
  `280617172615`, iade politikası ilk politika `1399239750589` (mağazanın 194 listing'i), işlem profili ilk made_to_order
  `1402619742170` (3-5 gün), koli 4×4×2 in 3 oz, `should_auto_renew` false. Panel kaydı: önce `draftTransfer: sending` kilidi (CAS),
  sonra `etsy_listing_id` + url + `draftTransfer` (route `alura/create_my_listing`, change `chn_01M965M0GAPSE83B5XMBJNN98W`, `sent` =
  gönderilen tag ve açıklama) ve `etsy.listing_create` audit satırı. Geri okuma (Alura, Etsy anlık görüntüsü): başlık, açıklama
  (sha256[:32] `a06aecb4…` = gönderilen metin), 13 tag, 10 malzeme, 9 varyant/SKU/fiyat, 2 × 25 beden, profiller, koli birebir.
- **Kusur, giderildi:** Alura on dosyayı eşzamanlı yükledi (her rank 1 okunuyordu); Etsy kopyaları küçültülmüş görüntü
  karşılaştırmasıyla eşlendi (en iyi fark ≤ 0,22, sonraki ≥ 31): sıra 02, 03, 05, 08, 01, 04, 06, 07, 09, 10, yani ilk kare hero
  değil 02'ydi. İlk `image_changes.order` (01..10) onay isteminde reddedildi, hiçbir şey yazılmadı; sahip "ops, yanlışlık, yeniden
  iste" deyince ikinci çağrı 17:23:02Z'de uygulandı (change `chn_01M9662TAZK1PG6M4DT3TV5KWP`). Taze senkron: ranklar 1..10, birincil
  görsel `9040406059` = 01; Etsy kopyaları sırayla yeniden indirilip eşlendi, 01..10 birebir. `draftTransfer.status = created`.
  Yayın yine sahip kararı: Etsy en az bir düzenlenmemiş gerçek fotoğraf ister (playbook 04).
- **Depolama temizlik planı:** `docs/supabase-depolama-temizlik-plani-2026-12.md` (hiçbir şey silinmedi; temizlik tek başına kısıtı
  hızlı kaldıramaz: Storage API 402, kullanım fatura dönemi bitene kadar sayılır; öneri Pro + güvenli adımlar).

## Üreticiye açık sorular (cevap gelmeden Etsy'ye çıkmaz)
0. **(2026-11-07, DSP canlı)** $550 (Model 1) ve $1.150 (Model 2) fiyatlarına taş ve taş takma dahil mi? Model 2'de
   11,5 g × $100 = $1.150 tam tuttuğu için konvansiyon "gram × $100 + taş + takma ayrı" görünüyor; DSP'de taş ve takma
   ayrıysa en kötü Offsite kârı $134'ten $4'a (taş ~$100/ct) ya da −$136'ya (taş $280/ct) düşer. Sahip: fiyat aynı,
   önce sor. Model 2 için ayrıca: 6 × 2 mm baget 0,35 ct mi, fiyat bedenle değişir mi?
1. $550, US 4–10 için tek fiyat mı? (not "örn. size 7" diyor; US10'da altın +$42.)
2. Taşların rengi/berraklığı (referans D/VS1 iddia edilmedi; `stone_color/clarity` boş).
3. Beyaz altın rodyum kaplı mı? (FTC §23.7 beyan; metinde kaplama iddiası yok.)
4. Üretim süresi (referans 6–8 hafta; metin kargo profiline atıf yapıyor).
5. Numune fotoğrafı: gerçek, düzenlenmemiş, ≥2000 px, ilk kare tek ürün; sonra 10'lu set.
6. **(2026-11-08, FR6)** 6 × 1,5 mm faset + kanal + tek flush round için fiyat (gram × $100 + taş + takma mı?); 1,5 mm
   duvara flush oturacak en büyük round (tasarım 2,0 mm ≈ 0,03 ct); daha büyük taş istenirse minimum kalınlık.
7. **(2026-11-10, HS5)** Bu tasarım Model 3 (yıldız, 4 taş) ile aynı iş mi? 5 × 1,5 mm dövme yüzle fiyat ve "casting
   ≈ $110" o fiyatın içinde mi? 1,5 mm duvarda yıldız yuvasına oturacak taş (tasarım 1,5 mm ≈ 0,013 ct; referans 2,3 mm
   diyor); dört yıldız çeyrek tur arayla (US 8½'te merkezden merkeze ~17 mm) bedenle nasıl ölçeklenir, kaç beden
   resize aralığı bozmadan yapılır; taş rengi/berraklığı, beyaz altında rodyum, üretim süresi.

8. **(2026-11-11, HEP)** 1,5 × 1,5 mm bant, üst yarıda ~1,3 mm round taş, paylaşımlı mikro tırnak: fiyat (gram × $100
   + taş + taş başı takma mı; mikro tırnakta takma kaç $?); taş sayısı bedenle mi (US 4 19 → US 16 30) sabit mi; 20 taşın
   hepsi bu boyda bulunur ve bu tırnakla takılır mı (opal, aytaşı, turkuaz, oniks, inci genelde kabaşon/boncuk, inci pim
   ya da kap ister); lab-grown renk/berraklık, beyaz altında rodyum, üretim süresi.

9. **(2026-11-13, PC9)** 3,0 × 1,8 mm bant, üstte 9 × 2 mm prenses lab-grown taş kanal yuvada: fiyat (gram × $100 + taş +
   taş başı kanal takma mı, kanal takma kaç $?); 2 mm prenses için en az kalınlık (öneri 1,8 mm; referans ~1,6 mm), iç
   yüzey konfor mu düz mü; ~18 mm'lik dokuz taşlık sıra her bedende aynı mı, resize arkadaki düz kısımdan kaç beden
   yapılır; taş rengi/berraklığı, beyaz altında rodyum, üretim süresi.

10. **(2026-11-13, TMC9)** Fotoğraftaki iki tonlu milgrain kanal bandın ölçüsü: genişlik ve kalınlık (tasarım 7,0 × 2,0 mm,
    yalnız oranla ölçüldü), taş boyu ve sayısı (tasarım 9 × 2,75 mm round, ~0,72 ct; bedenle sabit mi), numune hangi beden;
    fiyat gram × $100 + taş + taş başı kanal takma mı, iki ton ayrıca ücret mi, 10K ve 18K $/g; iç yüzey beyaz mı; resize
    aralığı; taş rengi/berraklığı, beyaz altında rodyum, üretim süresi.

11. **(2026-11-14, PEAR2)** 1,8 × 1,6 mm ince bant, üstte 8 × 6 mm ve 5 × 3,5 mm armut lab-grown, her biri üç tırnaklı
    alçak sepette: fiyat gram × $100 + taş + taş başı tırnak takma mı, takma kaç $; 8 × 6 mm armut ~1,0 ct mı ve "1 ct
    $200" ölçeği armuta da uyar mı, 5 × 3,5 mm armut (~0,22 ct) kaç $; bant kalınlığı (tasarım 1,6 mm), sepet ve tırnak
    gramı (tasarım 1,0 g), taşların banttan yüksekliği; resize aralığı; taş rengi/berraklığı, beyaz altında rodyum,
    üretim süresi, fiyat bedenle değişir mi.

## Diğer teklifler (aynı not, ileride)
- Model 2: 6 mm baguette eternity, 2,20 mm min kalınlık, 6×2 mm taş 0,35 ct, taş $280/ct,
  8½ beden 11,5 g → $1.150 + taş takma $10.
- Model 3: yıldız tasarım 6 mm, 4 taş, 14K US10 $850; "casting ≈ $110 gibi düşün".
- Tek taş ölçeği (taş başına): 1 ct $200, 2 ct $400, 3 ct $700, 4 ct $900–1.000.
- Üreticinin uyarıları: küçük taşla başla; resize ve iade; tam tur resize olmaz; fiyat bedenle oynamasın.
