# Supabase depolama temizliği: plan (2026-12-06, HİÇBİR ŞEY SİLİNMEDİ)

Sahip kartı 2026-12-05 ("Panel down" sorusu): **"Plan a storage cleanup"**. Bu belge plandır; her adım sahibin ayrı onayını ister.

## Durum (canlı ölçüm, 2026-12-06)
- Org `Artifact Studio` **free** planda. Proje `sewbrqflcrlgczilrusw` ACTIVE_HEALTHY, ama hizmet kısıtlı:
  `exceed_storage_size_quota`. Halka açık anahtarla REST, auth ve storage **402** dönüyor (tekrar sınandı). Yani panel girişi,
  panel ekranları ve Etsy'ye yazan her rota kapalı. Veritabanına MCP SQL ile hâlâ yazılabiliyor (GKS7 taslağı 0197 böyle girdi).
- Son başarılı cron: 2026-11-30 08:44 (kısıtın başlangıcına yakın).
- Free plan sınırları: dosya depolama **1 GB**, veritabanı **0,5 GB**.

| Kalem | Boyut |
|---|---|
| `listing-images` kovası | **4.944 MB**, 2.604 dosya (en eski 2026-08-22, en yeni 2026-11-08) |
| Diğer kovalar (`design-boards`, `listing-archive`, `avatars`) | ~42 MB |
| Veritabanı | **801 MB**: `audit_log` 576 MB (346 bin satır), `product_variants` 107 MB, gerisi küçük |

## `listing-images` dökümü
Durum (dosyayı `listing_images.storage_path` ile ürüne bağlayarak):

| Durum | Dosya | MB | Ürün |
|---|---|---|---|
| Etsy'de aktif (EON 1.527 · Jade 668 · Artifact 328) | 1.413 | **2.523** | 165 |
| Yalnız panelde taslak (Jade 975 · EON 200) | 229 | **1.175** | 32 |
| Hiçbir satırın göstermediği (EON 879 · Jade 169 · Artifact 25) | 852 | **1.073** | 0 |
| Etsy'de taslak (Jade 93 · EON 81) | 110 | **174** | 24 |

- Göstermeyen 852 dosyanın hiçbiri `listing_images.url` ya da `products.image_url` içinde de geçmiyor (0 eşleşme); hiçbir
  `listing_images` satırı kayıp dosyaya işaret etmiyor (0).
- Türe göre: **PNG 733 dosya 3.270 MB** (429'u 3 MB'tan büyük, toplam 2.621 MB) · JPEG 1.869 dosya 1.674 MB. Gösterilen PNG'ler
  674 dosya / 2.940 MB; galeri JPEG'leri (2400×1792, q88) bu repoda kare başı 0,26-0,88 MB tutuyor.

## Supabase kuralları (belgeden okundu, 2026-12-06)
- "Deleting objects via a SQL query will not remove the object from the bucket and will result in the object being orphaned."
  (Storage, Delete Objects). Yani `storage.objects` satırını SQL ile silmek dosyayı silmez ve kullanımı düşürmez. Silme
  Storage API'siyle yapılır, o da şu an **402**.
- "Restrictions due to usage limits are lifted once your quota refills at the start of the next billing cycle ... You can also lift
  restrictions immediately by upgrading to Pro." Bu dönemde oluşmuş kullanım, dönem bitene kadar sayılmaya devam eder.
- Sınır ikinci kez aşılırsa yeni bir bekleme süresi verilmez, proje doğrudan kısıtlanır (Billing FAQ, grace period).

## Senaryolar (tahmini sonuç boyutu)
| | Adım | Depolama sonrası | Bedeli |
|---|---|---|---|
| A | Göstermeyen 852 dosyayı sil | ~3,87 GB | Yok gibi (hiçbir kayıt göstermiyor); yine de silmeden önce manifest |
| B | A + gösterilen 674 PNG'yi JPEG q88'e çevir, satırları yeni yola güncelle | ~1,3 GB | Dosya yeniden yüklenir; görüntü aynı, biçim değişir |
| C | B + Etsy'de yayında olan ürünlerin panel kopyalarını sil, satırları Etsy CDN adresine çevir | <1 GB | Panelin kendi kopyası gider; Etsy listing silinirse görsel kaybolur |
| DB | `audit_log`'un yarısından fazlasını dışarı aktarıp sil | <0,5 GB | Şirket hafızası panelden çıkar (CSV olarak saklanır) |

Free planda kalmak için **C + DB** gerekir: panelin canlı listing fotoğraflarının kendi kopyası ve şirket hafızasının yarısı.
Üstelik hiçbir adım kısıt sürerken yürütülemez (Storage API 402), ve kısıt ancak bir sonraki fatura döneminde kalkar; o anda
kullanım hâlâ sınırın üstündeyse proje bekleme süresi olmadan yeniden kısıtlanır.

## Öneri
1. **Pro'ya geçiş** kısıtı hemen kaldırır (fiyat ve kotalar faturalama sayfasında; bu belgedeki boyutların çok üstünde).
2. Geçişten sonra kullanımı düşük tutmak için **A** (1,07 GB) ve **B** (yaklaşık 2,5 GB kazanç) yine yapılmaya değer.
3. **C** ve **DB** adımları yalnız sahibin açık kararıyla; önerilmiyor.

## Yürütme kuralları (onay gelirse)
- Her adımdan önce silinecek/değişecek dosyaların manifesti (yol, boyut, md5, bağlı ürün) repoya yazılır ve sahibe gösterilir.
- Silme ve yükleme yalnız Storage API ile; SQL ile `storage.objects` silinmez.
- B'de dosya yeni adla yüklenir, `listing_images` satırı aynı işlemde güncellenir, eski dosya ancak yeni URL 200 dönünce silinir.
- Etsy'ye çıkmış listing'lere dokunulmaz (Etsy kendi kopyasını tutar); panel taslaklarının tek kopyası silinmez.
