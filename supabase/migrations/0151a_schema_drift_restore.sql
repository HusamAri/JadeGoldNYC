-- 0151a: Şema kayması onarımı (2026-12-11 yeniden kurulum; 0152 ve sonrası bu kolonlara yazar, o yüzden sırası burada)
-- ---------------------------------------------------------------------------
-- Eski Supabase projesi (sewbrqflcrlgczilrusw) 2026-12-11'de silindi. Panel yeni
-- projede (nbbsqbummfzlkpwsdtct, us-east-1) repodaki migration'lardan yeniden
-- kuruldu. Kurulum, eski veritabanında olup repoya HİÇ yazılmamış iki kolonu
-- ortaya çıkardı: 0152 ve sonrası 40 katalog migration'ı bunlara yazıyordu.
--
-- Eski `products_product_type_check` kısıtının değer listesi kayıp olduğu için
-- kısıt BİLEREK geri konmadı (tahminle kısıt yazılmaz); tip doğrulaması
-- uygulamada, `lib/etsy/listing-protocol.ts` çözücüsündedir.
alter table public.products
  add column if not exists product_type text,
  add column if not exists listing_metadata jsonb default '{}'::jsonb;

comment on column public.products.product_type is
  'Ürün tipi (ring, bracelet, necklace, earrings, ...). Eski check kısıtı 2026-12-11 yeniden kurulumunda kayboldu; geri konmadı.';
comment on column public.products.listing_metadata is
  'Listing protokolü, taslak aktarım durumu, onay engelleri vb. serbest yapılı künye.';
