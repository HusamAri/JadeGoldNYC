# CLAUDE.md — Jade Gold NYC Yönetim Paneli

Jade Gold NYC Etsy mağazası için uçtan uca yönetim/raporlama paneli. Tüm süreçler
(satış, maliyet, analiz, tasarım, yorum) burada işlenir, kalıcı **şirket hafızası**
(denetim logu) olarak loglanır ve raporlanır.

## Stack
- **Next.js 16** (App Router, TS, React 19, Turbopack) — `cookies()`, `params`,
  `searchParams` **async**'tir (`await` edin).
- **Supabase** (Postgres + Auth + Storage + RLS). İstemciler `lib/supabase/`.
- **Tailwind v4** (CSS tabanlı tema, `app/globals.css`) + el ile yazılmış shadcn/ui
  bileşenleri (`components/ui/`). shadcn CLI bu ortamda erişilemiyor — bileşenleri elle ekleyin.
- Kök istek ara katmanı **`proxy.ts`** (Next 16; eski `middleware` konvansiyonu).

## Mimari desenler
- **Auth:** `lib/auth.ts` (`requireUser`/`requireMembership`). `(dashboard)/layout.tsx`
  asıl kapı. `proxy.ts` oturum tazeler + korumalı rotayı `/login`'e yönlendirir.
- **Modül deseni** (Satışlar referans): `app/(dashboard)/<modul>/` içinde
  `page.tsx` (RSC liste) + `actions.ts` (server actions: create/update/delete) +
  `yeni/`, `[id]/`, `[id]/duzenle/`. Okumalar `lib/db/queries/`, doğrulama
  `lib/validations/` (zod). Yeni modül = bu beş parçayı kopyala.
- **Şirket hafızası:** Postgres trigger'ı (`supabase/migrations/0011`) her
  create/update/delete'i `audit_log`'a yazar; `actor_id = auth.uid()`. Semantik
  olaylar (login, csv.import, etsy.*) `lib/audit.ts` `logAudit` → `log_audit` RPC.
  `etsy_connection` BİLEREK trigger'sız (token sızmasın).
- **Para:** her zaman tam sayı **cent** + `currency`. `lib/money.ts`.
- **CSV import:** `lib/csv/` (papaparse + mappers). İstemci ayrıştırır/önizler,
  `commitSalesImport` server action yazar (`onConflict: org_id,etsy_receipt_id`).
- **Etsy:** `lib/etsy/` (OAuth2-PKCE + auto-refresh client + sync). API route'ları
  `app/api/etsy/{connect,callback}`. Kimlik bilgileri girilene kadar inert.

## Komutlar
- `npm run dev` · `npm run build` · `npm run lint` · `npm run typecheck`
- Provizyon: `supabase/migrations/0001..0013` sırayla uygulanır (Supabase SQL/MCP).
  Ayrıntı: `README.md`.

## Kredi harcayan dış araçlar (Higgsfield, Magnific vb.)
- **Tek istek = tek üretim. `count` DAİMA 1.** Kullanıcı açıkça "N varyant üret"
  demedikçe çoklu üretim YOK — varyant önerisi bile yapılmaz. Batch araçları
  (`generate_image_batch` vb.) yalnız kullanıcının saydığı iş kalemleri için.
- **Üretmeden önce prompt'u kullanıcıya göster, onay al.** Üretim geri alınamaz
  ve krediyi anında yakar.
- NEDEN: Higgsfield MCP'sinin ergonomisi çoklu üretime eğimli (sunucu talimatı
  batch ile açılır; `jobs_wait`/`show_generation_by_ids` yalnız filo için vardır;
  `generate_image` daha ikinci cümlesinde "count 2-4 for variants" der). Tek onay
  kapısı `use_unlim`'dir ve o da SADECE ücretsiz deneme bakiyesini korur —
  **ödenmiş kredi için hiçbir onay kapısı yoktur**. `count` varsayılanı 1'dir;
  1'den yukarı çıkmak her zaman bilinçli bir karardır ve kullanıcıya aittir.
- Vaka (2026-08-15): "evlenme duyurusu fotoğrafı" (TEK görsel) istendi; `count: 3`
  iki kez gönderildi → 6 üretim, 12 kredi, 10'u fazladan.

## Notlar
- **Amuletta 3.0 · V7 tema (2026-11-04):** panel üç iş (Satış & Kâr, Etsy'ye
  Taslak, Stok & Fiyat) + Ayarlar; kurallar `docs/amuletta-2/plan.md` §5.
  Palet: sis grisi zemin, mürekkep metin, TEK vurgu asit (`--neon`, metinde
  `--neon-ink`), tozlu mavi yalnız `.gcard` dekor kartında. Yüzeyler düz ve
  hairline'lı; cam yok; neumorph YALNIZ göstergelerde (`.bezel .screen .lcd
  .fm .knob .seg`, `components/instruments`). Her bölüm aynı temada farklı
  iskelet kullanır (defter / galeri / kumanda masası / düz liste). Yeni renk
  token'ı `:root, [data-tone]` bloğuna yazılır (özel özellikler çözülmüş
  miras alınır). Altın/yeşil/mor literal ekleme; durum rengi
  `--positive/--negative`. Next bu konteynerde çalışmaz: tema değişikliğini
  `node scripts/theme-lab/compile.mjs` + `shoot.mjs` ile derle ve ölç.
- **Etsy yönetimi (her mağaza):** Etsy'ye dokunan her işte önce `docs/etsy-playbook/INDEX.md`
  (konu → dosya tablosu), sonra YALNIZ o işin konu dosyası okunur; `source/` okunmaz.
- **EON görsel dili (sahip referansı 2026-12-08):** EON için görsel, prompt ya da galeri işinden
  önce `docs/eon/visual-language.md` okunur (sahibin seçtiği dört listing + aynı ailenin beyaz ve
  rose'u; ölçülmüş palet, metal, ışık, çekim listesi S1-S11, prompt blokları, QA). Akdeniz gün
  ışığı natürmortu: traverten/sıva/keten, metale göre tek aksan renkli cam (sarı aqua-teal ya da
  amber, beyaz aqua, rose gül-mor), yasemin, sert güneş. Renk görünür nesnede, ışık beyaz gün
  ışığı; kaynağı kadraj dışında renkli ışık lekesi yok. 2026-11-10…12-05 "tek pencere, nötr
  zemin, metal tek doygun öğe" brief'i geçersiz.
- **Muhasebe kontrol döngüleri (0178 + 0181, 2026-11-09; 0181 canlıda MCP adı `0179_accounting_checks_fixes`):** `accounting_checks(org)` 14 salt
  okunur kontrolü Uyarı Merkezi'ne düşer (ledger bakiye zinciri ve tazeliği, iade kuyruğu,
  sipariş ücreti farkı, iptalde COGS, ShipStation, reklam verisi, postaj çift sayımı,
  maliyet kaynağı çakışması). Fonksiyon security invoker: okuduğu her tablonun
  authenticated select politikası olmalı (`etsy_connection`'da yok, oturum boş görür
  ve kontrol sessizce yeşil kalır). Etsy yeni bir
  `ledger_type` yazarsa `ledger_type_unknown` yanar: türün gerçek satırını oku,
  `etsy_ledger_type_classes`'a migration ile ekle; tahminle sınıflama. Muhasebe
  işinde önce `docs/muhasebe/senaryo-matrisi.md`. `REFUND_GROSS` siparişe payment
  id ile DEĞİL aynı saniyedeki `sales_tax_refund` (receipt) ile bağlanır.
- **Veritabanı 2026-12-11'de yeniden kuruldu:** eski Supabase projesi silindi; panel artık
  `amuletta-panel` (`nbbsqbummfzlkpwsdtct`, us-east-1, free: 500 MB veritabanı, 1 GB dosya) üzerinde.
  Durum, kayıplar ve sipariş takibi kuralları: `docs/siparis-takibi.md`. Bu tarihten eski notlardaki
  canlı ölçümler (satır sayıları, mühürler, `sewbrqflcrlgczilrusw`) geçmişe aittir.
- **Prod adresi: `https://amuletta.artifactstudio.info`** (custom domain). Panel
  linki verirken bunu kullan — `jade-gold-nyc.vercel.app` diye bir alias YOK,
  uydurulmuş adres `DEPLOYMENT_NOT_FOUND` verir (vaka 2026-08-20). Vercel
  alias'ları `jade-gold-nyc-husamaris-projects.vercel.app` ve
  `...-git-main-...` biçimindedir; deployment-hash'li URL'ler kalıcı değildir.
  Doğrulama: `curl -o /dev/null -w "%{http_code}" <url>/api/ops/es-pull` → 401
  (rota var, token yok) beklenir; 404 gelirse adres yanlıştır.
- Supabase istemcileri tipsiz; sorgular `lib/types.ts` alan tiplerine cast eder.
  Provizyon sonrası `supabase gen types` ile `types/database.types.ts` üretilebilir.
- Para alanları formlarda metin (örn. "12,34"); action'da `parseMoneyToCents`.
- Dev tooling (superpowers/codegraph) için `docs/dev-tooling.md`.
- **by Artifact Studio Jewelry listing matrisi = 3 eksen, TAM ızgara** (kullanıcı
  talimatı 2026-09-26): `Karat` (10K/14K/18K) × `Metal Color` (Yellow/White/Rose
  Gold) × beden ekseni (yüzükte `Ring Size` US 3–16 tam + yarım). Hiçbir
  karat/renk kombinasyonu atlanmaz (18K beyaz/rose dahil); yapı istisnası
  ancak kullanıcı açıkça söylerse. 3 eksen Etsy'de en çok 400 ürün. Etsy'ye
  çıkmış taslağın yapısı `app/api/ops/inventory-rebuild` ile panelden yeniden
  kurulur (varsayılan yalnız `draft`; aktif listing `active=1` ve sahibin açık talebiyle; kuru varsayılan, tam ızgara şartı).
  İstisna (sahip onayı 2026-10-09): iki tonlu (iki altın renkli) parçada
  `Metal Color` değerleri gövde/aksan çiftidir: `Yellow/White Gold`,
  `White/Yellow Gold`, `Rose/White Gold` (ilk metal = ana metal; `&` değil `/`,
  Etsy `&`'yi kodlar). Eksen yine 3 değer, ızgara yine tam. Düz etiket
  (`White Gold` vb.) iki metalli parçaya asla konmaz. Ayrıntı:
  `docs/artifact-studio/evil-eye/01-design-direction.md` "Variant grid".
- **EON iki tonlu (two-tone) yüzük = 1,6 mm kalınlık, yalnız 4–8 mm genişlik,
  $250 işçilik** (sahip talimatı 2026-09-29). Üretici iki tonluyu bu aralığın
  dışında yapamıyor: 4 mm altı ve 8 mm üstü genişlik iki tonlu listing'de
  varyant olarak açılmaz. Gram 1,6 mm'ye göre kurulur (1,5 mm tablosu × 1,6/1,5;
  panelde `weight_source` `+t1.6` etiketi = çarpım yapıldı, tekrar çarpma).
  Fiyat ailenin KENDİ motoruyla $250 işçilikle kurulur, mevcut fiyat asla
  düşürülmez (`greatest`). Altın endeksi $250 kademesini tanır
  (`V4.laborTwoToneUsd`). İstisna: sabit genişlikli QS26 tasarım yüzükleri
  (3.2 mm band, Twin Seeds, Star Band, Moon Slide) bu kuralın dışında.
  Tek renkli bantlar 1,5 mm kalır. Ayrıntı:
  `docs/eon/pricing/2026-09-29-two-tone-1_6mm-250.sql`.
- **Leander görsel dili (2026-12-07):** Leander listing görseli üretmeden önce
  `docs/artifact-studio/brand/leander/VISUAL-LANGUAGE.md` okunur (gri taş thumbnail,
  listing başına tek koyu/sıcak renk dünyası, bölüm başına sabit 10 kare dizisi).
- **Yeni listing akışı = Alura (sahip talimatı 2026-12-07):** yeni Etsy taslağı
  Alura `create_my_listing` ile açılır (state `draft`, `request_id` tekil). Görsel ve
  video Alura'ya yalnız public https URL olarak gider: panel deploy'unu BEKLEME,
  dosyaları Higgsfield `media_upload` → curl PUT → `media_confirm` ile yükle, dönen
  `d2ol7oe51mr4n9.cloudfront.net/...` URL'lerini ver (önce byte md5 eşitliğini sına).
  Alura sınırları: en çok 2 varyasyon ekseni → Karat+Renk tek `Metal` (514, ör.
  "14K Yellow Gold") × `Ring Size` (513); fiziksel listing'de her offering'e
  `processing_profile_id`. Alura görselleri paralel yükler ve sırayı korumaz (hepsi rank 1): create'ten hemen sonra `update_my_listing image_changes.order` ile hero ilk olacak şekilde sırala. Create en çok 10 görsel alır; fazlası (beden/gravür kartları) aynı `order` çağrısında pozisyonsuz `add` ile gider ve sıralanan id'lerin ardına düşer. Bazı nitelikler (Band color) tek değer alır. `get_my_listing` envanterin yalnız ilk 15 ürününü döker; tam envanter geri okuması panelin `price-sync?detail=1`'idir. Sonra `list_my_changes` + `get_my_listing include
  inventory` ile doğrula, Etsy listing id'sini panel ürününe yaz. Repo kaydı
  (catalog.py, migration, görseller, README) aynen sürer. Video: çok sahneli,
  doğal, reklam filmi gibi (4 kesme, sessiz, 10 sn).
- **Her yeni listing'e bir Etsy videosu** (sahip talimatı 2026-12-07): görsel setiyle
  birlikte 5–15 sn, sessiz (Etsy sesi oynatmaz), en az 1080p, ürün tek başına; kredi
  kuralı aynen geçerli (prompt + maliyet önce gösterilir, onay alınır, tek üretim).
- **Tablo teslimatı = Apple Numbers, Excel DEĞİL** (kullanıcı talimatı 2026-08-15).
  Kullanıcı Mac'te Numbers kullanıyor; çıktılar ona göre kurulur. Kısıt: formüllü
  `.numbers` yalnız Numbers.app üretebilir (`numbers-parser` .numbers yazar ama
  formül yazamaz; Aspose .numbers'ı yalnız okur; GitHub'daki Numbers MCP araçları
  AppleScript ile Numbers.app sürer → macOS şart). Bu yüzden konteynerde XLSX
  üretilir ve Mac'te "Farklı Kaydet" ile .numbers'a çevrilir — bu ARA ADIMdır,
  kullanıcıya her seferinde söylenir. Formüller Numbers'ın da desteklediği ortak
  fonksiyonlarla sınırlı tutulur (`IF`/`OR`/`ROUNDUP`); Excel'e özgü fonksiyon
  kullanılmaz. Ayrıntı: `docs/second-brain.md` format dersi.

@AGENTS.md
@docs/second-brain.md
