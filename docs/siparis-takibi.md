# Sipariş takibi, ürün grupları, kalem maliyeti ve aylık reklam payı

_2026-12-11 · migration `0205_order_tracking_groups_ads.sql` · plan: sahip onayı aynı gün._

## Durum (2026-12-11)

| Parça | Durum |
|---|---|
| Migration 0205 | Yazıldı, yerel Postgres 16'da sentetik veriyle sınandı (`supabase/tests/0205`). **Canlıya UYGULANMADI**: Supabase bağlayıcısı oturum ortasında proje erişimini kaybetti. |
| Gümüş + Diğer hücreleri, Reklam kolonu, reklam sonrası net kâr (`/satislar/maliyet`) | Kod hazır; 0205 uygulanana kadar yeni kolonlar boş okunur (kod eski görünümle de çalışır). |
| Üretici, aşama, grup ayar ekranı; Sipariş Takibi sayfası; elle satış girişi; CSV sağlamlaştırma; metrikler | Yapılmadı (plan fazları 1b, 2, 3, 4). |
| Panel | Kapalı: Supabase `exceed_storage_size_quota`, REST ve auth 402. Son Etsy senkronu 2026-11-30. |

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

## Canlıya uygulama sırası (erişim gelince)

1. Önce mühür (uygulamadan ÖNCE koş, sonucu sakla):
   ```sql
   select o.name, count(*) n, sum(cogs_cents) cogs, sum(total_cost_cents) total_cost,
          sum(net_profit_cents) np,
          md5(string_agg(v.sale_item_id::text || ':' || v.net_profit_cents || ':' || v.cogs_cents,
                         ',' order by v.sale_item_id)) seal
   from sale_item_pnl v join organizations o on o.id = v.org_id group by o.name order by 1;
   ```
2. 0205'i uygula. Aynı sorguyu yeniden koş: her mağazada dört sayı ve mühür birebir aynı olmalı
   (gümüş satırı yok, `net_profit_cents` anlamı değişmedi).
3. `select count(*) from sale_item_ops` = `select count(*) from sale_item_pnl` (mağaza başına).
4. Reklam: `select * from ads_month_summary where items > 0 and unallocated_cents <> 0` boş dönmeli.
   Eylül, Ekim, Kasım 2026 için `etsy_ads_cents` şu ledger toplamlarına eşit olmalı (2026-12-11
   ölçümü, cent): Jade 74850 / 77441 / 69601 · EON 32245 / 24705 / 45392 · Artifact 806 / 23402 /
   23205 · Ophir 7197 / 15269 / 8538.
5. Grup kalibrasyonu (2026-12-11 regex ölçümü, beklenen yaklaşık dağılım): Jade altın 11.392,
   gümüş 214, diğer 19; EON altın 53, diğer 1; Ophir'de başlığında metal geçmeyen 6 kalem "Diğer"e
   düşer (Ophir için yedek grup Altın yapılabilir). Her gruptan 20 ham başlık oku.
6. RLS: görünümü `authenticated` rolüyle ve JWT claim'leriyle bir kez koş; yeni beş tablonun
   politikalarını `pg_policies`'ten say.

## Açık noktalar

- `/satislar/maliyet` "eksik" süzgeci hâlâ `has_gold = false or has_labor = false` okuyor; 0205
  uygulanınca `and(has_gold.eq.false,has_silver.eq.false),has_labor.eq.false` olmalı (liste ve
  export). Önce yapılırsa eski görünümde sorgu hata verir.
- **Sahip kararı (2026-12-11): panel yeni Supabase projesine taşınır** (`utbygklmtfhbywcimmkc`),
  free plan sınırları aşılmadan, yalnız gerekli parçalarla. Eski proje `sewbrqflcrlgczilrusw`
  arşiv olarak kalır. Bütçe (2026-12-06 ölçümüyle):
  - Veritabanı sınırı 500 MB. Bugün 801 MB; `audit_log` 576 MB taşınmaz (en çok son 30 gün),
    kalan yaklaşık 225 MB taşınır (`product_variants` 107 MB dahil).
  - Dosya sınırı 1 GB. `listing-images` 4.944 MB taşınmaz. Eski projede Storage API 402 döndüğü
    için dosyalar zaten kopyalanamıyor; yeni projede depolama boş başlar. Etsy'de yayında olan
    listing'lerin görselleri Etsy'de durur; panel galerisi gerekirse repodaki özgün dosyalardan
    (`public/`) ya da Etsy'den yeniden bağlanır. Yalnız panelde duran 32 taslağın görselleri
    (1.175 MB) eski proje açılmadan alınamaz.
  - Taşıma başlamadı: Supabase bağlayıcısı iki projeyi de göstermiyor (yeniden yetkilendirme bekliyor).
