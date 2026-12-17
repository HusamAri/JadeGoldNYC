# Sipariş takibi, ürün grupları, kalem maliyeti ve aylık reklam payı

_2026-12-11 · migration `0205_order_tracking_groups_ads.sql` · plan: sahip onayı aynı gün._

## Durum (2026-12-11 akşam): veritabanı yeniden kuruldu

Eski Supabase projesi (`sewbrqflcrlgczilrusw`) sahip tarafından SİLİNDİ. Veri taşınamadı. Panel
yeni projede sıfırdan kuruldu: **`amuletta-panel` · `nbbsqbummfzlkpwsdtct` · us-east-1 · free**.

| Parça | Durum |
|---|---|
| Şema | Repodaki 207 migration'dan 205'i uygulandı (0205 dahil). Tüm tablolarda RLS açık, uygulamanın okuduğu 52 tablo ve 24 RPC mevcut, kolon taraması temiz. Boyut 110 MB. |
| Uygulanamayan 2 dosya | `0143` (ES marka kuyruğu) ve `0151` (Jade/EON top10 taslakları): Etsy'den senkronlanmış satırlara dayanıyor, boş veritabanında önkoşulları tutmaz. Şema içermezler. |
| Şema kayması | `products.product_type` ve `products.listing_metadata` eski veritabanında vardı, repoda yoktu: `0151a_schema_drift_restore.sql`. Eski `product_type` check kısıtının değer listesi kayıp, geri konmadı. |
| Mağazalar | Beş `organizations` satırı ESKİ kimlikleriyle geri kondu (Jade f155b853, EON 9d0336c0, Ophir b7658ac4, Artifact 2c254edf; Seselka yeni kimlik). 254 taslak ürün ve 33.462 varyant migration tohumlarından geri geldi. Maliyet kategorileri beş mağazada tam (45). |
| Kaybolan (geri getirilemez) | Elle girilen kalem maliyetleri, mağaza altın/işçilik ayarları, ekip girişleri ve üyelikler, audit_log, ShipStation ve Etsy bağlantı token'ları, depolamadaki görseller. |
| Etsy'den yeniden gelecek | Siparişler, kalemler, ledger, iadeler, listing'ler: her mağaza yeniden bağlanıp senkron koşunca. |
| Vercel | Ortam değişkenleri hâlâ SİLİNEN projeyi gösteriyor. Bağlayıcının değişken yazma yetkisi yok (403); sahip elle girecek: `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_ANON_KEY`, `SUPABASE_SERVICE_ROLE_KEY`, sonra redeploy. |
| Sipariş takibi ekranları | Yapılmadı: üretici/aşama/grup ayarları, Sipariş Takibi sayfası, elle satış girişi, CSV sağlamlaştırma, metrikler. |
| Deneme projesi | `utbygklmtfhbywcimmkc` (Singapur) prova için kullanıldı, yarım şema taşıyor; sahip silebilir. |

Yeniden kurulum yöntemi (tekrar gerekirse): migration dosyaları geçici, tahmin edilemez bir
`public/api/ops/mig-…/` yolundan yayınlandı, veritabanı `pg_net` ile çekip dosya başına atomik
`execute` etti (yama tablosu: 0058 olmayan fonksiyon, 0108 `e.org_id`, 0013 mağaza kimlikleri;
dosya içi `begin;`/`commit;` satırları ayıklandı; geçici tablo çakışan beş dosya ayrı koşuldu).
Yol sonra repodan silindi.

## Kurallar

- Para yalnız görünümde hesaplanır. `sale_item_pnl` tek kaynaktır; `sale_item_ops` onu üretim ve
  grup bilgisiyle 1:1 birleştirir (yayılma yok).
- Kalem maliyet türleri: altın, gümüş, işçilik, taş, paket, diğer. COGS = altın + gümüş + işçilik +
  taş + paket − geri kazanım. "Künye eksik" = metal (altın ya da gümüş) yok VEYA işçilik yok.
- Aylık reklam: havuz = Etsy Ads (ledger `prolist` + `prolist_refund`) + elle girilen aylık reklam
  (`costs`, kategori `reklam`, kaynak `manual`, siparişe bağlı değil). Offsite Ads havuza girmez,
  siparişin kendi ücretindedir. Ay = New York takvimi. Pay = kalemin brüt geliri / ayın brüt geliri
  (iptal hariç). Centler en büyük kalan yöntemiyle dağıtılır: ayın payları toplamı havuza eşittir.
- `net_profit_cents` reklam ÖNCESİ kalır; `net_profit_after_ads_cents` reklam sonrası. Paylaştırma
  türetilir, `costs`'a satır yazılmaz: aylık reklam satırları ve İşletme Kârı çift saymaz.
- Satışsız ayda reklam "dağıtılamayan" olarak görünür (`ads_month_summary`), kaybolmaz. İçinde
  bulunulan ay geçicidir (harcama sürüyor).
- Üretim verisi `sale_item_production` tablosundadır; Etsy senkronu onu silemez. Aşama geçmişi
  `sale_item_stage_events` (yalnız ekleme).
- Etkin aşama: elle seçilen. Etsy kargolandı ya da iptal diyorsa ve elle aşama hâlâ açıksa Etsy'nin
  durumu geçerlidir. Elle aşama yoksa durumdan türetilir (geçmiş kalemler için geri doldurma yok).
- Etkin grup: kalem grubu → ürün grubu → anahtar kelime (başlık, SKU, malzeme) → yedek grup. Her
  kalem tam bir gruptadır; grup toplamları mağaza toplamına eşittir.
- Üreticiler yalnız isimdir, giriş yapmazlar.

## Senkrondan sonra doğrulanacaklar

Veri Etsy'den gelince: `sale_item_ops` satır sayısı = `sale_item_pnl`; `ads_month_summary`'de
`items > 0 and unallocated_cents <> 0` boş; Eylül, Ekim, Kasım 2026 `etsy_ads_cents` eski ölçüme
eşit (cent): Jade 74850 / 77441 / 69601 · EON 32245 / 24705 / 45392 · Artifact 806 / 23402 / 23205 ·
Ophir 7197 / 15269 / 8538. Grup dağılımı beklenen (eski regex ölçümü): Jade altın 11.392, gümüş 214,
diğer 19. Her gruptan 20 ham başlık oku.

## Açık noktalar

- `/satislar/maliyet` "eksik" süzgeci hâlâ `has_gold = false or has_labor = false` okuyor; 0205
  uygulanınca `and(has_gold.eq.false,has_silver.eq.false),has_labor.eq.false` olmalı (liste ve
  export). Önce yapılırsa eski görünümde sorgu hata verir.

## Paneldeki yüzeyler (2026-12-17)

| Yüzey | Yol | Ne yapar |
| --- | --- | --- |
| Üretim ayarları | `/ayarlar/uretim` | Üreticiler (isim, görev, pasife alma), aşamalar (ad, tür, sıra), ürün grupları (içeren ve hariç kelimeler, yedek grup, gruba düşen kalem sayısı). Yazma yalnız sahip ve yönetici. |
| Sipariş Takibi | `/siparisler` | Kalem başına aşama, üretici, termin, not. Grup sekmeleri, aşama çipleri, Açık / Geciken / Tümü görünümü, üretici ve dönem süzgeci, çoklu seçimle toplu taşıma. Yazım `set_item_production` RPC'si. |
| Satış & Maliyet | `/satislar/maliyet` | Grup sekmeleri ve üretici süzgeci (o süzgeçlerde okuma `sale_item_ops`), aylık reklam tablosu ve Etsy dışı reklam girişi. CSV aynı süzgeçleri taşır. |
| Elle satış | `/satislar/yeni` | Sipariş başlığı + kalem tablosu (ad, SKU, adet, birim fiyat, altın, gümüş, işçilik, taş, paket, diğer). Tablodan yapıştırma, canlı toplam. Yazım `create_manual_sale` RPC'si (0206), maliyetler mevcut kalem maliyeti yolundan. |
| Uyarı Merkezi | `/panel` | `ops_checks` satırları (reklam mutabakatı, dağıtılamayan reklam, geciken sipariş) `accounting_checks` ile birlikte okunur. |

Kurallar:

- "Maliyeti eksik" süzgeci `isCostIncomplete` ile aynı tanımı kullanır: (altın yok ve gümüş yok) ya da işçilik yok. Tek kaynak `INCOMPLETE_FILTER` (`lib/db/queries/sale-costs.ts`).
- Grup kelimesinde baştaki boşluk anlamlıdır (` gold` yalnız kelime başında arar). Ekranda kelimeler `, ` ile birleşir; `parseKeywords` virgülden sonraki ilk boşluğu ayraç sayar, kalanını korur.
- Kullanılan aşama silinmez (kalemler aşamasız kalırdı); yedek grup silinmez.
- Etsy Ads elle girilmez (ledger'dan gelir); elle giriş yalnız Etsy dışı kanallar içindir.
- Bu sayfalar 2026-12-17'de gerçek veriyle ve tarayıcıda SINANMADI: veritabanında kullanıcı ve satış yoktu. İlk girişten sonra bakılacak.
- Elle satış kalemsiz yazılamaz: kalemsiz sipariş `sale_item_pnl`'e girmez, yani kârda, takipte ve reklam paylaştırmasında görünmezdi (eski form böyle yazıyordu). `item_total_cents` indirim SONRASI nettir; gün New York takvimine göre öğlene sabitlenir.
- 0206 yerel Postgres'te sınandı (2026-12-17): 2 × 40,00 + 120,00, indirim 10,00, kargo 5,00 → kalem gelirleri 78,00 + 117,00 = 195,00; `kalem toplamı = item_total + indirim` tuttu; Kasım reklam havuzu yeni satışla birlikte yine tam dağıldı (15001 / 15001); başka mağazanın ürünü ve kalem toplamını aşan indirim reddedildi.

## Etsy senkron doğrulaması (0207, 2026-12-17)

Mağaza bağlanıp senkron koştuğunda üç kontrol fonksiyonu Uyarı Merkezi'ne düşer: `accounting_checks`
(14 kontrol: ücret farkı, ledger zinciri, iade kuyruğu ve durumu, etiket bağı, reklam ölçümü),
`ops_checks` (reklam mutabakatı, geciken sipariş) ve `sync_checks`:

| Kontrol | Ne ölçer |
| --- | --- |
| `sync_orders_without_items` | Etsy siparişi var, kalemi yok (kârda ve takipte görünmez) |
| `sync_line_identity` | Kalem toplamı = `item_total` + indirim (1 cent tolerans) |
| `sync_refund_sum` | `sales.refunded_cents` = `sale_refunds` toplamı (iadesi okunmuş siparişlerde) |
| `sync_shipped_no_tracking` | Etsy kargolandı diyor, `sale_shipments` satırı yok |

Canlıda geri alınan sentetik veriyle sınandı: temiz durumda dördü yeşil; bozuk siparişte kimlik farkı
700, iade farkı 300, kalemsiz 1, gönderisiz 1 olarak yandı; sağlam sipariş ve elle girilen satış
sayılmadı; test satırları işlemle birlikte geri alındı. GERÇEK Etsy verisiyle henüz koşmadı:
2026-12-17'de bağlı mağaza yoktu. Sipariş toplamı kimliği (`grand_total`) bilerek eklenmedi: hediye
paketi ve KDV'nin toplama nasıl girdiği gerçek veriyle ölçülmeden yazılan kontrol yanlış alarm üretir.
Bu kontroller panelin kendi içindeki tutarlılığı ölçer; Etsy'nin kendi rakamıyla karşılaştırma
(sipariş sayısı, aylık ödeme dökümü) ilk senkrondan sonra elle yapılır.

## İade, iptal ve ücret düzeltmesi (0208 + 0209, 2026-12-17)

İlk gerçek senkronda (by Artifact Studio Jewelry) sahip "iadelerde gelir gösteriyor" dedi. Üç hata:

1. Gelir vergi hariç, Etsy iade tutarı vergi dahil: tam iadede net gelir −vergi çıkıyordu. Artık iadenin
   vergi payı (vergi / sipariş toplamı oranıyla) düşülür; ledger `sales_tax_refund` ile 3 siparişte birebir.
2. İptal edilen sipariş gelir gösteriyordu. İptal = gelirin tamamı iade, net gelir 0.
3. İade edilen Offsite Ads ücreti, kargo işlem ücreti ve iade edilen işleme ücreti siparişe yazılmıyordu.

Düzeltmeden sonra mutabakat: net gelir 5.890,91 = PAYMENT_GROSS 8.130,63 − REFUND_GROSS 1.797,28 −
(sales_tax 545,31 − sales_tax_refund 102,87); sipariş ücretleri 575,43 = ledger; `order_fee_gap` yeşil.
Tam iade edilen sipariş hâlâ zarar gösterir: üretim maliyeti durur. Ürün geri geldiyse satış detayında
"iade geldi / geri kazanılan değer" girilir.

## Kalan işler

- CSV içe aktarma sağlamlaştırması: API'den gelen siparişi ezmeme, kalemleri `etsy_transaction_id` ile upsert, maliyeti olan kalemi koruma, ek kolonlar, indirim sözleşmesinin gerçek dosyayla sabitlenmesi.
- Elle satışın kalemlerini sonradan düzenleme (`update_manual_sale`).
- Sipariş Takibi'nde ödeme → kargo ortalama süresi; `/raporlar`'da grup başına kâr tablosu.

## CSV içe aktarma kuralları (2026-12-17)

`commitSalesImport` artık `lib/csv/import-plan.ts` kararlarıyla yazar:

- Etsy API'sinden ya da elle girilmiş sipariş CSV ile ezilmez ("korundu" diye sayılır). Önceki
  hali kaynağı `csv` yapıyor, durumu `completed` basıyor ve ücretleri siliyordu.
- Kalem silinmez. Önceki hali her yeniden içe aktarmada kalemleri silip yeniden yazıyordu; bu
  üretici ve aşama kaydını kaskadla götürüyor, maliyetin kalem bağını koparıyordu.
- Kalem `etsy_transaction_id` ile eşlenir: var olan güncellenir (id aynı kalır), yeni olan eklenir.
  İşlem numarası olmayan kalem yalnız boş siparişe eklenir.
- Otomatik altın maliyeti yalnız yeni siparişe açılır.

Test: `npm run test:csv-import`.

## Etsy "Sold Orders" dosyası gerçekte ne taşıyor (Leander, 2026-12-17)

Sahibin indirdiği 12 siparişlik dosya panelle karşılaştırıldı; fikstür (alıcı bilgisi silinmiş):
`tests/fixtures/etsy-sold-orders.csv`.

- Tutarlar 12/12 kuruşu kuruşuna tuttu. İptal edilen sipariş bu dosyada yer almaz.
- `Sale Date` UTC günüdür (New York 6 siparişte, İstanbul 1 siparişte tutmadı). Bu yüzden ekranda
  sipariş günü UTC gösterilir (`formatShopDate`); aylık toplamlar ve reklam paylaştırması New York
  ayında kalır ve ikisi ayrışan satırda "önceki aya sayılır" notu çıkar (`countsInPreviousMonth`).
- `Order Value` indirim öncesi ara toplamdır; `item_total_cents` = `Order Value` − `Discount Amount`.
- `Sales Tax` Etsy vergiyi kendi tahsil ettiğinde 0 gelir; vergi = `Order Total` − mal − `Shipping`.
- Kargo sütununun adı `Shipping`'dir. İşlem numarası yoktur; tek kalemli siparişte SKU'dan kalem açılır.
- İçe aktarma, korunan (API) siparişi dosyayla karşılaştırır ve toplamı ya da günü tutmayanı listeler.

Açık: kalem düzeyindeki "Sold Order Items" dosyası henüz görülmedi; eşleyicisinin tutar okuması
(`lib/csv/mappers/etsy-sold-orders.ts`) doğrulanmadı.

## Tam iade ve iptalde maliyet (0210, 2026-12-17)

Sahip kararı: tam iade (`refunded`) ve iptal (`cancelled`) siparişte otomatik altın ve işçilik
tahmini (`gold_auto`) 0 sayılır; gerçek ödenen kargo etiketi ve elle girilen maliyet kalır. Ürün
gerçekten gidip dönmediyse maliyet elle girilir. Aylık reklam havuzu net gelire göre paylaşılır.

Leander, uygulama öncesi ve sonrası (14 kalem): COGS 266539 → 215635, net kâr 260213 → 311117.
#4203830541 −51474 → −570, #4252282576 −573 (değişmedi, yalnız etiket). Net gelir 589091 aynı.
Yan etki: Ekim 2026'nın tek siparişi tam iade olduğu için o ayın 234,02 USD reklamı hiçbir siparişe
dağılmaz, aylık reklam tablosunda "dağıtılmamış" kalır; kalemlerdeki reklam toplamı 57962 → 34560.

## Matematik denetimi (2026-12-17)

Canlı veri (Leander, 14 kalem), 11 kimlik, 0 ihlal: net = brüt − iade; brüt = satır − indirim payı +
kargo payı; COGS ve toplam maliyet parçalarının toplamı; kâr = net − maliyet; reklam sonrası kâr;
negatif değer yok; sipariş başına pay toplamı 1 ve indirim, vergi, ücret, brüt toplamları siparişe
eşit; toplam = mal + kargo + vergi; iade ≤ toplam; durum iade tutarıyla tutarlı. Etsy ücret oranı
net gelirin %9,5 ile %10,1'i arasında.

Geri alınan sentetik test (boş Jade org'unda, 6 sipariş): üç kalemli kısmi iade (iade 3000, vergi
payı 226 düşülür, 2774), tam iade (tahmin sayılmaz, elle maliyet sayılır), iptal, elle maliyetin
tahmini ezmesi, bedelsiz kalem, tamamı bedelsiz sipariş (pay 0,5 + 0,5), reklam havuzu 1001'in
kuruşu kuruşuna dağılması. Hepsi beklenen sayıyı verdi.

Bulgu ve düzeltme (0211): 0210 yalnız görünümdeydi; ana panel kâr kartı `costs` tablosunu doğrudan
topladığı için iade edilen siparişin tahmini orada sayılmaya devam ediyordu. Artık sipariş
`refunded` ya da `cancelled` olunca `gold_auto` satırları trigger ile silinir (audit'e yazılır),
motor bu durumlara tahmin yazmaz. Canlıda 2 satır (351,47 + 157,57 USD) silindi.

Anlamlılık notu: gelir yazan 10 siparişin 6'sında hiç ürün maliyeti yok (5 gümüş, 1 SKU'suz altın);
bu satırlar %81 ile %90 marj gösterir ve toplam kârı olduğundan yüksek gösterir.

## Veri okuma denetimi (0212, 2026-12-17)

Leander'da yanan beş uyarının ikisi gerçek okuma hatası, biri yanlış alarmdı:

- `ledger_cost_drift` Kasım −5,70: iptal edilen kargo etiketinin iadesi (Ekim'de alındı, Kasım'da
  iade) aylık özetten düşüyordu. Aylık özet artık eksi net tutarı da yazar ("Etsy Kargo (2026-11)" −5,70).
- `ledger_cost_drift` Eylül 29,00: `seller_onboarding_fee` hiçbir gider kategorisine eşlenmiyordu.
- `ads_alloc_tieout` (kritik) Ekim: 0210'un yan etkisi olan yanlış alarm; ay artık `ads_unallocated`.

Kalan üç uyarı bilgi düzeyinde ve gerçek: reklam CSV'si yüklenmemiş, geliri olmayan iki ayda 242,08
USD reklam, siparişe bağlanamayan 5 etiket (43,91 USD).

## Kod hata avı (2026-12-17)

Okunan: sipariş takibi, satış, kalem maliyeti ve üretim ayarı aksiyonları ile sorguları. Düzeltilen:

- Tam iade edilen kalem "maliyeti eksik" sayılıyordu (0211 tahmini sildiği için her iade eksik
  listesine düşerdi). `isCostIncomplete`, "eksik" süzgeci ve CSV dışa aktarım tam iadeyi atlar.
- Otomatik tahmin 0 ile ezilemiyordu: 0 yazmak elle girişi siliyor, tahmin geri geliyordu. Artık
  açıkça "0" yazılır ve kalemde tahmin varsa 0 satırı tahmini ezer; tahmin yoksa 0 boş gibi davranır.
- Satış düzenleme formunda genel toplam boşsa indirim ikinci kez düşülüyordu (`item_total` zaten
  indirim sonrası). Etiket "Ürün Toplamı (indirim sonrası)" oldu.
- Yedek grubun işareti kaldırılabiliyordu; mağaza yedeksiz kalır, eşleşmeyen kalem grupsuz düşerdi.

Bilinen, dokunulmayan: maliyet girişi yönetici şartı aramaz (her üye girebilir); gümüş kalemde
işçilik girilmezse kalem "eksik" kalır.

## Görsel ve kullanım kontrolü (2026-12-17)

`scripts/ui-lab` gerçek bileşenleri örnek veriyle çizer (masaüstü, koyu, 390 px telefon). Düzeltilenler:

- Sipariş Takibi'nde ürün adı on karaktere sıkışıyordu ("Mens Hammer..."); kalem kolonu genişledi.
- Tablo 1440 px'te yatay taşıyor, Not kolonu görünmüyordu; net gelir kâr hücresinin altına indi,
  adet ve grup dar ekranda ürün adının altına taşındı. Masaüstünde taşma yok.
- Telefonda aşama seçimi ekran dışındaydı; artık ürün adı ve aşama ilk ekranda.
- Ürün maliyeti girilmemiş kalemin kârı gerçek kâr gibi görünüyordu; iki tabloda da "maliyet eksik"
  / "eksik" diye işaretlenir, Satış & Maliyet'te soluk yazılır.
- Maliyet kutuları noktalı ("520.00"), diğer tutarlar virgüllüydü; kutular da virgüllü. Elle girilen
  0 kutuda "0" olarak görünür.
- Elle satış özetinde "-$0,00" basılıyordu; aylık reklamda kırmızı tutarın açıklaması yalnız
  fareyle üstüne gelince çıkıyordu, artık altında yazıyor.

Sınır: çizim statiktir; tıklama, kaydetme ve gerçek sayfa düzeni (yan menü, süzgeçler) sınanmadı.
