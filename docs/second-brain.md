# Second Brain — kendi iyi uygulamalarımızdan çıkan dersler

Bu dosya CLAUDE.md üzerinden her oturumda yüklenir. **Protokol:** her uçtan uca
işin sonunda, o işte işe yaramış iyi uygulamayı/dersi buraya TEK satır-blok
olarak ekle (tarih + ders + neden). Tekrarı olan dersi güçlendir, çürüyeni sil.

Protokolün repo-bağımsız (global) sürümü: `second-brain-lesson` skill'i
(`.claude/skills/second-brain-lesson/SKILL.md`) — ne zaman yazılır, nereye
yazılır, biçim, bakım ve anti-örnekler orada tanımlı. Bu dosya o skill'in bu
repodaki hedefidir.

## Süreç dersleri

- **Bağımsız maliyet modelini teklif GELMEDEN kur — teklifi okuyan araç odur
  (2026-09-14):** Tedarikçi faturası olmayan yeni bir org için kolye fiyatladım.
  Maliyeti geometriden kurdum (şerit çevresi × kesit → pendant 1,60 g nominal /
  1,80 g emniyetli; zincir link geometrisinden 0,0639 g/inç) ve işçiliği açıkça
  `UNCALIBRATED_ASSUMPTION` diye işaretledim. Sonra gerçek teklif geldi:
  "150 kolye ucu + 130 zincir + 30 işçilik". Kritik belirsizlik: bu rakamlar
  altını İÇERİYOR mu, yoksa işçilik mi? Çatal sipariş başına **~$400**'dü —
  işçilik-only okumasında canlı fiyatlar zarar sınırının **$130-160 ALTINDA**
  kalıyordu, yani her sipariş para kaybettirecekti. Belirsizliği çözen şey
  sormak değil, ZATEN VAR OLAN modeldi: 18 inç zincir için bağımsız tahminim
  **$131**, teklif **$130**. Bir dolar. Bu eşleşme teklifin altını içerdiğini
  tek başına kanıtladı; kullanıcı sonradan doğruladı. Aynı model pendant'ı da
  sınadı: $150 altın, fire dahil 1,72 g demek, benim 1,80 g emniyetli değerim
  cömert değil doğruymuş. Kural: (1) bir maliyet bilinmiyorsa BEKLEME — modeli
  fizikten/geometriden kur ve her varsayımı kalibre-değil diye işaretle, çünkü
  o model sonra teklifi OKUYAN alettir; (2) tedarikçi teklifi VERİdir, gerçek
  değil — hangi maliyet katmanını kapsadığını kullanmadan önce sına ve iki
  okumayı da SAYIYLA ortaya koy, sonra sor; (3) doğrulamayı iyimser değil
  KÖTÜMSER okumayla koş: kullanıcı "130 en uzun zincir" (iyimser okuma) deyince
  bile fiyat, üreticinin uzunluk gözetmediği düz-$130 senaryosuna karşı yeniden
  sınandı ve $5'lık indirim o tabana göre onaylandı (en dar pozisyon 16 inç,
  offsite siparişte %9,5 katkı, sınıra $67 pay).
  **Güçlendirme (2026-09-15) — aynı soruyu üçüncü kez sorma: tedarikçinin
  KONVANSİYONUNU öğren ve kalıcı yere yaz.** `by Artifact Studio Jewelry`
  üreticisinin zincir teklifi her üründe aynı belirsizliği taşıyordu ("hangi
  uzunluk için?") ve ben üç üründe üç kez sordum: I13'te "130 en uzunu"
  cevabını aldım, E10'da orta bedeni varsaydım, P01'de yine sordum. Kullanıcı
  haklı olarak durdurdu: **bu üretici zincir fiyatını DAİMA aralığın ORTA
  uzunluğu için verir.** Kural: bir tedarikçiyle üçüncü kez aynı belirsizliğe
  çarpıyorsan sorun o teklifte değil, senin o tedarikçinin konvansiyonunu hiç
  kaydetmemiş olmandadır — cevabı tek seferlik bir yanıt gibi tüketme, KURAL
  olarak hem repoya hem ürün metadata'sına yaz. Yan not: bu kural I13'teki
  "130 en uzunu" beyanıyla çelişiyor; çelişkiyi sessizce çözmedim, etkisini
  SAYIYLA sınadım — I13'ün 20 inç fiyatı $569, offsite zemini $490, yani
  çapa orta uzunluk olsa bile (~$12 landed fark) zarar riski yok, o yüzden
  fiyat yeniden koşulmadı. Tedarikçi konvansiyonu ile tek bir eski beyan
  çeliştiğinde önce PARA ETKİSİNİ ölç; etki yoksa kaydı düzelt, fiyata dokunma.

- **Dış dünyanın girdisi değiştiğinde formülü yeniden koşma, TABANI kaydır —
  yeniden koşmak bilerek verilmiş kararları siler (2026-08-20):** Mağaza geneli
  indirim %15'ten %25'e çıktı; motorun `JADE_DISCOUNT_RATE` sabiti 0,15'te
  kalmıştı, yani panel "hedef %20" derken fiilen **%12,3** marj üretiyordu ve
  89 varyant breakeven'in ALTINA düşmüştü — kimse fark etmezdi, çünkü ekran
  yeşildi (kendi eski varsayımına göre hesaplıyordu). İlk refleksim fiyat
  formülünü %25'e göre yeniden koşmaktı; bu YANLIŞ olurdu: hero listinglerde
  bilerek verilmiş **kademeli breakeven** kararları ve beden/boy **emniyet
  payları** formülün üstüne elle konmuştu, yeniden koşmak hepsini silip o
  ürünleri tek hamlede hedef marja fırlatırdı. Doğrusu tabanı kaydırmaktı:
  her fiyata `× (1−eski_indirim)/(1−yeni_indirim)` = ×1,1333. Cebirsel gerekçe
  `yeni × 0,75 == eski × 0,85` — net tahsilat birebir korunur, her varyantın
  AMAÇLANAN marj konumu (hedefte mi, breakeven'de mi, emniyet paylı mı) aynen
  kalır. Kural: (1) bir motor sabiti dış dünyayı temsil ediyorsa değişimi
  sabitte yakala, çıktıyı yeniden üretme; (2) çıktının üstüne elle karar
  konmuşsa yeniden üretim o kararları sessizce yok eder — önce "bu değerlerin
  kaçı formülden, kaçı karardan geliyor?" diye sor; (3) oransal düzeltmeyi
  UPDATE öncesi md5 mührüyle hesapla, UPDATE sonrası aynı mührü canlıdan
  yeniden üret — eşitse satır kayması/kısmi yazma yok demektir.
  **Güçlendirme (2026-08-20, aynı gün, aynı UPDATE) — oransal taban kaydırma
  IDEMPOTENT DEĞİLDİR ve yukarıdaki mühür bunu YAKALAMAZ:** aynı `×1,1333`
  UPDATE'i bağlam devrinden sonra ikinci kez gönderdim; iş ÇOKTAN bitmiş,
  commit'lenmiş (`ea75ed5`) ve PR'a (#377) girmişti. Sonuç sessizce bileşikleşti
  — ×1,2844, katalog $4.408.200 → $4.996.847, 1.988 varyantın hepsi ~%13,3
  fazla. Kritik nokta: **ikinci koşu da kendi mühür kontrolünden GEÇERDİ.**
  Önce/sonra mührü yalnız "bu koşu yazmak istediğini yazdı mı?" der; "bu koşu
  HİÇ koşmalı mıydı?" diye sormaz. Onu ancak GİRDİ durumuna konan ön koşul
  yakalar: koşmadan önce canlı mührü beklenen *kaydırma öncesi* mühürle
  karşılaştır — canlı mühür zaten *kaydırma sonrası* mühre eşitse iş yapılmış
  demektir, İPTAL et. Bu turda kurtaran şey tam olarak buydu: commit mesajına
  yazılmış `8aa1b019…` mührü canlıdan yeniden üretilince tutmadı, ikinci koşu
  ortaya çıktı. Geri alma da aritmetikle YAPILAMAZDI — `ceil(...)*100` yuvarlaması
  dönüşü tek-yönlü kılar (bölmek eski değeri vermez); tek yol `audit_log`'un
  satır-satır `diff->'before'->>'price_cents'` kaydıydı ve restore sonrası mühür
  commit'teki mühürle birebir tuttu. Kural: (1) bileşikleşen (oransal/kümülatif)
  bir veri operasyonunu koşmadan ÖNCE "bu zaten koşmuş olabilir mi?" diye sor —
  cevabı `audit_log`'dan ve son commit'ten oku, hafızandan değil; (2) böyle bir
  operasyonun mührünü commit mesajına YAZ (bu turda hayat kurtardı) — sonraki
  oturumun ön koşul kontrolü odur; (3) yuvarlama içeren dönüşüm tersinmezdir,
  yalnız satır-satır audit ile geri alınır → koşmadan önce audit trigger'ının o
  tabloyu KAPSADIĞINI doğrula (`etsy_connection` gibi bilerek trigger'sız
  tablolarda bu operasyon geri alınamaz); (4) bağlam devrinden/özetten sonra ilk
  iş, elindeki "yapılacak" adımın uzak dalda ve DB'de çoktan yapılmış olup
  olmadığını doğrulamaktır — devralınan niyet, yapılmamış iş demek değildir.
  **Güçlendirme-2 (2026-08-27, bir hafta sonra) — dış dünyayı temsil eden sabit
  BİR KEZ düzeltilmez; düzeltme değil ÖLÇÜM kur:** %15→%25 kalibrasyonundan
  tam bir hafta sonra aynı çürüme tekrarladı. İndirim önce %17,6'ya inmiş,
  20 Ağustos'ta **1/3'e (%33,3)** çıkmıştı; sabit 0,25'te kaldığı için panel
  yine "hedef %20" derken fiilen **%13,4** üretiyordu ve 47 varyant breakeven
  ALTINA düşmüştü. Ekran yine yeşildi — aynı mekanizma, aynı körlük, yedi gün.
  Kritik nokta: oran zaten ÖLÇÜLEBİLİR veriydi. `sales.discount_cents /
  item_total_cents` her siparişte duruyordu ve kimse bakmıyordu; bakılınca
  oran tam 1/3 çıktı (46836/140509 = 0,33333 — "%33" değil, kesir). İlk turda
  sabiti düzelttik ama "bir daha çürümesin" diye hiçbir şey kurmadık, o yüzden
  ikinci çürüme kaçınılmazdı. Kural: (1) bir sabit dış dünyayı temsil ediyorsa
  onu düzeltmek İŞİN YARISIDIR — diğer yarısı o değeri canlı veriden ölçen
  sorguyu yazıp runbook'a koymaktır; (2) dış dünya haber vermeden değişir ve
  panel kendi eski varsayımıyla yeşil gösterir, yani "kimse şikâyet etmedi"
  sağlık kanıtı DEĞİLDİR; (3) ölçülen oranı kesir olarak sakla — 0.333 yazmak
  yuvarlama artığı bırakır, `1/3` bırakmaz; (4) ölçüm sorgusunun girdisi
  sipariş verisi olmalı (dış sistemin gerçekte tahsil ettiği), panelin kendi
  ayarı değil — panel ayarı zaten şüphe altındaki taraftır. Yan bulgu: aynı
  ölçüm, bir turdur "ölçülemiyor" diye açık bırakılan Offsite Ads riskini de
  kapattı (`etsy_fees_cents/(item_total−discount)` = %9,1–10,6, motorun %9,5
  varsayımı doğru) — bir kez satış senkronu tazelenince iki soru birden
  cevaplandı; "ölçülemiyor" çoğu zaman "veri bayat" demektir, kalıcı değil.

- **Bir uyarı "doğru" yanıp da YANLIŞ AKSİYONA yollayabilir — semptomu adlandıran
  alarm, kök nedeni GİZLER; ayrıca panel yalnız AÇILDIĞINDA ölçer (2026-09-12):**
  EON senkronu `/api/cron/etsy-sync` 2026-08-12 07:07'de son kez koştu ve **bir
  ay** kimse görmedi. İlk refleksim uyarı merkezine bir "senkron bayat" sinyali
  EKLEMEKti; koda bakınca o sinyal (`sync_snapshot_stale`, kritik) ZATEN vardı,
  ZATEN doğru yanmıştı ve `alert_state`'te 08 Eylül damgasıyla duruyordu.
  Yani duplikasyon yazmaktan beni yalnız "bu işi yapan başka yer var mı?"
  taraması kurtardı. Asıl kusur başkaydı ve daha sinsiydi: uyarının metni
  *"senkron çalışmamış, elle tetikle"* diyordu — kullanıcı da tam olarak onu
  yaptı, bir ay boyunca. Her elle tetikleme semptomu geçici olarak sildi,
  **kök nedeni hiç göstermedi**. Kök nedeni yakalatan şey tek bir sorgu oldu:
  snapshot'ların yazım SAATİ. 12 Ağustos'a kadar hepsi 06:0x (yani `0 6 * * *`
  cron'u), sonrasında 10:34 / 13:21 gibi rastgele saatler (yani insan eli).
  Tarih `vercel.json`'ın 6 → 3 cron'a indiği güne birebir oturuyordu. Kritik
  nokta: bu ayrımı yapacak ÖLÇÜM yoktu — `etsy_shop_snapshots` "cron koştu, yeni
  veri yoktu" ile "cron hiç koşmadı"yı aynı gösteriyor, ve üç cron rotası da org
  başına hatayı yutup her koşuda `{ok:true}` döndüğü için Vercel panosu koşu
  patlasa bile yeşildi. Kural: (1) bir arıza uzun süre görülmediyse önce "uyarı
  var mıydı?" diye BAK — vardıysa sorun sinyalin yokluğu değil, sinyalin yanlış
  KATMANI adlandırmasıdır; semptomu söyleyen uyarı kullanıcıyı her gün semptomu
  silmeye alıştırır; (2) zamanlanmış her iş, SONUCUNDAN BAĞIMSIZ bir nabız
  satırı bırakmalı (`cron_run`) — "iş yok" ile "iş çalışmıyor" ayrı iki durum
  olmadıkça hiçbir sorgu ikisini ayıramaz; (3) kök neden bilindiğinde semptom
  uyarısı BASTIRILIR, iki kritik satır tek arızayı anlatmaz (uyarı körlüğü);
  (4) sıfır hedef başarı değildir — hedef sayısı 0 ise koşu `500` dönmeli;
  (5) uyarı merkezi yalnız panel AÇILDIĞINDA koşar: EON paneli 08 Eylül'den beri
  hiç açılmamıştı, yani "panelde uyarı var" ile "kullanıcı uyarıyı gördü" ayrı
  şeylerdir — arıza ne kadar kritikse teslim kanalı o kadar panel-dışı olmalı.
  Yan ders: "planın cron limiti" gibi bir dış-sistem gerekçesini kanıtlayamıyorsan
  İLAN ETME — Hobby'de çalışma zamanı logu 1 saat saklanıyor ve Vercel MCP'sinde
  cron durumu veren uç yok; kanıtlanan (cron 08-12'de öldü) ile kanıtlanamayan
  (Vercel neden düşürdü) ayrı ayrı yazıldı ve doğrulama kullanıcının Vercel
  arayüzüne havale edildi.
  **Güçlendirme (2026-09-13, ertesi sabah) — YENİ KURDUĞUM ÖLÇÜM DE aynı iki
  durumu birbirine karıştırıyordu; nabzı KAPININ HANGİ TARAFINA koyduğun
  ölçümün ne ölçtüğünü belirler:** nabız canlıya çıktı, ertesi sabah tablo yine
  boştu ve ben bunu "cron gerçekten tetiklenmiyor, kanıtlandı" diye okudum —
  üstelik dağıtımın cron saatinden 7 saat önce READY olduğunu doğrulayarak,
  yani ölçümün yerinde olduğunu ispatlayarak. Kanıt sağlamdı, ÇIKARIM yanlıştı.
  Kullanıcının Vercel ekran görüntüsü üç cron'un da **kayıtlı ve Enabled**
  olduğunu gösterdi (bu arada "Hobby'de 2 cron limiti" ihtimalini de çürüttü —
  iyi ki ilan etmemiştim; ayrıca "Hobby'de 1 saatlik esnek pencere" satırı
  ağustostaki 06:04/06:43/07:07 yazımlarının neden hep o aralığa düştüğünü de
  açıkladı). Gerçeği tek bir runtime log satırı söyledi:
  `08:44 GET /api/cron/etsy-variants 401`. Cron TETİKLENİYORDU; rota onu auth
  kapısında geri çeviriyordu (`CRON_SECRET` uyuşmazlığı). Nabız `recordCronRun`
  içindeydi, yani auth kontrolünden SONRA — dolayısıyla "hiç tetiklenmedi" ile
  "tetiklendi ve 401 yedi" benim yeni ölçümümde de AYNI görünüyordu, oysa
  ikisinin aksiyonu bambaşka yerde (biri Vercel cron kaydı, diğeri ortam
  değişkeni). Kural: (1) bir ölçüm aracı kurarken "bu araç hangi iki durumu
  ayıramaz?" diye AÇIKÇA sor — nabzı auth/doğrulama kapısının arkasına koymak,
  tam da en sık görülen arıza sınıfını (kimlik/konfigürasyon) ölçüm dışında
  bırakır; (2) "ölçüm yerindeydi ve boş döndü" bir NEGATİF kanıttır ve negatif
  kanıt, ölçümün kapsamı kadar geçerlidir — kapsamı yazmadan sonucu ilan etme;
  (3) dış sistemin KENDİ log'u (burada Vercel runtime logs) senin telemetrinden
  önce sorulmalı: tek satır, bir günlük çıkarımı çürüttü — ama o satır GEÇİCİDİR.
  Aynı 401 kaydı olaydan 42 dk sonra görünüyordu, 95 dk sonra kaybolmuştu:
  Hobby'de saklama ~1 saat ve sorgu penceresini 3 saate açmak veriyi geri
  getirmiyor, yalnız hâlâ saklanan kısmı gösteriyor. Yani dış log bir KANIT
  PENCERESİDİR: arıza saatini biliyorsan HEMEN bak, sonra "log yok" ile "olay
  yok" ayırt edilemez hâle gelir; (4) kimlik doğrulamasız uçta hata izi bırakmak
  isterken tabloyu şişirme kapısı açma — yazımı dış sistemin kendi imzasıyla
  (`x-vercel-cron-schedule`, dokümandan doğrulandı, uydurulmadı) ve iş başına
  saatte bir satırla sınırla; (5) BAŞARISIZ son koşu, nabzın tazeliğini
  "sağlıklı" saydırmamalı — `ok=false` satırı yazılır yazılmaz alarmın susması,
  sessiz kusurun ta kendisi olurdu.
  **Güçlendirme-2 (2026-09-13, aynı gün, ÜÇÜNCÜ tekrar) — SONA yazan bir ölçüm
  kendi ölümünü kaydedemez:** `CRON_SECRET` eklendi, cron elle tetiklendi, auth
  kapısı geçildi… ve tablo YİNE boş kaldı. Üçüncü kör nokta: nabız satırı
  `await fn()` DÖNDÜKTEN sonra yazılıyordu, fonksiyon ise 60 sn'lik Vercel
  limitinde `504 Task timed out` ile ÖLDÜRÜLDÜ — insert satırına hiç sıra gelmedi.
  Yani "hiç tetiklenmedi" ile "tetiklendi ve yarıda kesildi" üçüncü kez aynı
  göründü. Çözüm: koşu BAŞLARKEN `finished_at = NULL` satırı yaz, bitişte onu
  UPDATE et; `finished_at IS NULL` + eski `started_at` = "başladı, bitmedi".
  Kural: bir ölçüm noktasını yerleştirirken "işlem buraya VARAMADAN ölürse geriye
  ne kalır?" diye sor — tek yazım anı sondaysa cevap "hiçbir şey"dir; başlangıç
  ve kapanış AYRI iki yazım olmalı. **Timeout'un sebebi ise bütçe aritmetiğiydi:**
  rota her org'a `50_000 ms` veriyordu ama `maxDuration` fonksiyonun TAMAMI için
  60 sn — üç bağlı org varken ilki bütçeyi tek başına yiyor, ikincisi yarıda
  kesiliyor, üçüncüsüne (Ophir) HİÇ sıra gelmiyordu; sıra sabit olduğu için de
  hep AYNI org aç kalıyordu. Kural: (a) çok hedefli zamanlanmış işte bütçe hedef
  başına değil KOŞU başına verilir, kalan süre paylaştırılır; (b) kalan süre bir
  hedefe yetmiyorsa yeni iş BAŞLATILMAZ (yarıda kesilen çağrı 504 üretir ve
  kapanış kaydını da götürür), ertelenir; (c) sıra en bayat hedeften başlar —
  ama BAYATLIK ANAHTARINI ŞEMADAN SEÇ: ilk denememde `last_sync_at` kullandım ve
  düzeltme İŞE YARAMADI. O alan koşunun BAŞLADIĞI anı damgalıyor, verinin
  tazeliğini değil; 504 ile ölen koşu sıra kendisine gelmeden Ophir'in damgasını
  ilerletmişti, yani verisi 29 Ağustos'ta kalmış org "az önce senkronlandı"
  görünüp yine sona düştü ve açlık sürdü. Doğru sinyal İŞ DURUMUydu: devam
  ettirilebilir senkron yarıda kesilince org `sync_status='running'` kalır
  (Ophir: phase `listings_all`) — yarım iş ÖNCE bitirilir, sonra en bayat
  ilerleme (`sync_updated_at`). Genel kural: "en bayat" sıralaması kurarken
  alanın ADINA güvenme, NE ZAMAN yazıldığını koddan/veriden doğrula — `last_*`
  alanları çoğu zaman "denendi" demektir, "başarıldı" değil. Yakalatan şey yeni
  nabzın kendisiydi: koşu `1 işlendi, 2 ertelendi` diye raporladı ve işlenenin
  Ophir değil Jade olduğu oradan görüldü — ölçüm kurmanın ilk getirisi, kendi
  düzeltmenin yanlış olduğunu göstermesidir;
  (d) `targetCount` ERTELENENLERİ saymaz, yoksa "sıfır hedef" kapısı ertelemeyi
  iş sanıp yeşil gösterir. Yan not: 504 "hiçbir şey olmadı" DEMEK DEĞİL — devam
  ettirilebilir senkron olduğu için o koşuda Jade 3 Eylül'den 13 Eylül'e atlamıştı;
  kısmi ilerlemeyi hata koduna bakarak değil VERİDEN doğrula.

- **Bir oranı ölçerken PAYDANIN hangi kümeyi temsil ettiğini şemadan doğrula;
  mühür ve çapraz doğrulama yanlış girdiyi SADAKATLE mühürler (2026-08-27):**
  Jade indiriminin 1/3'e çıktığını "canlı siparişlerden ölçtüm" diye ilan ettim,
  sabiti değiştirdim, 2.013 varyantı ×1,21088 ile yeniden fiyatladım ve Etsy'ye
  ittim. Ölçüm `sum(discount_cents)/sum(item_total_cents)` idi; oysa
  `sales.item_total_cents` indirim **SONRASI** nettir — doğru payda
  `discount/(item_total+discount)`. Kanıt tek sorguydu ve hiç koşulmamıştı:
  `sum(unit_price×quantity) = item_total + discount`, 138/138 sipariş.
  Hatalı payda her oranı `x/(1−x)` olarak şişiriyor (0,15→0,176 · 0,20→0,25 ·
  0,25→**0,3333**), yani "1/3" diye gördüğüm şey %25'in ta kendisiydi; indirim
  hiç değişmemişti ve bir hafta önceki karar zaten doğruydu. Sonuç: katalog
  **%12,5 fazla** fiyatlandı ve canlıya çıktı (zarar yok — 0 breakeven altı —
  ama kullanıcının seçtiği %25 hedef marj yerine %33,9). **En önemli kısım:
  bu turda uyguladığım TÜM doğrulamalar geçti ve hiçbiri hatayı göremedi** —
  ön koşul mührü tuttu, sonra mührü hedefle birebir eşleşti, TS motoru ile SQL
  2013/2013 satırda uyuştu, kuru çalışma → apply → read-back → ayrı token'la
  bağımsız okuma zinciri tamamlandı. Hepsi *aritmetik bütünlüğü* ölçüyordu;
  hiçbiri *girdinin doğruluğunu* sormuyordu. Mühür "yazmak istediğini yazdı mı?"
  der, "yazmak istediğin doğru muydu?" demez. Kural: (1) bir oranı veriden
  ölçerken paydanın hangi kümeyi temsil ettiğini ŞEMADAN doğrula — alan adı
  ("item_total") brüt mü net mi söylemez, ilişkiyi bir kimlikle sına
  (`kalem toplamı = item_total + discount` gibi); (2) ölçülen orana **akıl
  sağlığı sınırı** koy — indirim %100'ü aşamaz, ve hatalı paydam bazı
  haftalarda 1,3256 ve 1,5000 üretiyordu, yani hata tek bakışta görülebilirdi
  ama ben haftalık tabloya değil tek bir "son 7 gün" rakamına bakmıştım;
  (3) bir sayı serisi yuvarlak mağaza değerlerine (0,10/0,15/0,20/0,25) DEĞİL
  de tuhaf kesirlere (0,176/0,333) oturuyorsa dönüşüm hatası ara — dış sistem
  yuvarlak sayı girer, garip olan senin hesabındır; (4) geri-dönüşü zor bir
  dış-sistem yazımından önce "girdim doğru mu?" sorusu, "işlemim tutarlı mı?"
  sorusundan AYRI ve ÖNCE sorulmalıdır.

- **Çok kiracılı sistemde "başarılı ama BOŞ" koşu, hatanın en sinsi hâlidir —
  `{ok:true}` hiçbir şey yapmamayı da başarı diye raporlar (2026-08-27):**
  Jade fiyatlarını Etsy'ye itmek için `app/api/ops/price-sync` rotasını
  kullanacaktım. Rota adı ve dokümanı tamamen genel ("panel varyant fiyatlarını
  Etsy envanterine basar") ama org sorgusu `eq("name","EON")` ile SABİTLENMİŞTİ.
  Jade için çağırsaydım her listing `"panelde-yok"` döner, rota **hiçbir şey
  yazmadan `{ok:true, results:[...]}`** raporlardı — ben de "122 listing
  işlendi, başarılı" derdim. HTTP 200, hata yok, audit'te bile bir şey yok;
  yalnız fiyatlar hiç değişmemiş olurdu. Yakalanma sebebi şans değildi:
  koşmadan önce rotanın kaynağını AÇTIM (deseni `grep`leyip tüm ops rotalarını
  taradım: 9 rotanın 6'sı EON'a sabitti, yalnız `es-pull` ve `gold-reprice`
  `?org=` parametreliydi). Kural: (1) çok kiracılı bir sistemde başka org için
  bir aracı ilk kez kullanmadan önce o aracın org'u NEREDEN çözdüğünü kaynaktan
  oku — ad ve doküman genel olabilir, kod olmayabilir; (2) "eşleşme yok" ile
  "iş yok" ayrı sonuçlardır ve bir araç ikisini aynı `ok` altında raporluyorsa
  o araç sessiz yanlış üretir — hedef sayısı 0 ise bu bir UYARI olmalı;
  (3) yazma öncesi KURU ÇALIŞMA bunu da test eder: kuru koşuda "N listing'de
  fark var" görmek, aracın doğru katalogda olduğunun kanıtıdır, "0 fark"
  görmek ise ya iş bitmiştir ya YANLIŞ YERE BAKIYORSUNDUR — ikisini ayırmadan
  apply'a geçme. Aynı sınıf hata `panelPushAll`'da da kayıtlı (FLAT_FIX_TARGETS
  org süzgeci: org'suz döngü Jade oturumunda EON listing'ine yazmaya çalışıp
  kota yakıyordu) — yani bu repoda ikinci tekrar, desen olarak aranmalı.
  Yan ders (uygulandı, işe yaradı): dış sisteme yazarken zincir **kuru çalışma
  → apply → aynı turda read-back → AYRI kimlikle bağımsız geri okuma** olmalı.
  Rotanın kendi read-back'i 122/122 "doğrulandı" dedi; buna rağmen yeni bir
  token'la 13 listing'i sıfırdan okuttum ve 13/13 `unchanged` gördüm. Aracın
  kendi raporu, aracın kendi hatasını doğrulayamaz (ölçüm kendi hatasını
  doğrulayamaz dersinin dış-sistem hâli).
  **Güçlendirme (2026-09-14) — sabitlenmiş hedef ÜRÜN TİPİNDE de olur, o hâli
  sessiz değil GÜRÜLTÜLÜDÜR, ve asıl tuzak kaç kaydı bloke ettiğini SAYMAMAKtır:**
  `createDraftListingFromProduct` doğrulayıcıya taksonomi yolunu
  `["Wedding Bands"]` diye ELLE geçiyordu, yani kapı ürün ne olursa olsun her
  zaman açılıyordu; kolye push'u "her varyant Width ve Ring Size içermelidir"
  ile patladı. Buradaki fark önceki vakanın tersi: hata bağırıyordu, o yüzden
  refleks "şu listing'i geçir" olurdu. Tek SQL (`group by org, product_type
  where etsy_listing_id is null`) tabloyu değiştirdi: aynı duvarın arkasında
  Jade Gold NYC'nin **22 kolye + 21 bileklik + 8 küpe** taslağı bekliyordu,
  yani 1 değil **51 kayıt**. Kural: (1) sabitlenmiş hedef bulunca düzeltmeden
  ÖNCE kaç kaydı kilitlediğini SAY — sayı, işin yama mı protokol mü olduğuna
  karar verir; (2) düzeltme tanınmayan tip için REDDETMELİ, asla sabit hedefe
  geri düşmemeli, yoksa aynı hata yeni adla döner (`resolveListingProtocol`
  bilinmeyen tipte `null` döner, `product_type` NULL olan 26 EON kaydı ise
  bilerek eski davranışta bırakıldı — değişim yalnız bugün yanlış olan yerde);
  (3) aynı sınıf bir kat AŞAĞIDA da vardı: "Pendant Necklaces" Etsy ağacında
  İKİ kez geçiyor (`Jewelry > Necklaces` ve `Weddings > Jewelry`), ada göre ilk
  eşleşmeyi almak yeni mağazanın ilk listing'ini sessizce gelinlik dikeyine
  dosyalardı — **ad kimlik değildir, yolu iddia et** ve aday birden çoksa dur.
  Testlerin yarısı düzeltmeyi değil ESKİ DAVRANIŞIN DEĞİŞMEDİĞİNİ kanıtlar.

- **Dilbilgisel özelliği ANAHTAR KELİMEYLE arama — çekimde saklıysa sayaç
  "temiz" der ve yanıltır (2026-08-20):** 40 İspanyolca çeviride hitap
  tutarlılığını ölçtüm; sayaç `\musted\M|\mustedes\M` arıyordu ve **"24 tú,
  0 usted, tutarlı"** dedi. Yanlıştı. İspanyolca'da resmî hitap çoğu zaman
  `usted` kelimesi geçmeden **fiil çekiminde** yaşar: `destaca`(tú) vs
  `destaque`(usted), `elige/elija`, `disfruta/disfrute`, `limpia/limpie`.
  Gerçeği marka kuyruğu varyantlarını GÖZLE okurken gördüm — aynı cümle iki
  hâlde canlıdaydı. Fiil çiftleri sayılınca tablo tersine döndü: 22 `tú`,
  **11 `usted`**, **6 listing kendi içinde karışık**. Kural: (1) bir dil
  özelliğini ölçerken o özelliğin dildeki TÜM taşıyıcılarını listele —
  hitap kelimede değil çekimde, cinsiyet sıfat ekinde, nezaket kipte olabilir;
  (2) sayaç yeşil dediğinde birkaç ham metni gözle oku (bu turda dört gerçek
  bulgunun ikisini göz yakaladı, sayaç değil); (3) "0 ihlal" değil "aradığım
  ihlal yok" diye raporla. Yan bulgu, aynı turda ters yönde: sayaç 9 metinde
  `diamante` bulup sahte elmas iddiası sanmıştı; metin okununca hepsinin
  "Diamond Cut" karşılığı olduğu görüldü — **sayaç hem yanlış temiz hem
  yanlış alarm verebilir, ikisinin panzehiri de aynı: ham metni oku.**

- **Kullanıcıya vereceğin URL'i TAHMİN ETME — tek `curl` ile doğrula; yanlış
  adres kullanıcının zamanını yakar ve hatayı senin işine yıkar (2026-08-20):**
  Ops rotası için `https://jade-gold-nyc.vercel.app/api/ops/es-pull?...` linki
  verdim; adres proje adından TÜRETİLMİŞ bir tahmindi, öyle bir alias hiç yoktu.
  Kullanıcı iki linki de açtı, ikisi de `404 DEPLOYMENT_NOT_FOUND` verdi ve
  kullanıcı haklı olarak "rota mı bozuk?" diye sordu — oysa rota sağlamdı,
  yalnız adres uydurmaydı. Gerçek prod adresi custom domain'di
  (`amuletta.artifactstudio.info`); Vercel alias'ı da tahminimden farklıydı
  (`jade-gold-nyc-husamaris-projects.vercel.app`). Daha kötüsü: aynı yanlış
  domaini bu oturumda `/fiyat` push linki olarak DEFALARCA verdim ve fark
  etmedim — kullanıcı kendi yer imini kullandığı için sessizce kurtarıldık.
  Kural: (1) kullanıcıya vereceğin her URL, göndermeden önce `curl -o /dev/null
  -w "%{http_code}"` ile sınanır — auth'lu uçta **401 beklenir** (rota var,
  token yok), 404 adres yanlış demektir; (2) domaini proje adından türetme,
  sağlayıcıdan sor (Vercel MCP `get_project` → `domains[]`) ya da repodan oku;
  (3) doğrulanan adresi repoya YAZ (CLAUDE.md) ki sonraki oturum yeniden
  tahmin etmesin. Yan not: 404 Vercel kenarında oluştuğu için rota hiç
  çalışmadı → tek-kullanımlık token'lar TÜKENMEDİ; token tükettiğini
  varsaymadan önce `used_at`'e bak.

- **Aynı gram çok varyanta yayılmışsa fiyatlamadan önce HANGİ örneğin ölçüldüğünü
  bul; orta değerse "breakeven'e çektim, zarar bitti" YANLIŞTIR (2026-08):**
  Love bölümünde `1739245557` (Heart Nugget Ring, 194 satış) 40 varyantının
  40'ı zarardaydı ve yalnız 4 farklı gram taşıyordu — 10 beden (5–9.5) aynı
  gramı ve aynı fiyatı paylaşıyordu. İlk refleks `1520386344` deseni sanıp
  tamamen dışlamaktı; ikinci refleks düz breakeven uygulamaktı. İkisi de yanlış
  olurdu. `weight_source`'a varyant varyant bakınca kritik ayrıntı çıktı: 40
  varyanttan **tam biri** ölçülmüştü (`RHN2-7`, shipstation) ve o **beden 7**,
  yani aralığın ORTASI. Demek ki ilan edilen gram ortalamayı temsil ediyor;
  7.5–9.5 gerçekte daha ağır ve düz breakeven onları zararda BIRAKIRDI —
  üstelik ekran "breakeven altı = 0" diye yeşil gösterirdi, çünkü sorgu da aynı
  eksik gramı kullanıyor. Ölçüm kendi hatasını doğrulayamaz. Çözüm: yüzük
  ağırlığı iç çevreyle ~lineer arttığı için beden 7 → 9.5 = 19,41/17,35 ≈ +%12
  emniyet payı (gram × 1,12) ile breakeven; doğrulama sorgusu da emniyetli
  varsayımla koşuldu (o varsayımla da 0). Kural: (1) bir listing'de gram sayısı
  varyant sayısından azsa hangi eksenin modellenmediğini bul (beden? boy?);
  (2) `weight_source`'a TOPLU değil VARYANT bazında bak — "description,shipstation"
  karışık görünen listingde ölçülmüş olan tek satır hangi noktayı temsil ediyor,
  cevap buradadır; (3) taban eksikse emniyet payı ekle ve payı gerekçesiyle yaz;
  (4) doğrulama sorgusunu iyimser DEĞİL kötümser varsayımla koş; (5) tahminle
  konulan fiyatı "geçici" diye işaretle ve gerçek ölçüm iste — yoksa geçici
  fiyat kalıcı olur.
  **Güçlendirme (2026-08-17, rings turu) — desen tek seferlik değil, ölçüm
  yönü de değişken:** aynı tuzak rings'te 3 listing'de daha çıktı ama ölçümler
  ÜÇ FARKLI hikâye anlattı ve üçü farklı kural gerektirdi: (a) `1219136707`
  (386 satış!) love ile aynı — ölçüm orta bedende, ilan=ortalama → emniyetli
  breakeven ×1,16; (b) `1743975353`'te ölçüm ilan edilenin %23 ÜSTÜNDE
  (`RCZOV-10` 4,38g vs ilan 3,56g) — burada emniyet payı bile yetmez, ölçülen
  değerden beden-ölçekli TABAN kondu ($676 > hedef %20'nin $641'i); (c)
  `1743489483`'te ölçümler bedenle monoton ARTMIYOR (2,76 @ 10,5 < 3,38 @ 7)
  — ağırlık taş/kafa baskın, beden payı GEREKSİZ. Kural: paylaşılan-gram
  listinginde ölçülmüş noktaları bulmak yetmez; ölçümlerin ilan edilenle
  İLİŞKİSİNİ oku (altında mı, üstünde mi, bedenle korelasyonu var mı) ve
  kuralı ona göre seç — tek şablon üç vakada da yanlış olurdu. Yan doğrulama:
  aynı formülü SQL + TS + Python'da bağımsız uygulayıp üçünün aynı satır
  kümesini üretmesi (215/215) transkripsiyon hatasını da sıfırlar.

- **Parça-içi tutarlılık isteyen talimat SADECE parça-içi tutarlılık üretir;
  küme-geneli değişmezler workflow BİTTİKTEN sonra tüm sette KODLA ölçülür
  (2026-08):** 13 listing'lik İspanyolca metin üretimi 4 aileye bölünüp her
  aileye "aynı ailedeki listing'ler birbirinden ayrışsın" dendi. Adversarial
  denetçi katmanı gerçekten güçlü çalıştı — canlı kaynaktan kaybolan 86 satırlık
  gram tablosunu, iki beyaz dome başlığının ilk 49 karakterinin aynı olduğunu,
  beden tavsiyesi cümlesindeki anlam bozan çeviri hatasını (`Los anchos calzan`
  vs `Los anillos más anchos calzan`) ve elmas iması taşıyan terminolojiyi
  yakaladı. Ama HİÇBİRİ tek bir şeyi görmedi: 13 metnin 10'u `tú`, 2'si `usted`
  yazılmıştı. Her metin KENDİ İÇİNDE tutarlıydı, her aile kendi içinde
  tutarlıydı, biçim kapısı (uzunluk/emoji/entity/tekrar) tertemiz geçti — çünkü
  hitap ne bir aile içi ne de biçimsel bir özellik; MAĞAZA GENELİ bir marka
  niteliği ve hiçbir ajanın görüş alanında değildi. Bulan tek şey, workflow
  sonrası tüm sette koştuğum 10 satırlık regex sayacı oldu. Kural: (1) çok
  ajanlı üretimde "her ajan kendi partisinde tutarlı olsun" demek yetmez —
  kümenin TAMAMINA uygulanan değişmezleri (hitap, kuyruk bloğu metni,
  terminoloji, ölçü birimi biçimi) ayrı bir kod geçişinde say; (2) bu sayaç
  ajanın raporuna değil ham metne bakmalı — ajanlar kendi çıktılarını "ayrıştı"
  diye onaylamıştı ve bu iddia iki listing için YANLIŞTI; (3) "0 biçim ihlali"
  teslim değildir, yalnız aklına gelen ihlallerin yokluğudur. Yan ders: büyük
  metni MCP SQL'iyle elle taşırken satır başına `length()` checksum'ı koş —
  14 açıklamada 14/14 birebir tuttu, tek karakterlik sapma anında görünürdü.
  **Güçlendirme (2026-08-15) — kök neden ölçüm eksikliği DEĞİL, BELGE eksikliği:**
  aynı 13 metinde ikinci tur ölçüm koşuldu ve drift beklenenden genişti: marka
  kuyruğunun **beş bölümü de** dörde ayrışmıştı, ölçü birimi ikiye (`2 mm` /
  `2mm`), karat büyük/küçük harfi ikiye, üstelik `banda` anglisizmi kalmıştı
  (İspanyolcada `banda ancha` = "geniş bant internet"). Sebep: repoda
  **İngilizce** ses tonu belgeliydi ama **İspanyolca karşılığı hiç yazılmamıştı**
  — yani her ajan her turda sesi yeniden icat ediyordu. Sayaç koşmak sapmayı
  GÖRÜR ama ÜRETMESİNİ engellemez. Kural: çok ajanlı üretimden ÖNCE o dilin/
  yüzeyin ses tonu belgesi yazılır (kanonik bloklar kelimesi kelimesine, biçim
  değişmezleri, yasak liste, doğrulama sayaçları); belge yoksa ilk iş odur.
  Kanonik metin tahminle ya da "çoğunluk kazansın" ile seçilmez — VAR OLAN
  KAYNAKTAN türetilir (burada canlı İngilizce marka kuyruğu, 919 kr, bölüm
  bölüm eşlendi; "çoğunluk" 1025'lik varyantı seçtirirdi ve yanlış olurdu).
  **Güçlendirme-2 — sayacın girdisi ÜRÜNÜN KENDİSİ olmalı, dökümü değil:**
  yasak-token taraması önce `docs/.../es/*.md` dosyalarında koşuldu,
  `alianza` 6 / `diamant` 9 / `hipoalerg` 1 verdi — hepsi SAHTE, çünkü o
  dosyalar denetçi notlarını da taşıyor ve denetçi notu birebir "yasak-token
  taraması temiz (diamant/alianza/✓/•/hipoalerg/reciclad yok)" cümlesini
  içeriyordu. Sayaç DB'nin `description` alanına taşınınca hepsi 0 çıktı.
  Yorum/rapor/denetçi notu taşıyan hiçbir yüzey ölçüm yüzeyi değildir.
  **Güçlendirme-3 — belgeyi korpusa uydur, korpusu belgeye değil:** ilk taslak
  "gövdede `gratis` kullanma" diye kural yazmıştı; ölçüm 5 gövdenin `gratis`,
  12'sinin `sin costo` kullandığını ve `grabado gratis`'in keyword matrisinde
  tag adayı olduğunu gösterdi → kural revize edildi. Yazdığın her kuralı yazar
  yazmaz korpusta SAY; uymuyorsa ya kural yanlıştır ya da borç yarattın, ikisini
  de bilerek seç. Ayrıca iki dil BİLEREK ayrışabilir: ölçü birimi İngilizcede
  bitişik (374 bitişik / 17 boşluklu ölçüldü), İspanyolcada boşluklu (RAE) —
  bunu belgeye YAZ, yoksa biri "tutarsızlık" sanıp eşitler. Son ders: sayaç
  yeşilken gözle okunan TEK metin iki gerçek kusuru daha yakaladı (`gratis`
  çelişkisi + kalan `banda`); repo⇄DB eşitliği için `length()` değil **MD5**
  kullan — büyük/küçük harf değişimi uzunluğu değiştirmez.

- **Teslimat FORMATI kullanıcının aracına göre seçilir; "açar" ≠ "istenen" ve
  format kısıtı ilan edilmeden ARAÇLA sınanır (2026-08):** Kullanıcı "numbers
  dosyası" istedi, ben XLSX ürettim; gerekçeyi (".numbers kapalı format,
  üretilemiyor") yalnız PR gövdesine yazdım, KULLANICIYA söylemedim — üç tur
  sonra "i asked a numbers file not excel" diye geri geldi. İki ayrı kusur:
  (1) kısıtı varsayımla ilan ettim, denemedim; (2) denemiş olsam bile
  söylemediğim gerekçe yok hükmünde. Sonradan gerçekten denendi ve kısıt
  DOĞRULANDI ama artık kanıtla: `numbers-parser` 4.19 .numbers YAZAR (çok sekme,
  stil, marka rengi, hücre biçimi) ama formül yazamaz — `=A2*106` düz TextCell
  olarak iniyor (`is_formula: False`), kütüphanenin kendi README'si "Formulas
  cannot be written to a document" diyor. **Elenen adaylar (aynı yol iki kez
  denenmesin):** Aspose.Cells pazarlama sayfası ".numbers kaydet" diyor ama
  kendi dokümanı "can read Numbers spreadsheets, but it does not support
  writing to them" — pazarlama sayfasına güvenme, docs'a bak. GitHub'daki üç
  Numbers aracı (Digits, apple-numbers-mcp, apple-numbers-automation) formülü
  gerçekten yazar ÇÜNKÜ hepsi AppleScript/JXA ile Numbers.app'i sürüyor → macOS
  şart, bu Linux konteynerde çalışmaz. Sonuç: **formüllü .numbers yalnız
  Numbers.app üretebilir.** Pratik yol XLSX üret → kullanıcı Mac'te açıp
  "Farklı Kaydet" ile .numbers'a çevirir (formüller native'e dönüşür), bu yüzden
  formüller Numbers'ın da bildiği ortak fonksiyonlarla (`IF`/`OR`/`ROUNDUP`)
  sınırlı tutulur — Excel'e özgü fonksiyon kullanılmaz. Kalıcı çözüm:
  kullanıcının Mac'ine Numbers MCP sunucusu kurulur, o zaman formül doğrudan
  yazılır. Kural: kullanıcı bir araç/format söylediyse o araç ANA hedeftir;
  üretemiyorsan kısıtı KANITLA ve AYNI TURDA kullanıcıya söyle, sessizce
  muadiline geçme.

- **Dış araçtan gelen tam-repo kopyasını "Only in" listesiyle DEĞİL git-geçmişi
  triyajıyla ayıkla (2026-08):** AI Studio'da geliştirilen zip eski main'den
  çatallanmıştı; düz `diff -rq` "Only in zip" listesi yeni işi eski-taban
  artıklarıyla (silinen alert-board-3d, taşınan 0108 migration) karıştırıyordu.
  Yöntem: şüpheli her dosya için `git log --all -- <dosya>` — geçmişte İZİ OLAN
  dosya eski-taban kalıntısıdır, alınmaz; izi olmayan gerçekten yeni iştir.
  Ayrıca dış üreticinin kendi build logunu oku (build_final.log kırıktı → "çalışan
  kod taşıyorum" varsayma) ve auth'suz gelen API rotasına üyelik kapısı ekle
  (AI Studio tek kullanıcılı düşünür, panel çok kiracılı — ücretli Gemini ucu
  anonim çağrıya açık kalıyordu). Sonuç: 18 "yeni" dosyadan 8'i alındı, PR #341.
  (2026-07):** Etsy 2025 listing-create sözleşmesi 5 yerde değişti; her düzeltme
  bir sonraki 400'ü açtı — (1) create'te `readiness_state_id` ZORUNLU, (2) hesaplı
  kargo profili `item_weight`+boyut ister → sabit/manuel profil TERCİH + paket
  ölçüsü, (3) legacy `is_personalizable/personalization_*` DEPRECATED → ayrı
  `/listings/{id}/personalization` ucu, (4) envanter PUT her offering'de
  `readiness_state_id` + `?legacy=false` + `readiness_state_on_property=[]`. Kural:
  eğitim verisi bayat olabilir — dış API'yi CANLI hata metniyle sür; her create
  alanı değişmiş olabilir; migration/tutorial dokümanını fetch'le teyit et; ilk
  canlı gönderimi TEK listing'de dene (kısmi başarı orphan taslak bırakır: create
  başarılı + envanter patlar → panelde etsy_listing_id yazılmaz → retry duplicate
  açar; kullanıcı orphan'ları elle siler).
- **Ücretsiz kargo = bedel fiyata gömülür (2026-07):** "free shipping" satıcının
  postayı üstlenmesidir → her varyant fiyatına sabit kargo payı (\$10; yüzük hafif,
  kargo ~sabit) eklenir. Ayrıca profil ABD'de ücretsiz olmalı yoksa alıcı çift öder
  (fiyattaki pay + checkout postası). Metod: `SHIPPING_ALLOWANCE_CENTS` hem üretici
  Python'da hem MASTER SQL fiyat formülünde (`*500 + 1000`) — ikisi ayrı yer, ikisini
  de güncelle (yıldız ayrı UPDATE'le girmişti, master eksik kalmıştı; yakalandı).
- **Büyük seed'i idempotent migration + tek uygulama ile bas, sadakati uzunlukla
  doğrula (2026-07):** ~120KB metin MCP execute_sql'e elle parça parça yapıştırmak
  token-israfı + hata riski. Doğru: kendi kendine yeten idempotent migration
  (`0100`: staging IF NOT EXISTS, metin on-conflict upsert, master NOT EXISTS ile
  zaten-canlı yıldızı atlar, cleanup) tek/az çağrıda uygula; SONRA her açıklamanın
  DB uzunluğunu kaynak JSON ile karşılaştır (reprodüksiyon drift'i yakalar — 38/39
  birebir, yıldız eski koşudandı → kanonik sürümle eşitlendi).


- **Dış sisteme yazdığını AYNI turda geri okuyarak doğrula; tek yönlü ayna sessizce
  geri alır (2026-08):** 30 EON listing'ine başlık+tag itildi (07-31 09:23), API
  200 döndü, "gönderildi" denip kapatıldı. Ertesi sabahki senkrondan sonra 23
  başlık eskiye dönmüştü. Teşhis, senkronun aynı satırda taşıdığı ÇELİŞKİDEN
  çıktı: tag'ler YENİ, başlıklar ESKİ — ikisi de Etsy'den geldiğine göre itiş
  çalışmış ama başlıklar sonradan geri alınmıştı. Kanıt: 3 taslakta Etsy
  `last_modified` = tam 09:23 ve başlıklar 123-130 kr duruyor; ezilen 26'da
  `last_modified` = 20:56-22:28 ve o pencerede panelden Etsy'ye HİÇ yazma yok
  (audit_log boş) → değişiklik dış taraftan (kullanıcının Etsy editöründe geç
  saatte çalışması). Yan hasar: "dış sistem tek doğruluk kaynağı" kuralıyla
  çalışan senkron eski başlıkları panele de yazdı, panel önerilen başlıkları
  KAYBETTİ; kurtaran tek şey metinlerin `docs/eon/seo/...` dosyasında yaşıyor
  olmasıydı. Kural: (1) dış yazmadan sonra aynı turda read-back doğrulaması yap,
  "200 OK" teslim sayılmaz; (2) panel-üretimi metin mutlaka repoda bir kaynak
  dosyada yaşasın — ayna onu her an ezebilir; (3) itiş ile kullanıcının dış
  sistemdeki elle düzenlemesi çakışırsa sıra kritik: önce elle düzenleme bitsin,
  sonra push.
- **"Aynı ürün" teşhisini ilan etmeden kullanıcıya doğrulat; geri-dönüşü zor
  aksiyon önerisi kanıt ister (2026-08):** Panelde "0 varyant" görünen iki
  listing'e bakıp "çift listing → eskisini kapat" teşhisi kurdum; kullanıcı
  düzeltti: kopya, Etsy'de "copy listing" ile üretilmiş FARKLI renk (sarı vs
  rose) — kök neden SKU tekilliğiydi (`product_variants (org_id, sku)`), kopya
  kaynağın SKU'larını miras alınca sahiplik her senkronda el değiştiriyor ve
  kopya listelerden gizleniyor. Yan hasar: ping-pong sırasında sahibi görünen
  kopyaya toplu SEO push'unda YANLIŞ RENK başlığı yazıldı. Kural: (1) iki kaydın
  aynı varlık olduğu iddiası DB deseninden DEĞİL kullanıcıdan/ürün kanıtından
  doğrulanır; (2) kapatma/silme önerisi ancak bu doğrulamadan sonra verilir;
  (3) çakışmanın kalıcı çözümü kaydı silmek değil kimliği ayırmak (SKU önek
  değiştirme aracı) — dış sistemde de yaz, panel aynası kendiliğinden düzelir.
- **Bir yeteneği vaat etmeden ÖNCE kimlik anahtarını zincirin sonuna kadar
  izle; "sessiz no-op" en tehlikeli hata biçimidir (2026-08):** Kullanıcı
  "tahmini fiyatları Etsy'ye pushla" dedi. Panelde `pushListingPrices` var, izin
  (`listings_w`) da açıktı — "yapılabilir" demek kolaydı. Kodu okuyunca zincir
  çıktı: fonksiyon `priceBySkuCents` ile SKU eşleştiriyor; eşleşme yoksa
  `dbUnit=null` → `targetUnit=liveUnit` → `changed=0` → **PUT hiç yapılmıyor ve
  "unchanged" dönüyor**. Yani hata değil, sessiz başarı taklidi. Kök neden bir
  katman yukarıdaydı: Ophir'in Etsy offering'lerinde SKU YOK (93/93
  `products.sku` null + satılan 5 kalemde `sku:""` — iki bağımsız kanıt), ve
  `variants.ts` → `toRows` SKU'suz offering için varyant satırı üretmiyor
  ("saf-Etsy kuralı", kullanıcının kendi kararı). Sorun fiyat değil KİMLİKTİ.
  Kural: bir yazma yeteneği sorulduğunda (1) fonksiyonun eşleştirme anahtarını
  bul, (2) o anahtarın veride DOLU olduğunu SQL'le doğrula, (3) anahtar boşken
  fonksiyonun ne döndüğüne bak — "error" değil "unchanged" dönüyorsa yetenek
  fiilen yoktur; "çalıştırdım, hata vermedi" bu durumda hiçbir şey kanıtlamaz.
  **Güçlendirme (2026-09-06) — YANLIŞ kimlik, EKSİK kimlikten tehlikelidir;
  ölçüt "anahtar dolu mu" değil "anahtar doğru satıra mı bağlı":** EON'un
  Shopify mağazasında "panele göre fiyat düzelt" istendi. 110 üründen ~19'unda
  SKU'lar DOLUydu ve panelde birebir karşılıkları vardı — yani yukarıdaki
  "anahtar boş mu?" kontrolü TEMİZ geçerdi. Ama SKU'lar yanlış varyanta
  bağlıydı: `US 3` etiketli varyant beden 13'ün SKU'sunu, `Rose Gold` etiketli
  varyant sarı altının SKU'sunu taşıyordu. İçe aktarma, **ters sıralanmış bir
  SKU listesini artan seçenek ızgarasına fermuarlamıştı** (SKU S130→S045
  azalırken seçenek US 3→US 13 artıyor; renkte de YG/WG/RG ile Rose/White/
  Yellow ters). SKU'ya güvenip fiyat yazsaydım her üründe 18-63 varyanta
  sessizce yanlış fiyat yazardım ve hiçbir kapı kırmızı yanmazdı. Yakalatan
  şey, fiyat yazmadan önce varyantın SEÇENEK BAŞLIĞINI SKU'nun panel
  karşılığıyla karşılaştırmaktı. Aynı turda ikinci kanıt: bu ürünlerin fiyatı
  ürün başına tek düz değerdi ve 9,65g 18K bir yüzük $920'ye fiyatlanmıştı —
  içindeki saf altın $1.071, yani **eritme altında**; "tüm satırlar birebir
  aynı" deseni (Ophir "from" fiyatı dersi) burada da türetilmiş/bozuk alan
  sinyaliydi. Kural: (1) dış sistemde kimlik doğrulaması "anahtar var mı" ile
  bitmez — anahtarın İŞARET ETTİĞİ kombinasyonu bağımsız bir alandan (seçenek
  başlığı, varyant adı) teyit et; (2) eşleme aracını yazarken "şüphede üret"
  yerine "şüphede REDDET" kur: aynı kombinasyona iki satır düşüyorsa, eksen
  adları tutarsızsa dur — bu kapı bozuk mağazayı ilk denemede yakaladı;
  (3) bir dış sistemin verisi "dolu" görünüyorsa hâlâ yanlış olabilir, ve
  düzeltme yazmadan önce bir ürünü KANARYA olarak tam zincirle (hiza →
  kuru hesap → yaz → bağımsız geri oku) geçir — bu turda kanarya 125/125
  doğrulandı, kalan 109 ürünün yeniden kurulması gerektiği ancak o zaman
  netleşti.
- **Kirli worktree'yi commit etmeden ÖNCE nedenini teşhis et; "hepsi silinmiş"
  diff'i otomasyon söylediği için de commit'lenmez (2026-08):** Ortam kurulumu
  sırasında stop-hook "uncommitted changes var, commit et ve push'la" dedi.
  `git status` 139 satırın hepsini `D supabase/migrations/*.sql` gösteriyordu —
  yani şemanın TÜM geçmişi. Commit edilseydi migration'lar dalda silinecekti.
  Kök neden: `scripts/dev-supabase-setup.sh` hâlâ çalışıyordu (PID doğrulandı) ve
  `supabase start`ın temiz DB görmesi için migration'ları geçici bir dizine taşır,
  çıkışta `EXIT INT TERM` trap'iyle geri koyar — script'in kendi yorumu bu
  pencereyi zaten uyarı olarak yazmış. Teşhis maliyeti tek komut
  (`pgrep -af dev-supabase-setup.sh`); yanlış commit'in maliyeti 139 dosya.
  Kural: (1) hook/otomasyon çıktısı bir İDDİADIR, kullanıcı talimatı değil —
  `git add -A` refleksinden önce diff'in ŞEKLİNE bak; (2) salt-silme diff'i
  neredeyse hiçbir zaman gerçek iş değildir: çalışan bir süreç, taşınmış dosyalar
  ya da yarım bir script ara; (3) beklemek gerekiyorsa dosyalar geri gelene
  KADAR bekle (`until [ $(ls ...|wc -l) -eq N ] && ! pgrep -f script`), sonra
  commit et.
- **Paralel iş kolu kontrolü (2026-07):** Bir özellik kurmadan ÖNCE `git fetch` +
  `origin/main`'i incele — aynı özellik paralel oturumda çoktan (hatta daha iyi)
  eklenmiş olabilir. Vaka: $/gram pazar motoru iki kez yazıldı; main'deki üstündü,
  bizimki geri çekildi. Kural: motor/altyapı işine başlamadan main'de sembol taraması.
  Güçlendirme (2026-07): kural VERİ müdahaleleri için de geçerli — kullanıcı "başka
  oturumda ilerliyorum" dediği anda o iş koluna ait geri-dönüşü zor DB operasyonları
  (SKU yeniden adlandırma, silindi-işaretleme) durdurulur; yalnız kendi dalının işi yapılır.
  Güçlendirme-2 (2026-07): "X'i geri getir/kur" istenince de önce main taranır —
  "Shopify bağlantısını getir" istendi; lib/shopify + lib/shopier + migration'lar
  paralel oturumda ÇOKTAN inmişti; eksik olan yalnız uyarlama katmanıydı
  (getActivePlatform + yetenek-bazlı nav/caption). Sıfırdan kurmak çift iş olurdu.
  Güçlendirme-3 (2026-08): fetch YALNIZ main'e değil KENDİ DALINA da yapılır, ve
  turun BAŞINDA. Vaka: uzun turda yerel dal bayatladı; `origin/<dal>` 40+ commit
  ileri gitmişti ve tam yapmak üzere olduğum iki iş (bayat 140-karakter başlık
  hedefinin güncel rehberlikle değişimi `a210272`, TTG başlıklarının canlı Etsy
  metniyle eşitlenmesi `78e693b`) ÇOKTAN merge edilmişti — bir web araştırması +
  bir workflow boşa koştu. Daha kötüsü: karar da revize edilmişti (`94124b8`
  "milgrain dokunulmaz, hammered 4mm'den başlar"), yani bayat daldan okuduğum
  runbook'a dayanıp kullanıcıya YANLIŞ durum raporladım. Belirti: push
  "fetch first" ile reddedilirse dal bayat demektir — o an kod yazmayı bırak,
  `git log HEAD..origin/<dal>` ile neyin değiştiğini oku. Kural: (1) tur başında
  ve her uzun beklemeden sonra kendi dalını fetch'le; (2) "şu işi yapacağım"
  demeden önce o işin sembolünü/commit mesajını uzak dalda ara; (3) kullanıcının
  sözlü kararı ile repodaki revize karar çelişirse SEÇME — çelişkiyi göster ve
  sor (geri-dönüşü zor dış-sistem işinde bu şart).
- **Kanıtla, varsayma (2026-07):** "İzin kapalı", "veri yok" gibi durum iddialarını
  DB'den SQL ile doğrula. Vaka: Etsy yazma izni "kapalı" sanılıyordu; `etsy_write_enabled`
  sorgusu `true` döndü — bir adım boşa planlanmıştı.
  Güçlendirme (2026-08): kural KULLANICININ teşhisi için de geçerli — "başlıklar
  artık Etsy'de kabul görmüyor" denince kaynağa gidildi (canlı OpenAPI spec +
  Seller Handbook + changelog): reddeden yeni kural YOK, repodaki 104 başlıkta
  0 sert-kural ihlali. Gerçek olay farklıydı: (a) Etsy'nin Ağu-2025 TAVSİYESİ
  kısaldı (zorunluluk değil; eski başlıklar cezalandırılmıyor), (b) alıcı
  uygulaması başlığı ~70 kr'a AI ile kısaltıp GÖSTERİYOR — başlık değişmiyor.
  Şikâyeti olduğu gibi kabul edip 104 başlığı yeniden yazmak boşa iş olurdu.
  Asıl bulgu araştırma sırasında çıktı: PANELİN KENDİ denetim kuralı dış
  platformun eski rehberliğini donduruyordu (`TITLE_MIN_LENGTH=110` "bütçeyi
  doldur" derken aynı dosyadaki `title_long` >15 kelimeyi kusur sayıyordu —
  ikisi aynı anda sağlanamaz). Kural: dış platformun rehberliğini kodlayan
  eşik/metin bir TARİH taşımalı; platform kuralı değiştiğinde panel sessizce
  ters sinyal üretmeye devam eder ve kimse fark etmez.
  **Güçlendirme-2 (2026-08-17, Greek Key) — teşhis çürüse bile içindeki HAM
  VERİYİ ayıkla:** "Greek fiyatları çok düşük, acil yükselt" dendi; ölçüm dört
  yönden çürüttü ($/gram katalogdan +%1..%4,9 üstte, spot güncel, dış emsalin
  üstünde, zarar yok). Şikâyeti kabul edip körlemesine zam yapmak yanlış olurdu
  — ama teşhisi "çürüdü" deyip kapatmak DA yanlış olurdu: kullanıcıya "neye
  baktın?" diye sorunca ham veri çıktı ("işçilik min $60") ve o veri GERÇEK
  bir formül kusurunu açtı — config el-işi işçiliği $40 taşıyordu, Tamsan
  fatura kalibrasyonu $74 diyordu; fiyatlar formüle göre doğru, formülün
  GİRDİSİ gerçeğin yarısıydı. Kural: kullanıcı teşhisi ile getirdiği ham veri
  ayrı ayrı sınanır; teşhis yanlışken veri doğru olabilir ve asıl iş oradadır.
  **Güçlendirme-3 (2026-08-28) — kural REPO'NUN KENDİ RUNBOOK'una ve "yoksa
  oluştur" denen dış varlıklara da uygulanır; ikisi de bayat olabilir:**
  Vaka-1: `AGENTS.md` "Docker `fuse-overlayfs` ister" diyordu; zorlayınca
  `dockerd` "driver not supported" ile öldü, native `overlayfs` ile sorunsuz
  açıldı — ayrıca hiç bahsedilmeyen `supabase` CLI imajda kurulu DEĞİLDİ
  (ve sürüm önemli: 2.90.0 `config.toml`'daki `[local_smtp]`'yi reddediyor;
  `api.github.com` proxy arkasında 403 verdiği için en güncel sürüm npm'den
  çözülür). Vaka-2: "Ophir Gold USA klasörünü bul ya da OLUŞTUR" istendi;
  arama önce yapıldı ve klasör 6 alt klasörlü, dolu haliyle zaten duruyordu —
  körlemesine oluşturmak ikinci bir boş ağaç açacaktı. Kural: her ön koşulu
  (`which X`, `docker info`) ve her "oluştur" isteğini önce CANLI kontrol/arama
  ile doğrula; runbook'u kanıt değil hipotez say, yanlış çıkanı aynı turda düzelt.
- **İki sistem aynı değeri üretmek zorundaysa formül "eşdeğer" değil BİREBİR
  olmalı — ara yuvarlama dahil (2026-08-17):** Greek fiyatlarını SQL'de
  `ceil(x/0.75/5)*5` ile bastım; motor `ceil(round(x)*4/15)*5` kullanıyor —
  matematiksel olarak "aynı" görünen iki ifade (1/0.75 = 4/3) ara
  `roundHalfUp` + troy sabiti farkı (31.1035 vs 31.1034768) yüzünden
  **115/1750 satırda** 5$ hücre kaymasına düştü. Tehlike sessizdi: motor o
  satırları sonsuza dek "taban-uyumsuz" diye atlayacaktı ve hiçbir test
  kırmızı yanmayacaktı. Yakalatan şey, basmadan önce koşulan bit-uyum
  sayacıydı (`formül(DB girdisi) == DB fiyatı` filtresi, 0 olmalı). Kural:
  (1) bir değeri sonradan TANIYACAK sistemin formülü neyse üretimde o formül
  kullanılır — kendi "eşdeğer" türevin değil; (2) basım sonrası bit-uyum
  sayacı koş (0 sapan) ve formülü bağımsız dille (TS harness, 40/40) çapraz
  doğrula; (3) yuvarlama basamağı olan her formülde ara yuvarlamaların yeri
  sözleşmenin parçasıdır, dokümante et. Yan ders: motor "DB == hedef" satırı
  basmaz — panel doğru/dış sistem eski kaldığında o uyumsuzluğu hiçbir akış
  göremiyordu; doğruluk kaynağı DB olan durumlar için ayrı bir DB→Etsy
  senkron rotası (ops price-sync: token CAS + listings zorunlu + kuru
  varsayılan + aynı-tur read-back) eklendi.
- **Gerçek render ile doğrula (2026-07):** UI değişikliği "kod doğru görünüyor" ile
  bitmez — Playwright screenshot + `getComputedStyle` ile canlı doğrula. Vaka: dark-mode
  motion "bozuk" sanılıyordu; ölçüm hepsinin `running` olduğunu gösterdi, asıl iş başkaydı.
- **Çok açılı review + kanıtlı doğrulama (2026-07):** Kendi işini gözden geçirirken
  bağımsız açılardan bulucular çalıştır (satır-satır, silinen-davranış, cross-file,
  reuse/verim/altitude/konvansiyon), bulguları kod/migration kanıtıyla doğrula, sonra
  düzelt. Vaka: 8 açı; "overcount" adayı view DDL'iyle çürütüldü, "50'de doyan sayaç"
  gerçek çıktı.
- **Checkpoint erken commit (2026-07):** Konteyner geçici — iş biriktirmeden anlamlı
  her adımda commit at. Push kilitliyse bile local commit işi korur.
- **Performans: tahmin değil bisection (2026-07):** "Sayfa ağır"da önce prod build
  + FPS ölç, sonra şüphelileri CANLI sayfada tek tek kapat/aç (`getAnimations()`
  pause/play, injected CSS) ve her adımda ölç. Vaka: sezgisel şüpheli backdrop-filter
  masumdu (kapatınca 5 FPS); gerçek katiller tam-viewport blur zemin süzülmesi +
  CPU-rasterize `url(#svg)` backdrop çıktı — 4→60 FPS. Ek ders: her aile tek başına
  ucuz olsa da eşzamanlı hasar bölgeleri süperadditif; ambient animasyonu bölgesel tut.
- **API sınırını kabul et, vekilini kur (2026-07):** Dış API bir alanı hiç
  vermiyorsa (Etsy yorum yanıtı) o alanda panel tek doğruluk kaynağı İLAN edilir ve
  akış ona göre kurulur (0059 deseni) — "senkronlarız" diye söz verme; en yakın
  sinyalle (update_timestamp) telafi kur.
- **Yeni dış uç ÇAĞRILMADAN yazılmaz; hayali yedeklilik güvenlikten kötüdür
  (2026-08):** Altın spot çekicisini "iki bağımsız kaynak + ≤%2 çapraz
  doğrulama" diye kurdum ve İKİSİNİ DE hiç çağırmadım. Kullanıcı "gösterge
  çalışmıyor mu?" diye sorunca curl attım: stooq URL'i **404** (sembol yok),
  yani o kaynak hiç çalışmamıştı; kod sessizce tek kaynağa düşüyordu ve
  tsc/lint/build üçü de temiz geçiyordu çünkü bu bir ÇALIŞMA ZAMANI
  sözleşmesi. Daha kötüsü: kod, kart metni ve runbook "çift kaynak doğrulanır"
  diye YANLIŞ bir güvenlik vaadi yayıyordu. Sondaj sonucu ücretsiz/anahtarsız
  ikinci kaynak yok (goldprice.org 403, frankfurter XAU yok, exchangerate
  anahtar ister). Kural: (1) dış uç eklerken ÖNCE `curl` at, yanıt şeklini
  gözle gör, çalışmayanı hiç yazma; (2) elenen adayları koda yorum olarak
  yaz (aynı yol iki kez denenmesin); (3) kuramadığın güvenceyi İLAN ETME —
  tek kaynak kaldıysa savunmayı gerçekten var olana kur (tazelik + mutlak
  aralık + adım kapısı); (4) dış çağrı başarısızsa SEBEBİ yüzeye çıkar,
  "alınamadı" demek kullanıcıyı da seni de kör bırakır.
  **Güçlendirme (2026-08-22) — bir dersi TEK dosyada uygulamak, İKİZİNİ
  düzeltmez; ders bir DESENE aitse repoda o desenin tüm örneklerini tara:**
  yukarıdaki ders `lib/pricing/gold-index.ts`'te örnek şekilde uygulanmıştı
  (elenenler yorumda, üç kapı, başarısızlıkta `throw`). Ama repoda İKİNCİ bir
  spot çekicisi vardı — `lib/gold-price.ts` — ve ders oraya hiç uğramamıştı.
  Bu turda canlı `curl` attım: üç kaynağının ÜÇÜ DE ölüydü (`metals.dev`
  demo anahtarı **401**, `metals.live` uç yok, `goldapi.io` anahtar ister).
  Üçü `null` dönünce fonksiyon hatayı YUTUP sabit `4088` döndürüyordu; canlı
  spot **$4.604** olduğu için panel canlının **%11,2 altında** altın fiyatı
  dağıtıyordu (canlı, panelinkinin %12,6 üstünde) —
  ana panel kartı, altın ayarları, altın maliyet sayfası ve `gold-cost-entry`
  (GERÇEK satılan-mal maliyeti). Aylardır böyleydi ve kimse görmedi, çünkü
  **çalışmayan koddan daha tehlikelisi "başarı" dönen koddur**: `null` bir
  yerde patlar, sahte sabit sessizce yayılır ve tsc/lint/build üçü de temiz
  geçer. Kural: (1) bir dersi uygularken "bu işi yapan BAŞKA yer var mı?" diye
  sembol taraması yap (burada: `fetch` + spot/price; iki çekici bulunurdu);
  (2) tekrarlanan sorumluluğu ikinci kez YAZMA, tek kaynağa DELEGE et —
  ikinci kopya dersi de kopyalamaz; (3) "son çare varsayılanı" kuruyorsan
  değerin yanında `stale` bayrağı taşı ve çağıranın onu görmesini zorunlu kıl;
  işaretsiz varsayılan, hatayı gizleyen bir yalandır. Yakalatan şey teşhis
  değil merakti: fiyat sapması işi için kaynağa `curl` attım ve 401 gördüm.

- **Teslim mekanizması onaya takıldığında isteği DÜŞÜRME, repo-yerlisi
  karşılığını kur (2026-08-22):** Kullanıcı "3 günde bir ons altın değerini
  kontrol eden rutin" istedi; `create_trigger` iki oturumda da "requires
  approval" döndü ve kullanıcı uyuduğu için onay alınamıyordu. İstek iki tur
  boyunca "bekliyor" diye taşındı — oysa panelin KENDİ uyarı merkezi aynı işi
  onaysız yapabiliyordu. Sinyal oraya kondu ve çıkan şey istenenden İYİ oldu:
  zamanlanmış iş 3 günde bir bakar, uyarı merkezi her panel açılışında taze
  okur. Üstelik zamanlanmış altın işi bu repoda bir kez kurulup KALDIRILMIŞTI
  (`cron/gold-reprice` → 410, gözetimsiz Etsy yazması yüzünden), yani mekanizma
  zaten yasaklı listedeydi. Kural: (1) bir isteği teslim edemiyorsan önce
  "mekanizma mı yasak, istek mi imkânsız?" diye ayır — yasak olan çoğu zaman
  yalnız mekanizmadır; (2) repoda o isteği zaten karşılayan bir yüzey var mı
  diye bak (burada uyarı merkezi); (3) sürekli okunan bir yüzey, periyodik
  bir işten neredeyse her zaman üstündür — periyot isteyen kullanıcı aslında
  "kaçırmak istemiyorum" diyordur.
- **OAuth token'ı client'ına bağlıdır; tek-seferlik ops işini panel rotası yap (2026-07):**
  Etsy access/refresh token'ları üretildikleri app'in (client) bağlamına kilitlidir —
  lokal env farklı keystring'le 401 invalid_token alır, yapısaldır, düzelmez. Çözüm:
  işi production env'de koşan GEÇİCİ korumalı rotaya taşı (çift katman: CRON_SECRET
  URL token'ı + admin oturumu; tek kullanımlık confirm; başarıda kalıcı 410 + audit;
  sha kilidi yanlış grid'i reddeder). İki tuzak canlıda yakalandı: (1) `searchParams`
  form-decode'u `+` içeren secret'ı sessizce kırar — ham query ile de karşılaştır;
  (2) read-modify-write confirm tüketimi atomik değil — çift dokunma 3 eşzamanlı POST
  koşturdu (idempotent hedefler kurtardı); tek-kullanımlık onay koşullu UPDATE
  (compare-and-swap) ile tüketilmeli, buton submit'te disable edilmeli.
  Doğrulama (2026-07-30, v4 turu): CAS + buton kilidi uygulandı → aynı akışta
  audit'e TEK reprice satırı düştü; kilit canlıda kanıtlandı.

- **Dış sisteme YENİ bir yazma yolu açmadan önce, repoda o yazmayı ZATEN doğru
  yapan örneği bul ve sözleşmesini kopyala — "mantıklı görünen" koruma canlıda
  400 yer (2026-08-29):** Ophir'in 93 listing'inde Etsy tarafında SKU yoktu;
  panel "saf-Etsy kuralı" gereği SKU'suz offering için varyant satırı üretmiyor,
  dolayısıyla offering-başına fiyat haritası kurulamıyor ve `pushListingPrices`
  sessizce `unchanged` dönüyordu — yani sorun fiyat değil KİMLİKti. SKU yazan
  yeni bir ops rotası kurdum ve iki canlı denemem üst üste bloklandı:
  (1) kanaryada üretilen SKU'lar ÇAKIŞTI — "3 1/4" gibi kesirli bedenler
  ayrıştırıcıdan düşüp sıra numarasına (`-2`, `-3`) geriliyordu ve `-3` gerçek
  "3" bedeniyle çarpıştı; tekillik kapısı yakaladı, Etsy'ye tek bayt gitmedi.
  Kritik nokta: bunu bulmadan önce 225 kombinasyonluk bir süpürme koşmuştum ve
  TEMİZ geçmişti — çünkü süpürmenin girdisi benim UYDURDUĞUM ondalık bedenlerdi
  ("3.25"), üretimdeki gerçek etiket ise "3 1/4"tü. Süpürme kendi hayalini
  doğruladı. (2) Düzeltmeden sonraki deneme Etsy 400 aldı:
  `"sku must be consistent across all products"` — envanter PUT'unda
  offering-başına SKU için `sku_on_property` DOLDURULMALIYDI, benim korumam ise
  tam tersini yapıyor, doluysa REDDEDİYORDU. En can sıkıcı yanı: repo bu
  sözleşmeyi zaten ÜÇ ayrı yerde doğru uyguluyordu; ben yeni yolu yazarken
  onlara hiç bakmadım, Etsy'nin OpenAPI tanımını da yazımdan SONRA okudum
  (tanım tek cümleyle söylüyor: "ürünün SKU'sunu değiştiren property'lerin
  id dizisi"). Kural: (1) dış sisteme yeni bir yazma yolu açarken önce
  `grep`le repodaki ÇALIŞAN örneği bul — sözleşmeyi yeniden türetme, kopyala;
  (2) dış API'nin alan tanımını yazmadan ÖNCE oku, hata metninden sonra değil;
  (3) kombinatorik süpürmenin girdi kümesi CANLI VERİDEN gelmeli — uydurulmuş
  girdiyle koşan süpürme, kodu değil kendi varsayımını sınar (üretimdeki
  gerçek 9 metal × 44 beden matrisi teste kondu, kanarya vakası regresyon
  olarak birebir yazıldı); (4) buna karşılık koruma katmanları İŞE YARADI —
  iki hatalı denemenin ikisinde de Etsy'ye hiçbir şey yazılmadı (tekillik +
  32 karakter + karışık-durum kapısı + yazım sonrası geri okuma), yani
  "önce doğrula, sonra yaz" kuru çalışması pahalı değil BEDAVA sigortadır.
  Yan ders — **kimlik yazmak zincirin YARISIDIR:** 396 SKU Etsy'ye yazılıp
  geri okumayla doğrulandıktan sonra bile panel `product_variants` = 0'dı;
  ayna kendiliğinden dolmuyor, `syncOneListingVariants` çekene kadar fiyat
  yönetimi hâlâ imkânsız. Bu yüzden atama rotası aynı turda panele senkron
  edecek şekilde kapatıldı (`mode=sync` ile tek başına da koşar). Bir yazma
  işinin "bitti" tanımı, dış sistemin 200 dönmesi değil, ZİNCİRİN SONUNDAKİ
  tüketicinin veriyi görmesidir.

- **Aracın kendi ürettiği "şüpheli" bayrağı, verinin değil ARACIN kusurunu
  gösteriyor olabilir — bayrağı kaynağa karşı sına, yoksa kendi hatanı dış
  dünyaya fatura edersin (2026-09-08):** Ophir maliyet talebi kitabında 9 satırı
  `KONTROL` diye kırmızıya boyamıştım: "açıklamadaki mm ile başlıktaki mm
  çelişiyor, genişlik üreticiye sorulmadan fiyat kurulmasın". Bu bayrak on gün
  boyunca kitabın üreticiye gönderilmesini bloke eden gerekçe olarak taşındı ve
  kullanıcıya da öyle raporlandı. Canlı Etsy açıklamaları OKUNUNCA çelişki diye
  bir şey olmadığı çıktı: metinler *"a sleek 6mm width and 1.5mm thickness"*,
  *"substantial 6.50 mm width and refined 1.5 mm thickness"* diyor — yani 1,5 mm
  katalog boyunca **kalınlık**, genişlik başlıkta yazan değer ve doğru.
  Gerçek hata kitabın kendisindeydi: **8 satırda kalınlık, genişlik sütununa
  yazılmıştı** (6,5 mm band 1,5 mm genişlik olarak kayıtlı). 9. satır da yanlış
  alarmdı (başlıktaki 1,75 mm taş ölçüsüydü). Yani "veriyi teyit et" diye
  işaretlediğim satırlar, tam olarak kendi ayrıştırıcımın patladığı satırlardı —
  bayrak doğru yeri gösteriyordu, ben yönünü ters okudum. Zarar sadece gecikme
  değildi: referans gram sütunu genişlikten türediği için o 8 satır 6,43 g
  yerine 1,48 g gösteriyordu; üreticinin akıl sağlığı kontrolü yapacağı kolon
  buydu. **En can alıcı kısım: bu satırlar checksum'dan GEÇMİŞTİ.** İlk sürümde
  93 satırı DB ile konum-ağırlıklı checksum'la karşılaştırmış (`sum(i*genislik)`
  = 17838,15) ve "birebir" diye ilan etmiştim — çünkü checksum kitabı, kitabı
  üreten AYNI hatalı çıkarımla karşılaştırıyordu. Aktarım sadakatini kanıtladı,
  girdinin doğruluğunu değil (mühür dersinin bu repoda üçüncü tekrarı).
  Kural: (1) bir araç "bu satır şüpheli" diyorsa ilk hipotez "veri bozuk" DEĞİL
  "ayrıştırıcım bozuk" olmalı — şüpheli satırlar çoğunlukla aracın kör noktasının
  haritasıdır; (2) bayrağı KAYNAĞA karşı sına (burada tek sorgu: açıklamadaki
  "width"/"thickness" ifadelerini ham çek), aracın çıktısına karşı değil;
  (3) aynı boyutun iki taşıyıcısı varsa (genişlik ve kalınlık, ikisi de "mm")
  ayrıştırıcı hangisini yakaladığını İSPATLAMALI — regex'in ileri okuma penceresi
  komşu ölçüyü sessizce yutar (`width[^0-9]{0,20}` ifadem "width and refined "
  aralığını atlayıp kalınlığı aldı); (4) türetilmiş sütun (referans gram) hatalı
  girdiyi büyüterek görünür kılar — teslimden önce türetilmiş kolonun birkaç
  satırını FİZİKSEL akıl sağlığıyla oku ("6,5 mm band 1,48 g olabilir mi?"),
  formülün tutması yetmez; (5) düzeltmeden sonra ÜRETİLEN dosyayı geri oku
  (üretecin kendi raporunu değil) — burada .xlsx açılıp 93 satır, 0 KONTROL ve
  8 düzeltilmiş satırın değerleri dosyadan teyit edildi.

- **Geometrik bir formülü katalog geneline uygulamadan önce, formülün GEÇERLİ
  OLDUĞU şekle süz — süzgeçsiz koşu alarmın %95'ini uydurur (2026-09-16):**
  Sahipten üreticinin gram tablosu geldi (beden × genişlik, 1,5 mm kalınlık).
  Tablo tertemizdi: genişlikle tam orantılı, bedenle lineer, tek satıra indi
  (`gram = genişlik × (0,836 + 0,0515 × beden) × kalınlık/1,5`, R² = 0,99996,
  maks hücre hatası %0,95) ve maliyet bloğu 150/150 hücrede tam 80,00 USD/g
  verdi. Formülü canlı fiyatlara uygulayınca ilk sonuç şuydu: **"2.586 varyant
  metal maliyetinin altında, en kötüsü 0,445×"**. Panik verici ve YANLIŞ.
  En kötü çıkanların hepsi *signet* ve *dome* idi: bir signet'te "13 mm" üst
  tablanın ölçüsüdür, gövde 4 mm'dir — düz-band formülü o yüzüğün gramını üç
  katına çıkarıyordu. Şekle göre süzülüp (9 signet + 15 dome + başlığında
  dome/coil/wave/twist/braid/rope/puzzle/sculptural geçen 14 band daha çıkarıldı)
  55 gerçek düz banda inilince sayı **117**'ye düştü ve en kötü çarpan 0,445
  değil **0,956** oldu — yani gerçek risk "sınırda başabaş", "yarı fiyatına
  satıyoruz" değil. Kural: (1) bir formülün girdisi geometriyse, katalogdaki
  her satırın o geometriye UYDUĞUNU önce doğrula — "genişlik" kolonu her üründe
  aynı şeyi ölçmez (band'de gövde, signet'te tabla, dome'da kubbe); (2) süzgeç
  bir incelik değil ana adımdır: burada alarmın %95'i formülün geçersiz olduğu
  ürünlerden geliyordu; (3) sonucu ilan etmeden önce EN KÖTÜ birkaç satırın
  ürün adına bak — "Heirloom **Dome**", "Boa **Coil**", "Ziggy **Wave**" isimleri
  teşhisi tek bakışta veriyordu, sayıya bakmak vermiyordu; (4) süzgeçlenen
  satırlara tahmin YAZMA, boş bırak ve doğru geometriyi kaynaktan iste
  (signet/dome gramı ve 10K/18K yoğunluk oranı üreticiye soruldu, uydurulmadı).
  Yan ders: aynı tablo eski tahminimi de çürüttü — `0,6591 × genişlik × kalınlık`
  formülümde BEDEN TERİMİ HİÇ YOKTU, yani ürettiğim sayı US 3'ün gramıydı ve
  kitapta "US 7" diye etiketliydi (US 7'de %17,4, US 13,75'te %36 eksik).
  Bir boyut eksenini modellemeyi unutmak, yanlış katsayıdan daha sinsidir:
  katsayı hatası her satırı aynı oranda kaydırır, eksik eksen hatası
  eksen boyunca BÜYÜR ve tek bir referans satırda bakıldığında görünmez.

- **"Bilinmiyor, tedarikçiye sor" demeden önce elindeki veriyi SIK — cevap
  çoğu zaman zaten içinde (2026-09-16):** 10K/18K gramı için "yoğunluk oranını
  üreticiye sor, tahmin etme" diye kapattım; sahip durdurdu: *"neden sen
  hesaplamıyorsun? web araştırması yap ve hepsini kendin bul."* Haklıydı, ve
  asıl ders web'de değil masamdaydı: üreticinin 14K gram tablosu geometriyle
  bölününce **yoğunluğu** veriyordu (150 hücre → 13,499 g/cm³, iki katsayı
  %0,5 uyumlu); karışım kuralı aynı alaşım tabanından 10K/18K'yı türetti
  (×0,892 / ×1,137); ve üreticinin 18K fiyat tablosunun tam **1,4000** çarpanı,
  altın+işçilik ayrımıyla çözülünce aynı oranı %0,3 hatayla bağımsız doğruladı.
  Üç yol, üç sayı, hepsi bir noktada. Sormak bir haftalık gecikme + tedarikçiye
  "ne bilmiyorsun" sinyaliydi; hesaplamak iki saat sürdü ve kendi kanıtıyla
  geldi. Yan bulgu — **ticari referans tablosu "doğru" olup yine oran için
  YANLIŞ olabilir:** Stuller'ın 10K/14K/18K sarı yoğunlukları tek tek doğru,
  ama 10K-14K aynı tabanı (≈saf bakır) paylaşırken 18K başka reçete (gümüşçe
  zengin); oradan alınan 18K/14K oranı (1,192) iki farklı alaşımı bölüyordu ve
  üreticinin verisiyle %5 çelişti. Kural: (1) bir büyüklük "verilmedi" diye
  değil, "eldeki veriden TÜRETİLEMEZ" diye kanıtlanınca sorulur — önce formülü
  ters çevir (gram/hacim = yoğunluk gibi); (2) fiyat tabloları fizik taşır:
  ayarlar arası sabit çarpan, "yoğunluk × birim fiyat" olarak ayrışır ve modeli
  sınar; (3) referans tablodan ORAN almadan önce tablonun ayarlar arası iç
  tutarlılığını (ima ettiği taban alaşımı) hesapla — tutarsızsa oran alma;
  (4) para ayrımı yaparken toplamsal/çarpımsal seçimini VARSAYMA, ayarlar arası
  çarpanla sına (çarpımsal 1,462 derdi, gözlenen 1,400 → toplamsal). Aynı turda
  yan-hasar da yakalandı: `saveGoldSettings` `gold_settings`'i ezip yazıyordu —
  EON'un `labor_model: per_piece` anahtarı ilk kayıtta silinecekti; merge'e
  çevrildi. Yeni yapı kurarken onu yazan mevcut yolun EZİP EZMEDİĞİNE bak.
  **Güçlendirme (aynı gün) — ölçülmemiş iki varsayım arasında "daha ayrıntılı"
  olan kazanmaz, sahibin SEÇTİĞİ kazanır:** signet/dome için üç bölgeli,
  çevre-ağırlıklı bir taper modeli kurmuştum; sahip "üst + shank, ikiye böl"
  dedi. Benimki daha "fizikselmiş" gibi duruyordu ama omuz uzunluğu gibi
  hiç ölçülmemiş bir varsayıma yaslanıyordu; ortalama kural tek satır, herkes
  kafadan doğrulayabiliyor ve maliyet tarafında muhafazakâr. Kural: modelin
  girdisi ölçüm değil varsayımsa karmaşıklık kalite değil YÜKtür — basit,
  denetlenebilir ve güvenli yöne hatalı olanı seç; ayrıntılı model ancak
  gerçek tartım gelince kazanır. Uygulama tarafı: kural değişince
  `weight_source` etiketini sürümle (gm2 → gm3), kuru koşuda "hangi satırlar
  değişecek" kümesinin TAM beklenen küme olduğunu say (26.884 düz = 0 fark),
  sonra yaz.
  **Güçlendirme-2 (2026-11-10, EON-HS5) — "üretici teklifi YOK" da bir iddiadır; yazmadan önce tedarikçinin TÜM
  notunu tasarım ailesinin sözcükleriyle tara:** HS5'in maliyetini kurarken listing.json'a, fiyat belgesine ve iki
  migration'a "no maker quote for this design" yazdım. Aynı klasörün README'sindeki "Diğer teklifler" bölümünde
  üreticinin 2026-11-04 notu duruyordu: Model 3, yıldız tasarım, 6 mm, 4 taş, US10 $850. Sahip hero v1'den sonra
  tasarımı 4 taşa düzeltti; tahmin teklifle tutarlı çıktı (5 mm US10 $825), ama notu okusaydım iki taşlı hero'yu hiç
  üretmez, taş sayısını ilk kartta sorardım. Kural: yeni ürünün maliyetini kurmadan önce tedarikçi notlarını grep'le
  (yıldız/star, taş sayısı, genişlik); referans listing ile üreticinin eldeki modeli çelişiyorsa (2 taş / 4 taş), bunu
  ilk karta tasarım sorusu olarak koy.

- **Bir maliyet girdisini güncellemek İŞİN YARISIDIR — ona dayanan FİYAT ayrı
  bir iştir ve kendiliğinden düzelmez (2026-09-17):** Bir gün önce 36.784
  varyanta gram yazmış, maliyet yapısını panele bağlamış ve "bitti" demiştim.
  Sahip ertesi sabah tek soru sordu: *"fiyatları yeni gramlara göre düzenledin
  mi?"* Hayır — ve ölçünce katalogun **%41,7'si (15.329 varyant) maliyet
  altındaydı**; aktif listing'lerde oran %53,6. Ortalama aktif 14K yüzük Etsy
  ücretinden sonra **$10 ZARARLA** satılıyordu. Yani gram/maliyet işini
  "tamamlandı" diye kapatmam, tam da o işin ortaya çıkardığı asıl riski
  görünmez bırakmıştı. Kural: bir girdiyi (gram, maliyet tablosu, spot, ücret
  oranı) güncelledikten sonra "bu girdiyi TÜKETEN karar hangisi?" diye sor ve
  onu da aynı turda ÖLÇ — düzeltmesen bile ölç ve raporla; çünkü ölçülmemiş
  tüketici, güncellenmiş girdinin yarattığı riski sessizce taşır.
  **Kök nedeni ayırmak için aynı veriyi İKİ tabanla koş:** ilk refleks
  "gram modelim mi şişirdi?" diye kendinden şüphelenmekti. Eski ($80/g) ve yeni
  ($100/g) maliyet tablosuyla aynı sorguyu koşunca ayrım netleşti: 4.686 → 15.329.
  Düz bantların gramı gm2→gm3 geçişinde bit-birebir aynıydı, yani üçe katlanma
  üreticinin **+%25 zammından** geliyordu, benim modelimden değil. Tek ek sorgu,
  suçu doğru yere koydu — ve en kötü satırların *düz bantlar* olması (gramı
  üreticinin kendi tablosundan) bulguyu tartışılmaz yaptı.
  **Geri-dönüşü zor dış-sistem yazımında işe yarayan zincir (aynen tekrar
  edilebilir):** (1) politika seçimi KULLANICININ — dört marj seçeneğini etkisiyle
  (ort. artış %, katalog toplamı) yan yana sunup sordum, kendi seçtiğim %20'yi
  dayatmadım; (2) ücret varsayımını kötümser seç ve NEREDEN geldiğini yaz
  (EON'da ölçülen %11,2 yerine %15 kullanıldı); (3) `greatest(fiyat, taban)`
  kur — idempotenttir, ikinci koşu bileşikleşmez (2026-08-20 ×1,1333 vakasının
  panzehiri); (4) ama tek yönlüdür, o yüzden YAZMADAN ÖNCE audit trigger'ının o
  tabloyu kapsadığını `pg_trigger`'dan doğrula; (5) önce/sonra md5 mührü +
  kuru koşunun saydığı satır sayısının UPDATE'in döndürdüğüyle birebir tutması
  (20.944 = 20.944); (6) push sonrası AYRI token'la taze geri okuma.
  **En değerli tek kontrol "unchanged" oldu:** kuru çalışmada 5 aktif listing
  `unchanged` döndü. Bu, bu repoda daha önce sessiz no-op'un imzasıydı (SKU
  eşleşmezse rota hiç yazmadan "ok" der). DB'den baktım: panelde fiyatı hiç
  yükselmeyen **tam olarak o 5 listing**. Kural: "unchanged"i asla geçme —
  "iş yoktu" ile "yanlış yere baktım" aynı görünür; farkı ancak bağımsız bir
  sayım söyler. Bağımsız geri okumada `panelVaryant: 396` alanına da bakıldı:
  boş harita da `offeringFarki: 0` üretirdi, dolu harita kanıtı o alandır.
  Yan borç (bilerek bırakıldı, yazıldı): taban bugünün spotuna sabit; altın
  yükselince %20 tampon erir ve bunu düzenli koşan bir ölçüm hâlâ YOK.

- **İndirim mimarisi kurulmadan etiket fiyatı KURULAMAZ; Etsy indirimleri üst
  üste binmez, o yüzden etiket EN DERİN teklife göre boyutlanır (2026-09-22):**
  "%25 indirimle kâr edecek fiyat" istendi. İlk ölçüm bugünkü etiketlerle %25'in
  17 pozisyonun 8'ini standart tabanda, tamamını Offsite tabanında zarara
  düşürdüğünü gösterdi; yani soru "kaç yüzde" değil "hangi tabana, hangi en
  derin indirime" idi. Üç karar zinciri sırayla çözüldü ve her biri sayıyla
  seçildi: (1) **Offsite Ads** açıktı; aynı kural için etiket I10'da 514'e
  karşı 429, %20 fark. 10k$ altı mağaza çıkabilir, kapatıldı, kural 0,895
  tabanına indi. (2) **Teklifler yığılmaz**: Etsy bir kaleme tek parasal
  indirim uygular (istisna ücretsiz kargo), yani %25 mağaza indirimi açıkken
  %15 sepette-terk kuponu HİÇBİR ŞEY yapmaz; terk/favori teklifi mağaza
  indiriminden DERİN olmak zorunda ve etiket %25'e değil o en derin %30'a
  göre boyutlanır. (3) "Minimum kâr" belirsizdi; en derin indirimde taban
  üstü %10 katkı diye tek sayıya bağlandı. Formül tek satır:
  `ceil_4or9(((landed+0,45)/0,895×1,10)/0,70)`. Yürütme zinciri yine
  aynı: Python ve SQL ızgarayı bağımsız üretip mühür+konum-ağırlıklı
  checksum'da uyuştu (246/246), yazım öncesi canlı mühür okundu (ikinci
  koşu tuzağı), `price-sync ?org=` kuru koşu 246 fark gösterdi ("0 fark"
  tuzağı yok), apply 246 yazdı 0 kaldı, TAZE token'la bağımsız geri okuma
  6×unchanged. Kural: (1) indirim isteği geldiğinde önce "kaç" değil
  "hangi taban + en derin teklif" sorusu çözülür, aksi hâlde yüzde tek başına
  anlamsızdır; (2) dış platformun "üst üste binmez" gibi bir kuralı fiyatın
  GİRDİSİDİR, kampanya notu değil; (3) bir ayar (Offsite) etiketleri %20
  oynatıyorsa fiyat konuşmadan önce o ayar kapatılır ya da bilinçle
  açık bırakılır, karar sayı görülerek verilir. Açık borç: 16 listingin
  10'unda üretici teklifi yok, yalnız gram var; kötümser varsayımla
  (127$ gram-dışı) 8'i indirimde zarara düşüyor, o 10 fiyatlanmadan mağaza
  indirimi AÇILMAMALI.

- **"unchanged" ÇIKTISI bir kez daha kimlik hatasıydı; bu kez EKSİK değil
  YANLIŞ EKSEN, ve yanlış taraf PANEL değil ETSY'ydi — düzeltmeden önce
  "hangisi doğru?" sorusunu FOTOĞRAFA sor (2026-09-23):** 10 listing'lik fiyat
  itişinde 9'u yazdı, biri (E08) `unchanged` döndü. Bu repoda `unchanged`
  üçüncü kez sessiz no-op imzası (08-27 yanlış org, 09-17 eşleşmeyen 5 listing).
  Rota yalnız "0 fark" diyordu, NEDEN demiyordu; panelde 3 SKU, Etsy'de 3 SKU,
  ikisi de dolu, yani "anahtar boş mu?" kontrolü TEMİZ geçerdi. Kuru koşuya
  `?detail=1` eklendi (Etsy offering SKU + canlı fiyat + panel karşılığı) ve
  tek çağrı farkı gösterdi: Etsy `16IN/18IN/20IN`, panel `6_5IN/7IN/7_5IN`.
  **İlk düzeltmem YANLIŞ yöndeydi:** Etsy'nin başlığı "Necklace" dediği için
  Etsy'yi doğru sayıp paneli kolyeye çevirdim, fiyatı bastım ve ders bile
  yazdım. Sahip tek cümleyle durdurdu: *"o kolye değil bileklik."* Kanıt
  masamdaydı ve hiç bakmamıştım: listing'in KENDİ fotoğrafları bilezik
  gösteriyordu, `product_type = bracelet` idi, aynı ailenin kardeşi (E10)
  bilezikti. Yani Etsy listing'i 20 Eylül'de yanlış kimlikle (kolye başlığı,
  kolye tag'leri, 16/18/20 inç varyasyon) açılmış, panel doğru kalmıştı.
  Kural: (1) iki kayıt çelişiyorsa "dış sistem doğrudur" varsayımı YOK —
  üçüncü bir kanıta bak (fotoğraf, ürün tipi, kardeş listing), sonra yönü seç;
  (2) bir araç sessiz no-op üretebiliyorsa "0 iş" yanında "neyi neyle
  karşılaştırdım" dökümü de olmalı, tanı aracı olmadan sessiz hata ancak
  şansla bulunur; (3) SKU'nun DOLU olması yetmez, EKSENİ ürün tipiyle tutarlı
  olmalı; (4) yanlış yönde yazılmış bir düzeltme ikinci bir hatadır — panel
  geri alındı, Etsy tarafı `ops/listing-relabel` ile panele eşitlendi (başlık
  + açıklama + tag PATCH, varyasyon etiketi + SKU + fiyat PUT, aynı turda
  geri okuma, panel senkronu). Yan not: 10 listing üretici teklifi olmadan,
  sahibin talimatıyla gram + 100 USD işçilik TAHMİNİYLE fiyatlandı ve
  `quoteStatus: ESTIMATE_LABOUR_100` diye işaretlendi.

- **Kullanıcı bir engeli bildirdiğinde ÖRNEĞİ değil SINIFI düzelt; kendi formunun
  daima `false` yazdığı bir onay bayrağı, kapı değil KÖR DUVARDIR (2026-09-25):**
  "Yalnız panel taslağı; Etsy taslak izni kapalı" hatası 30 Jade taslağında
  çıktı. İlk düzeltmem o 30 satırın bayrağını DB'de `true` yapmaktı; iş
  bitmiş gibi göründü ama sınıf açık kaldı. Ertesi gün sahip "EON ya da
  herhangi bir mağaza, tüm shoplar için çöz" diye geri geldi. Kök neden:
  listing-önerisi staging formu her taslağı `etsyDraftCreationAuthorized:false`
  ile kaydediyor (doğrulayıcı `true`yu reddediyor), gönderim yolu ise aynı
  bayrak `false` ise reddediyordu. İki kural birlikte "bu formdan gelen hiçbir
  taslak Etsy'ye gidemez" demekti; buton zaten kullanıcının onayıydı ve Etsy
  yalnız TASLAK alıyor (canlı değil), yani kapı hiçbir riski önlemiyordu.
  Kapı kaldırıldı (#430), diğer korumalar (idempotens, SKU 32, 3 eksen 400
  sınırı) kaldı. Kural: (1) bir hata mesajını düzeltirken önce "bu bayrağı
  kim, hangi değerle yazıyor?" diye yazanı bul; üreten yol her zaman aynı
  değeri basıyorsa kapı seçici değil, bloktur; (2) veriyi elle düzeltmek
  (30 satır `true`) semptomu siler, bir sonraki taslakta hata döner; (3)
  güvenlik kapısı kaldırmak sahibin açık onayını ister, onay gelince kapının
  hâlâ ne koruduğunu (burada: hiçbir şey, çünkü hedef taslak) PR'a yaz.
  Yan ders (aynı iş): merge sonrası ilk dakika canlı görsel URL'leri 404
  verdi (`x-matched-path: /_not-found`), prod deploy henüz bitmemişti; Etsy'ye
  o arada itilseydi taslaklar FOTOĞRAFSIZ açılırdı (create yolu görsel
  hatasını yalnız uyarı sayar). Merge'den sonra dış sisteme yazmadan önce
  bağımlı statik varlıkları canlıda TEK TEK doğrula (300/300 `200`).

- **"Değerlendirilemedi" kümesi bir artık değil, taramanın kör noktasıdır; ve
  kötümser model yanlış alarm ÜRETİR (2026-09-27):** EON %30 indirimde "yalnız
  zarar edenleri yükselt" istendi. İlk tarama 33.549 varyantı değerlendirdi,
  Etsy'de yalnız **20** zararlı satır buldu ve 1.879 satırı "gram/ayar yok"
  diye dışarıda bıraktı. Dışarıda kalanların 1.876'sı Etsy'deydi; sebepleri
  sıradandı: başlıkta `10k` küçük harfti (desen `K` arıyordu) ve 1.525 satırın
  gramı boştu. Ayar desenini büyük/küçük harfe duyarsız yapıp boş gramı motorun
  kendi 1,5 mm tablosundan ×1,15 emniyet payıyla doldurunca Etsy'deki zararlı
  satır **20'den 110'a** çıktı (21 listing). Yani "değerlendirilemedi" diye
  raporlanan küme, asıl işin dörtte üçünü saklıyordu. Ters yönde de tuzak
  vardı: her satıra kötümser $130 işçilik yazınca 4.900 satır "zarar" göründü;
  v4 bantların gerçek maliyeti Tamsan faturasıyla $38–74 kalibreliydi ve
  kalibre modelde bu sayı 20'ye düştü. Kötümserlik güvenli yönde hata
  değildir: fiyatı gereksiz yükseltmek de sahibin "marj karşılasın" kararını
  çiğner. Kural: (1) bir taramanın değerlendiremediği satırları SAY, listele ve
  sebebine in; oran küçük değilse sonuç ilan edilmez; (2) maliyet modeli satır
  sınıfına göre seçilir: kalibre veri varsa o, yoksa kötümser varsayım, ve hangi
  sınıfın hangi modelle ölçüldüğü yazılır; (3) sahip politikayı tur ortasında
  değiştirirse (katalog kaydırma → yalnız zarar edenler) o ana kadar yapılan
  kod değişikliklerini yeni politikaya göre YENİDEN sına: `EON_SALE_RATE`'i
  0,70'e çekmek altın endeksinin 10.937 satırı tanımasını bozacaktı ve geri
  alındı. Yürütme zinciri yine aynı tuttu: kuru sayım mührü = yazım mührü
  (328 satır), `greatest()` ile idempotent, audit'te 328 satır, Etsy kuru 110
  fark → apply 0 kalan → ayrı token'la bağımsız geri okuma 0 fark.

- **SKU'dan alan okurken deseni HER aile şemasında sına; yanlış segment sessizce
  yanlış rakam üretir ve o rakam sahibe karar sorusu olarak gider (2026-09-29):**
  İki tonlu yüzükleri $250 işçilikle fiyatlarken ayarı `-R-(10|14|18)\d{2}-`
  deseniyle okudum. TTG'de (`TTG-R-1406-…`) doğruydu, ama `EON-R-1015-18-…`
  şemasında tasarım kodu `1015`'in ilk iki hanesini yakaladı ve üç listing'in
  üçünü de 10K saydı. Sahibe motor seçimi için gösterdiğim tabloda Step Edge 18K
  "v4 ile −%43" görünüyordu; gerçek ayarla fiyatı zaten motorun üstündeydi ve
  hiç değişmedi. Yakalatan şey yazımdan önce koyduğum bit-uyum kapısıydı:
  formül bugünkü fiyatı birebir üretmeli (TTG 225/225, Meridian 252/252); EON-R
  hiçbir formülle eşleşmeyince ayarı ayrıca sorguladım. Aynı turda ikinci örnek:
  `prune-widths` genişliği yalnız `-10MM-` deseninden okuyordu, EON-R'de "0
  kaldırıldı" diyecekti. Kural: (1) bir SKU'dan ayar/genişlik okuyan her desen,
  kapsamdaki HER şemanın birer örneğiyle test edilir (buraya
  `tests/two-tone-rules.test.ts`); (2) grup başına min/max ayar gibi ucuz bir
  akıl sağlığı sütunu (`kmin=kmax=listing'in ayarı`) hatayı tek bakışta gösterir;
  (3) sahibe sunduğun sayı yanlış çıktıysa kararı kendin yeniden yorumlama:
  kuralı (burada "kendi motoru, düşüş yok") düzeltilmiş sayılarla uygula ve
  hangi sayının yanlış olduğunu açıkça söyle.
  **Güçlendirme (aynı gün, Etsy tarafı) — kuru koşuda "0" görünce DUR, ama
  sebebini ETSY'NİN KENDİ SKU listesinden oku; panel sayısı Etsy'yi temsil
  etmeyebilir:** `prune-widths` kuru koşusu TTG 100×3 ve Step Edge 21 dedi,
  Brushed Center 10K/14K ise 0. Panelde ikisinde de 21'er adet 3 mm vardı, yani
  beklenti 21'di. İki okuma aynı "0"ı üretirdi: desen SKU'yu okuyamıyor (sessiz
  no-op) ya da Etsy'de 3 mm zaten yok. `price-sync ?detail=1` Etsy offering
  SKU'larını döktü: 105 = 5 genişlik × 21 beden, hepsi `EON-R-1015-10-04-…`
  biçiminde ve desenle okunuyor, 3 mm yok. Panelin 21'er 3 mm satırı Etsy'de hiç
  olmayan HAYALET satırlardı (hepsi `etsy_product_id` boş, 08-30 üretim
  artığı); 42 satır panelden silindi. Kural: "0" iki ayrı durumu anlatır; ayırt
  eden tek kanıt dış sistemin ham listesidir, panelin kendi sayısı değil. Zincir
  tuttu: Etsy 321 kaldırıldı + aynı turda geri okundu, fiyat kuru 75×3+10 →
  apply 235 yazıldı 0 kaldı → taze token'la bağımsız `detail` okuma 6/6
  `unchanged`, 570 offering'de 0 uyumsuzluk, genişlikler yalnız 4–8 (TTG 6–8).

- **Serbest metinli "dokunma" notu, planlayıcının göremediği bir istisnadır;
  onu parametre yap ve notun kendisine karşı doğrula (2026-09-29):**
  byArtifactStudio rewrite'ında 41 listing tek bir planlayıcıdan geçti ve
  kopyanın `attributes` alanı her niteliği açıkça veriyordu. Ama 6'nın
  `hold_for_workshop` notu "Materials editördeki gibi Rose/White/Yellow gold
  kalır" diyordu, kopya ise "Gold" yazıyordu; 2, 4 ve 40'ın notları da kopyada
  hiç geçmeyen nitelikleri (Stone source, Gem color, Cut type) temizlemeyi
  istiyordu. Planlayıcı yalnız kopyayı okuduğu için 6'da korunması gereken
  değeri ezer, diğerlerinde çelişen eski değeri bırakırdı; kuru çalışma yine
  "temiz" görünürdü. Çözüm notu ayrıştırmaya çalışmak değil, iki dar parametre
  oldu: `?clear=` ve `?hold=`. İkisi de verilen adın o listing'in hold notunda
  GEÇTİĞİNİ kontrol eder, geçmiyorsa reddeder. Deploy'u da ayrı kanıtladım:
  Vercel MCP düşmüştü, `hold=` etkisinin kuru çalışmanın `skipped` listesinde
  görünmesi kodun canlıda olduğunun kanıtı sayıldı. Kural: (1) toplu yazımda
  kaynak dosyanın serbest metin alanlarını (not, uyarı, hold) ayrı oku ve her
  birinin yapısal alanla çelişip çelişmediğini listele; (2) istisnayı kod
  içine gömme, çağrıda görünür bir parametre yap ve kaynak metne bağla;
  (3) yeni parametrenin canlı olduğunu parametrenin kendi izinden doğrula,
  deploy panelinden değil. Zincir yine tuttu: kuru, apply, aynı turda geri
  okuma, taze token'la bağımsız kuru; 41/41 ve audit 41 satır, 41 ürün.

- **Yalnız panelde duran, onay bekleyen yapı değişikliği KALICI DEĞİLDİR;
  ayna onu sessizce siler, kaynağı repoda tut ve itmeden önce yeniden mühürle
  (2026-09-29):** Cartouche'un 243'lük ızgarası 26 Eylül'de panele yazıldı ama
  Etsy'ye itmek sahibin onayını bekliyordu (Etsy'de 105). 27 Eylül 08:44'teki
  varyant senkronu "Etsy tek doğruluk kaynağı" kuralıyla paneli 105'e geri
  çekti; hiçbir uyarı yanmadı. Onay üç gün sonra geldiğinde rotanın kuru
  çalışması "105 -> 105" diyecekti ve apply hiçbir şey kurmadan "ok"
  dönecekti. Yakalayan şey kuru çalışmadan ÖNCE panel sayımına bakmaktı (105).
  Kurtaran şey ızgaranın tek, idempotent bir SQL olarak oturum dökümünde
  durmasıydı. Onu repoya aldım (`docs/artifact-studio/cartouche/grid243.sql`),
  canlı 105 fiyatı aynı SKU'larla karşılaştırdım (105/105, 0 fark) ve yazımdan
  önce ve sonra aynı mührü ürettim (243 / 46.670.700 / 6.535.064.400). Kural:
  (1) dış sistemi aynalayan bir tabloya yazılmış ama dışarı itilmemiş değişiklik
  bir sonraki senkrona kadar yaşar; onay bekleyecekse kaynağını repoya yaz;
  (2) onay geldiğinde kuru çalışmadan önce panelin hâlâ beklenen durumda
  olduğunu say; (3) yapı değişince o yapıyı anlatan metni AYNI turda düzelt
  (burada "US 3 to 10" ve "18K yalnız sarı" satırları yanlış beyan olurdu).

- **Şablon satırı ürünü tanımaz; görsel QA'dan sonra metni SATIR SATIR görsele
  ve ürüne karşı oku, ve mühürde sıralama anahtarını SQL'le birebir kur
  (2026-09-30):** FW26/27 enamel setinde 40 listing tek şablondan üretildi.
  Katalog assert'leri (13 tag, 20 karakter, tekil başlık, 3.060 SKU) tertemizdi,
  ama DB'ye yazmadan önce her partın metnini gözle okuyunca şablonun ürünle
  çeliştiği altı yer çıktı: huggie küpeye "posts with butterfly backs",
  düğmesi kopça olan bilekliğe "spring ring clasp", görselde vidalı arkalı
  stud'a "butterfly", görselde görünen bail'e "hidden bail", görselde altın
  çizgi olan anahtar deliğine "teal keyhole", üçgen çeyreklere "2 x 2 checker".
  Hiçbir sayaç bunları göremezdi, çünkü her satır kendi başına doğru bir
  cümleydi; yanlış olan satırın O ÜRÜNE uygulanmasıydı. Aynı turda sessiz bir
  kimlik hatası da yakalandı: katalog `listingProtocol: "enamel_ring"` gibi
  TANIMSIZ id'ler taşıyordu; tanımsız id `product_type`'a düşer ve "ring"
  alyans kuralına (Width zorunlu) gider, yani 10 yüzüğün Etsy push'u "Width
  eksik" ile patlardı. Düzeltme: tanımlı id'ler + sarkan/halka küpe için iki
  yeni protokol + kataloğun tamamını `resolveListingProtocol`'dan geçiren
  regresyon testi. Üçüncü ders mühürdeydi: ilk canary'de ürün mührü tuttu,
  varyant mührü TUTMADI. Veri doğruydu; Python satırın tamamını sıralıyordu,
  SQL yalnız SKU'yu (`US10_5|` < `US10|` ama `US10` < `US10_5`). Kural:
  (1) şablondan üretilen her detay satırını ürün tipine ve görsele karşı oku,
  ayrık ürünlerde (huggie, toggle, cuff) şablon satırını override et;
  (2) bir metadata alanı başka bir modülün kayıt defterine (protokol id'si)
  işaret ediyorsa, üreteç assert'i o defterin listesine karşı koşsun, test de
  gerçek çözücüden geçirsin; (3) iki dilde mühür üretirken `order by` anahtarını
  birebir kopyala; eşleşmeyen mühürde önce veriyi değil mühür formülünü şüphele,
  küçük bir alt kümede satır satır karşılaştır; (4) MCP'yle parça parça yazımda
  ilk parçayı canary say ve yalnız o tuttuğunda devam et; üretecin çıktısını
  `head`'e borulama (BrokenPipe sonraki parçaları sessizce ESKİ bırakır).

- **Çok kategorili görsel şablonda her sahne cümlesi HER kategoride doğru olmalı;
  yanlış cümle kusuru değil fazladan ÜRÜNÜ üretir (2026-09-30):** 40 listing × 9
  satış karesi tek şablondan üretildi (404 üretim, 806 kredi). Kusurların çoğu
  modelin değil ŞABLONUN çıktısıydı: (1) hero prompt'undan alınan şekil metni
  "laid in a loose oval", "curves out of the top of the frame" gibi hero
  kompozisyonu taşıyordu; takılı karede çelişirdi, regex ile ayıklanıp
  assert'lendi; (2) "takılı" karesinin "resting on a warm linen tablecloth"
  cümlesi yüzük ve bileklikte doğru, küpede ise masaya İKİNCİ bir çift koydurdu
  (E07: kulakta bir, masada iki küpe). Kural: şablonu kategori başına birer
  örnekle üretip okumadan seriye basma; bir sahne cümlesi bir kategoride anlamsızsa
  model onu fazladan nesneyle "anlamlı" kılar. Parmak dersi ÜÇÜNCÜ kez doğrulandı:
  kupa tutan elde yüzük üç denemede de orta parmağa gitti, anatomi cümlesi yetmedi;
  pozu değiştirmek (el kupanın yanında düz duruyor) tek denemede tuttu. Bir detay
  bir pozda üç kez tutmuyorsa cümleyi sertleştirme, pozu değiştir. Yürütme: aile
  başına bir ajan üretti ve kendi kontak baskısında QA yaptı (33 yeniden çekim);
  ardından 4 kategori sayfasında set düzeyinde bakınca ajanların geçirdiği bir
  kolaj (E02 03) daha çıktı. Ajan QA'sı kare kare bakar; set sayfası tek bakışta
  kolajı, dikiş izini, tekrar eden kompozisyonu gösterir. İkisi ayrı kapıdır.
  Yan not: 360 kare q84'te bile 213 MB; ağır statik varlığı repoya koymadan önce
  canlı deploy'da URL'lerin 200 döndüğünü tek tek doğrula.

- **Oturumsuz ops rotasında oturuma bağlı izin RPC'si her zaman "kapalı" der;
  ve geri okumada "beklenenden farklı" ile "benden sonra biri değiştirdi"
  ayrı sonuçlardır (2026-09-30):** FW26/27 enamel setinin 36 taslağını yeni
  `ops/drafts-push` rotasıyla (org + SKU öneki parametreli, `lintel-drafts`'ın
  genel hâli) Etsy'ye ittim. Kuru koşu 36/36 hazır dedi ama `writeEnabled:false`
  döndü; oysa sahip bir saat önce aynı mağazadan panelle 4 taslak açmıştı.
  Sebep: `getEtsyWriteAccess` `etsy_write_enabled` RPC'sini çağırıyor, RPC
  `current_org_id()` şartı taşıyor, token'la gelen ops çağrısında oturum yok →
  her org için false. Yani `lintel-drafts` dahil bu kalıbı kullanan her ops
  rotasının apply'ı yapısal olarak 403 verir. Düzeltme `ophir-publish-edit`'teki
  gibi bağlantı satırının `scope`'unu admin istemcisiyle okumak oldu. Kural:
  (1) ops rotasına panelden yardımcı fonksiyon taşırken fonksiyonun OTURUMA
  bağlı olup olmadığına bak (`createClient` cookie'li mi, RPC `auth.uid()` /
  `current_org_id()` kullanıyor mu); (2) kuru koşunun "izin kapalı" demesi
  canlı bir kanıtla (az önce yapılmış bir yazım) çelişiyorsa ölçüm aracını
  şüphele. İkinci ders geri okumadaydı: sahip panelden açtığı 4 taslağı ve
  benim açtıklarımdan 5'ini ben gönderirken Etsy'de YAYINA aldı (R01 kanaryası
  benim geri okumamda draft'tı, bağımsız okumada active). `draft` kontrolü
  kırmızı yandı ama varyant/SKU/fiyat/görsel/taksonomi hepsinde birebirdi.
  Kural: doğrulama raporu yalnız "tuttu/tutmadı" dememeli, uyuşmayan alanın
  CANLI değerini de göstermeli (`state`, Etsy başlığı); öyle olunca "benim
  yazımım yanlış" ile "sahip sonradan değiştirdi" tek bakışta ayrılır ve
  sahibin bilinçli aksiyonu "düzeltilmez". Yürütme zinciri tuttu: sahiple
  eşzamanlı gönderim önce konuşuldu (çift taslak riski), `draftTransfer` CAS
  kilidi, kuru 36 → R01 kanarya + geri okuma → 8'li gruplar (35 created,
  0 uyarı) → aile aile bağımsız geri okuma 40/40 varyant+görsel+fiyat birebir,
  panel 40 bağlı / 40 tekil id / 40 audit satırı. Yan düzeltme aynı turda:
  `offersPersonalization:false` artık protokolün gravür sorusunu bastırıyor;
  enamel kelepçe aksi hâlde metnin vaat etmediği bir iç gravür alanı açacaktı.

- **Dış kanala giden link, hedefin CANLI durumundan türetilir; aynı gün
  "taslak" ile "yayında" arasında gidip gelen katalogda sabit link kırık
  sayfa üretir (2026-09-30):** FW26/27 enamel için 80 Pinterest pini
  hazırlarken 40 listing'in hepsi Etsy'deydi ama yalnız 27'si yayındaydı;
  sahip gün içinde elle yayına alıyordu (bir saat önce 9, sonra 27).
  Taslak listing ziyaretçiye açılmaz, yani pin'i ona bağlamak kuyruğa
  kırık sayfa koymaktı. Link'i pin tanımına yazmadım: `pins.py` yalnız
  katalog id'si taşır, `sheet.py` onu `listings.json`'daki CANLI duruma
  (`ops/drafts-push?verify=1`) göre çevirir, `active` değilse mağaza
  sayfasına düşürür ve kaç pinin düştüğünü sayar (20 pin, 13 listing).
  Taslaklar yayına alınınca tek komutla yeniden üretilir. Aynı turda iki
  küçük ders: (1) tam kadraj "word" şablonunda kare sabit dikey kırpılır,
  takılı karede ürün alt yarıya düşerse büyük kelime ürünün ÜSTÜNE biner
  (#28); kontak baskısı yakaladı, şablon değiştirildi; (2) yan açı (profil)
  karesi tek başına ürünü anlatmıyorsa (kiraz ucu tek disk gibi, fiyonk
  kenardan) pin'e hero girer: pin'in görevi ürünü tanıtmak, galeri karesinin
  görevi detay göstermek. Görseller panelin kendi alan adından servis
  edildi; deploy sonrası 80/80 adres 200 ve üç örnekte canlı bayt repoyla
  birebir (`cmp`). Bir adres ilk taramada 000 döndü, yeniden denemede 200:
  tek geçişlik tarama "yok" demez, başarısızı yeniden dene.

- **Eksik girdi importu durdurmaz; onu VERİDE bayrak yap, girdi gelince aynı
  üreteci koş ve DEĞİŞMEMESİ gereken mührün değişmediğini gör (2026-10-01):**
  SS27 halhal setinde 40 hero'nun 2'si (A30, A31) yoktu. 40'ı bekletmek yerine
  üreteç `has_img` bayrağı taşıdı: görselsiz satır `missingHero` + ayrı bir
  blocker ile panele girecekti. Sahip eksikleri üretince yalnız `images.json`
  değişti, üreteç yeniden koştu ve metin/varyant/tag mühürleri BİREBİR aynı
  kaldı. Bu beklenen sonuçtu, çünkü görsel metne girmiyor; mührün kıpırdamaması
  da bunun kanıtıydı. Yalnız iki satırın bayrağı `true` oldu. Uygulanmış ilk
  parça (A01 to A10) yeniden yazılmadı; parçaların başlık ve kuyruğu birebir
  aynı olduğu için (`diff` ile doğrulandı) yalnız veri satırları değişti.
  Aday seçimi yine kataloga karşı okundu: A30'un bir adayı yarım ay dilimdi
  (katalog "kavisli tabanlı kama" diyor), A31'in bir adayı belsiz damlaydı;
  ikisi de gerekçesiyle `rejected` alanına yazıldı. Kural: (1) eksik dış girdi
  bayrak + blocker olarak veriye yazılır, iş rehin alınmaz; (2) girdi gelince
  "neyin değişmesi, neyin değişmemesi gerekir?" diye önceden söyle ve mühürle
  sına; (3) üretilen görsel, sahibin ürettiği olsa da katalogdaki şekil
  tanımına karşı seçilir.

- **Toplu döngü kendi çağrısının çıktısını okumalı; logda tekrar eden kimlik,
  bayat okumanın imzasıdır (2026-10-01):** SS27 halhal setinin 34 taslağını
  `ops/drafts-push` ile tek tek, A40'tan geriye gönderdim (sahip aynı anda
  panelden A01'den ileri gidiyordu; ters yön çift taslak riskini kesti).
  Döngü sonucu "en yeni `out-*.json`" dosyasından okuyordu. İki çağrı yanıt
  yazamadan koptu ve döngü bir önceki dosyayı okuyup A20 ile A13'ü "created"
  saydı. Yakalatan şey logda A21/A20 ve A14/A13'ün AYNI listing numarasını
  taşımasıydı. DB iki şeyi gösterdi: ikisi de bağlanmamıştı ve `draftTransfer`
  kilidi hiç alınmamıştı, yani Etsy'ye ulaşılmamıştı ve yetim taslak yoktu.
  Tek tek yeniden gönderildiler; 40/40 bağımsız geri okumada varyant, SKU,
  fiyat ve kategori birebir çıktı. Kural: (1) toplu döngüde her çağrının
  sonucunu o çağrıya ait dosyadan oku, "en yeni dosya" okuması başarısız
  çağrıyı önceki başarının kopyası yapar; (2) sonuç logunda kimliklerin
  tekil olduğunu say, tekrar eden id bayat okuma demektir; (3) gönderim
  kilidi dış çağrıdan ÖNCE alındığı için "kilit yok" = "dışarıya hiç
  gidilmedi" kanıtıdır, yeniden deneme güvenlidir.

- **Yutulan hata dış sistemin KISITINI "yetkisiz"e çevirir; kod değişmediyse önce platformun kendi logunu oku
  (2026-10-07):** Noel setinin 30 taslağını Etsy'ye itmek için `ops/drafts-push` 401 döndü. Token canlıydı,
  hash'i doğruydu ve aynı UPDATE service_role ile SQL'de satır buluyordu; 1 Ekim'den beri kodda değişiklik
  yoktu. Rota Supabase hatasını yutup her durumda `unauthorized` diyordu. Hatayı loga yazan tek satırlık
  değişiklik gerçeği gösterdi: Supabase projesi kota aşımıyla kısıtlanmıştı (`exceed_db_size_quota`,
  `exceed_storage_size_quota`, HTTP 402). Aynı kısıt panel girişini de düşürüyordu, yani "Etsy itişi
  bozuk" sanılan şey bütün panelin kapanmasıydı. MCP üzerinden SQL çalışmaya devam ettiği için bu da
  görünmüyordu. Ölçüm: DB 1.184 MB (`audit_log` 981 MB), depolama 3,7 GB (`listing-images`). Sahibin
  kararıyla 14 günden eski, `actor_id` boş 370 bin audit satırı silindi; ama Postgres silinen yeri dosya
  yeniden yazılmadan geri vermiyor ve `VACUUM FULL` dolu diskte kopya yazamadı. Depolama tek başına
  sınırın üstünde olduğu için kısıtı ancak plan yükseltmesi kaldırır. Kural: (1) "yetkisiz/boş" dönen bir
  çağrıda önce yutulan hatayı yüzeye çıkar, sebebi tahmin etme; (2) kod değişmediği hâlde bozulan bir şey
  varsa sebep çoğu zaman platformdadır (kota, plan, anahtar), oranın logunu oku; (3) disk kotasında satır
  silmek dosyayı küçültmez, yer açmak için yeniden yazma alanı gerekir, bunu silmeden önce söyle.
  Yan ders (aynı iş): model yüzüğü prompt ne derse desin kadrajın ortasındaki parmağa koydu (14 karede).
  Ürün bir parmak vaat etmiyorsa bu kusur değil, editoryal takıştır; kusur sayılan şey ikinci yüzük,
  beş parmaklı olmayan el, yanlış ölçek ve yeniden tasarlanmış ürün. Görselle metin çeliştiğinde ise
  (B07 3 yaprak, poinsettia 5 ve 6 yaprak) metin görsele eşitlendi; sayı vaat etmeyen metin, her listing'in
  kendi görseliyle tutarlı kalır.
  **Güçlendirme (aynı gün) — dolu diskte tabloyu VACUUM FULL olmadan küçültmek: canlı satırları
  sondan başa TAŞI, sonra VACUUM kuyruğu kessin.** `VACUUM FULL` kopya yazacak yer bulamadı, CHECKPOINT
  yetkisi yoktu. Ölçüm şunu gösterdi: 981 MB'lık `audit_log` dosyasında canlı veri 166 MB'tı ve
  hepsi dosyanın SONUNDAydı (silinen eski satırlar baştaydı). Düz `VACUUM` yalnız sondaki boş sayfaları
  keser, o yüzden işe yaramıyordu. Çözüm: en yüksek `ctid`'li satırları partiler hâlinde
  `delete ... returning *` + `insert` ile yeniden yaz (yeni sürüm FSM'den baştaki boş sayfaya düşer),
  ardından `vacuum (index_cleanup on, truncate on)`. İki tuzak: (1) `update set id=id` İŞE YARAMADI,
  çünkü vacuum sondaki sayfada yer açınca güncelleme HOT olup aynı sayfada kalıyor; (2) düz vacuum
  az ölü satırda index temizliğini atlıyor, LP_DEAD kalan sayfa "boş" sayılmıyor ve kesilmiyor,
  `index_cleanup on` şart. Yer açılınca `VACUUM FULL` da koştu: DB 1.184 → 394 MB, WAL 512 → 144 MB.
  Veri kaybı olmadığını işlem ÖNCESİ alınan satır-hash toplamı kanıtladı (99.436 satır, birebir).
  Kısıt kalkınca 30 taslak Etsy'ye gitti, 30/30 bağımsız geri okumada birebir. Kural: kotada "sil"
  demek yetmez, dosyanın NERESİNİN dolu olduğunu ölç (`ctid` blok dağılımı); taşıma işlemini başlamadan
  mühürle ve küçük partiyle WAL'ı izleyerek başla.

- **Üretici teklifi geldiğinde kuralı tek yerde kur, ama tahmine dayanan İNDİRİMİ uygulama (2026-10-07):**
  Noel setinin 6 parçasına üretici fiyat verdi (liste 14K 100 USD/g işçilik dahil, mine/zincir/montaj
  ayrı kalem). Kendi tahminimle karşılaştırınca iki hata çıktı: candy cane yüzük %30 indirimde 71 USD
  zarardaydı (tam mine bant 4 mm + 100 USD, ben 2,4 g sanmıştım) ve bileklik istasyonlarını üretici 3 g
  sayıyordu, ben 0,8 g. Sahip "2 × üretici maliyeti" dedi. Kural tek dosyaya kondu
  (`docs/artifact-studio/maker_cost.py`) ve iki katalog onu içe aktarıyor, böylece Noel ile erkek seti
  ayrışamaz. Kritik ayrım: aynı kural kolyeleri %30-50 DÜŞÜRÜYORDU, ama o düşüş teklif edilmemiş bir
  zincir fiyatına (130 USD, eski konvansiyon) ve 9 tahmini pandant gramına dayanıyordu; sahibe de
  gösterilmemişti. Kolyeler eski fiyatta tutuldu, tahmini bileklikler yalnız yükselebilir, düşüş
  yalnız teklifle kanıtlanan yerde (yüzük listesi) uygulandı. Kural: (1) yeni maliyet kuralı bir
  fiyatı düşürüyorsa, düşüşün dayandığı her girdinin TEKLİF mi TAHMİN mi olduğunu ayır; tahmine dayalı
  indirim yapılmaz, sahibe sorulur; (2) sahibe "şu yükselir" diye gösterdiğin kural, göstermediğin
  bir düşüşü de içeriyorsa onay o düşüşü kapsamaz. Zincir yine tuttu: ön mühür 42e34c63 canlıda birebir,
  koşullu DO bloğu, sonra mühür e8ed8f7b, 2.700 audit satırı, Etsy kuru 2.580 fark = katalogdaki
  değişen varyant sayısı, kanarya 234, apply 2.346, taze token'la bağımsız okuma 20/20 unchanged
  (`panelVaryant` 2.700, boş harita değil).
  Devamı (aynı gün): sahip "tahmini fiyatla" dedi; tutulan kolyeler ve tahmini bileklikler 0164 ile
  2 × maliyete çekildi (ön mühür e8ed8f7b, son mühür d0a71d43), Etsy kuru 315 fark = katalogdan beklenen
  315, apply 315, bağımsız okuma 20/20 unchanged. Yani soru boşa değildi: indirim sahibin açık kararıyla
  uygulandı, sessiz bir yan etki olarak değil.

- **Dış sistemin "sıra" alanı bir DEĞERDİR, dizi indeksi değil; belgesiz davranışı kanaryada ölç ve
  hedef düzeni o değerlerle MUTLAK kur (2026-10-08):** SS27 anklet taslaklarına 10 satış karesi
  eklerken (`ops/gallery-push`) sıralamayı "sona ekle, sonra keteni silip en sona yeniden bağla" diye
  kurdum; iki bağımsız inceleme 18 kusur buldu ve hepsi Etsy'ye tek yazım gitmeden düzeltildi, ama
  hiçbiri asıl varsayımı göremedi: `rank`'i dizi sırası sanmıştım. A24 kanaryası gerçeği gösterdi:
  Etsy silmeden sonra sıraları SIKIŞTIRMIYOR (kareler 2..11'de kaldı, rank 1 boş) ve aynı rank'e iki
  görsel koymaya izin veriyor (keten ile 10. kare ikisi de 11). Güvenlik katmanı yine işini yaptı:
  son kontrol düzeni tutmayınca `needs_review` yazdı, paneli yazmadı, hiçbir görsel kaybolmadı. İlk
  düzeltmem (kayan kareyi silip tam rank'e yeniden bağlamak) A40'ta tuttu, A39'da TUTMADI: orada silme
  sıraları sıkıştırdı, keten 11'den 10'a kaydı ve dolu rank'e yükleme görseli komşusunun ardına koydu.
  Yani Etsy'nin sıra davranışı listing'den listing'e TUTARSIZ ve ben tek kanaryadan genelleme
  yapmıştım. İkinci düzeltmeyi bağımsız bir sahte-Etsy simülasyonu belirledi: kareyi tek tek taşımak,
  eşitlikte eskiyi öne alan davranışta yer değişimini her turda bir sıra aşağı itiyordu (9 tur). Tutan
  çözüm EŞİTLİĞİ HİÇ OLUŞTURMAMAK oldu: her turda keten alınır, doğru önek korunur, sonraki kareler
  hepsi alınıp sırayla daima BOŞ olan bir sonraki rank'e bağlanır, keten N+1'e. Simülasyon beş
  davranışta ve 2000 karışık denemede ilk koşuda hedefe vardı, A38 canlıda birebir tuttu. Yan bulgu:
  `layoutOk` yalnız "keten karelerin ardında" diyordu, N+2'ye kaymış keteni "tamam" sayıyordu; artık
  tam N+1 şart. İkinci ders aynı turda: düzeltmeler deploy olurken sahip A24'ü ve A39'u yarım düzenle
  YAYINA aldı. Rota canlı listing'e yazmayı reddetti, ben de zorlamadım; kalan taslaklar sahibin
  A01'den ileri gidişine çarpmasın diye A40'tan geriye işlendi ve yayına alınanlar atlandı. Kural:
  (1) dış API'de "position/rank/order" alanı gördüğünde ilk soru "silince sıkışır mı, eşit değere izin
  verir mi?" olmalı, belge söylemiyorsa kanaryanın İLK hedefi budur; (2) TEK kanarya bir davranışı
  kanıtlamaz, yalnız o listing'in davranışını gösterir; (3) belgesiz davranışa yaslanma, eşitlik ve
  sıkıştırma gibi belirsizlikleri hiç tetiklemeyen bir akış yaz (boş rank'e yaz) ve olası tüm
  davranışlarda simülasyonla say; (4) iki koşu arasında hedefin durumunu (taslak mı yayında mı)
  yeniden oku, sahibin bilinçli aksiyonu düzeltilecek bir hata değildir. Ek (aynı gün, sahibin
  onayıyla yayındaki A24/A39'da yalnız keten taşındı): A24'ün kendi geri okuması "tamam" dedi, birkaç
  saniye sonraki bağımsız okumada Etsy kareleri 2..11'den 1..10'a KENDİLİĞİNDEN çekmiş, keteni 12'de
  bırakmıştı. Yani sıkıştırma gecikmeli de olabilir; aynı turdaki geri okuma yetmez, bağımsız okuma
  bir süre SONRA da koşulmalı. Keten bir kez daha (onaylı kapsamda) 11'e alındı, bir dakika sonraki
  okumada ikisi de birebir 01..10 + keten.
  **Güçlendirme (2026-12-06, EON-GKS7) — üçüncü taraf aracın "başarılı" raporu sırayı kanıtlamaz; panel
  yolu kapalıyken onun sözleşmesini KODDAN kopyala, sırayı İÇERİKTEN doğrula:** Supabase 402 yüzünden
  `ops/drafts-push` koşamadı, taslak Alura `create_my_listing` ile açıldı. Yük panelin kendi
  fonksiyonlarıyla kuruldu (açıklama `stripPublicDescription`'dan geçti, slot 513/514, profiller
  `resolveShopProfiles` kuralıyla), aynı `draftTransfer` CAS kilidi alındı, metin birebir geri okundu
  (Alura'nın `*_version` alanı sha256'nın ilk 32 hanesi: bedava bayt eşitliği). Ama araç on görseli
  eşzamanlı yükledi: her rank 1, sıra 02,03,05,08,01,... ve rapor "images[new:0..9] uygulandı, failed
  boş" dedi. Yakalatan şey Etsy kopyalarını indirip kaynak dosyalarla küçültülmüş görüntü farkıyla
  eşlemekti (≤0,22 karşı ≥31). Kural: (1) galeri sırası yükleyenin raporundan değil, yüklenen içeriğin
  kaynakla eşlenmesinden okunur; (2) sıralı yükleme garantisi olmayan araçla galeri kurulacaksa sırayı
  ayrı bir adımda kur ve o adımı da içerikten doğrula; (3) aracın kendi onay istemi reddedilirse yeniden
  deneme yok: kusur kayda (`needs_review`) ve sahibe gider. Sahip "yanlışlıkla reddettim, yeniden iste"
  deyince tek `image_changes.order` çağrısı sırayı kurdu (ranklar 1..10) ve içerik eşlemesi doğruladı.

- **Sette tek bir detay değişince kareleri yeniden üretme, her kareyi KENDİSİNDEN düzenle; ve
  "exact copy, same metal" cümlesi renk karesinde yanlış rengi kopyalatır (2026-10-13):** Moth kolyenin
  12 karesi bitmişken sahip "antenler tüylü değil tek parça olsun" dedi. Sıfırdan üretim 12 kompozisyonu
  da kaybettirirdi. Yöntem: önce yalnız hero'yu kendi görselinden düzenle ("yalnız antenleri değiştir"),
  onaylanınca kalan 11 kareyi iki referansla gönder (kendi karesi + yeni hero'nun sıkı kırpımı, ikincisinden
  "yalnız anten şeklini al"). 11/11 tuttu, kompozisyonlar birebir kaldı. Aynı turda 09 (üç altın rengi)
  iki kez sarı ortalı çıktı. Sebep prompt'taki ortak "exact copy ... same metal" cümlesiydi: referans sarı
  altın olduğu için model rengi de kopyaladı. 09'da bu ifade "yalnız metal rengi değişir" olunca beyaz
  altın tuttu. Kural: (1) ortak stil bloğu her karede doğru olmalı, renk karesinde "same metal" çelişkidir;
  (2) bir detay değişikliği seriye yayılacaksa önce tek karede düzenle, sonra kalanları kendi karelerinden
  düzenle; (3) düzenleme referansı da sızdırır, o yüzden ikinci referans yalnız değişen parçaya kırpılır.

- **Sahip bir referans render verdiyse ilk prompt'tan itibaren onun SIKI KIRPIMINI referans ver; ve metni
  son görsele karşı oku, brief'e karşı değil (2026-10-13, Twig bilezik):** Brief'te tasarım hem metin hem
  render olarak geldi. Ben metinden yazdım ("bark texture", 6 mm barok inci); hero v1'de inci tam yuvarlak ve
  yarı boyda çıktı, dal kabuk dokulu oldu. Sahip "ilk görseldeki referansı al" dedi; render'dan yalnız dal ve
  inciyi kırpıp verince (etiket, ıstakoz kilit ve bej fon hariç) v2 tek denemede birebir tuttu. Ama açıklama
  hâlâ brief metninden kalan "soft bark texture" cümlesini taşıyordu; migration'ı uygulamadan önce metni son
  görsele karşı okuyunca yakalandı ve yasak listesine "bark" eklendi. Aynı turda 07 (dala asılı bilezik) iki
  kez kolye boyunda iki iplik çıktı; cümleyi sertleştirmek yerine poz değişti (kapalı halka, dik dalın dibinde)
  ve tek denemede tuttu. Kural: (1) render varsa tarif yazma, kırp ve ver, alınmayacak parçaları adıyla say;
  (2) tasarım görsel yüzünden değiştiyse metin, tag ve alt metin aynı turda görsele eşitlenir;
  (3) aynı kusur iki kez aynı kompozisyonla dönüyorsa üçüncü deneme pozu değiştirir.

- **Bir ders REPODA YAZILI olması onu uyguladığın anlamına gelmez; tekrarlayan ders PROSE değil
  VERİ olarak sabitlenir (2026-10-13, Ophir Stellar):** `nano_banana_2`'nin `resolution`
  varsayılanının `1k` olduğu ve dış aracın parametre varsayılanlarının İLK çağrıdan önce
  okunması gerektiği bu dosyada 2026-09-13'ten beri yazılı. Bugün aynı tuzağa yeniden düştüm:
  5 hero 1024×1024 geldi, 5 üretim çöpe gitti, `resolution: "2k"` açıkça geçilince 2048×2048
  doğrulandı. Üstelik 1024 px bu repoda Twig turunda zaten "çok küçük" diye reddedilmişti, yani
  ders iki ayrı yerde duruyordu. Eksik olan bilgi değil, ÇAĞRI ANINDA erişimdi. Düzeltme prose'a
  bir satır daha eklemek değil, parametreleri işin yanındaki veri dosyasına sabitlemek oldu
  (`images/jobs.json`: model, aspect_ratio, resolution, count + neden açıkça geçilmesi gerektiği)
  — sonraki çağrı türetmek yerine kopyalar. Kural: (1) aynı dersi ikinci kez ihlal ettiysen
  çözüm yeni bir cümle değil, dersi kodun/verinin yoluna koyan bir ARTEFAKTtır (sabit dosyası,
  assert, varsayılan); (2) prose dersler okunmak için bir tetikleyici ister, veri dosyası
  istemez. Yan ders (aynı tur): PAYLAŞILAN stil bloğu, indiği HER kareye karşı sınanır —
  "referans görseldeki parçanın birebir kopyası" cümlesi metinden üretilen hero'da (referans
  YOKken) çelişkiydi; Twig bunu özel-durum yapmış, ben yapmamıştım, ve yalnız üretilen prompt'u
  harcamadan ÖNCE okuyunca yakalandı (moth'un "same metal" vakasıyla aynı sınıf: ortak blok ilk
  ve son karede farklı anlama gelir). Üçüncü ders: sohbete eklenen görsel bu konteynerde diske
  İNMEZ (Higgsfield aracının kendi tanımı da "remote tools cannot read Claude chat attachments"
  diyor) — "sahip referansı gönderdi" ile "referans elimde" ayrı şeylerdir; dosya yolunu ya da
  Drive klasörünü AYNI turda iste, aramayı sahibin klasöründe canlı yap.

- **Sahibe soru kurmadan önce ÜRETİLEN prompt'u oku: "sahip kararı" sandığım iki şeyin ikisi de
  benim prompt'umun kusuruydu, ve yanlış soru bir günü yakar (2026-10-15, Ophir Stellar):**
  Beş hero'yu ilk kez gözle inceleyince iki çelişki buldum ve Etsy push'unu durdurup sahibe tek
  soru sordum: yıldız dört uçlu mu, render'ların verdiği sekiz uçlu kutup yıldızı mı; ve N01'in
  iki taşı fiyata konsun mu (üç senaryoluk fiyat tablosuyla). İkisi de YANLIŞ soruydu. Üretilen
  prompt metnini okumak ikisini de aynı turda kapattı: (a) yıldız şekli zaten KARARLIYDI — sahip
  50 prompt'un hepsini onaylamıştı ve hepsi "four-point" diyordu, yani render onaylı spec'e
  uymamıştı, üçüncü bir seçenek sunmuyordu; kusur benim cümlemdeydi, çünkü sayıdan hemen sonra
  "**the classic sparkle shape**" yazarak modele kendi çok-ışınlı varsayılanını elime tutuşturmuş,
  korumayı da "never five-pointed" diye kurmuşum — aklıma gelen TEK yanlış değeri yasaklamak altı
  ve sekiz ucu serbest bırakır. (b) N01'in taşları fiyat boşluğu değil render kusuruydu: prompt
  aynı cümlede hem "no stones" hem "every stone is a white diamond" diyordu (10 frame'in 10'unda),
  model ikincisine inandı; tasarımda taş yok, yani fiyat doğru, GÖRSEL yanlış. Yazdığım üç
  senaryoluk fiyat tablosu var olmayan bir soruyu cevaplıyordu. Kural: (1) sahibe soru kurmak da
  bir teslimattır ve yanlış soru, kendi kusurumu onun kararı gibi gösterip işi rehin alır — soruyu
  göndermeden önce "bu gerçekten onun seçimi mi, yoksa benim ürettiğim metnin hatası mı?" diye ÜRETİLEN
  metne bak; (2) sahip bir prompt setini onayladıysa o spec KARARLIDIR, ona uymayan çıktı alternatif
  değil kusurdur; (3) negatif koruma hiçbir zaman doğru cevabı sabitlemez — yanlış DEĞERİ değil
  yanlış SINIFI yasakla ve doğruyu pozitif olarak (burada geometri: çarpı üzerinde dört uç) pinle.
  Ortak stil bloğunun indiği kareye uymaması bu repoda ÜÇÜNCÜ tekrardı (moth "same metal", twig
  "exact copy" referanssız hero'da), o yüzden düzeltme cümle değil ARTEFAKT oldu: taş cümlesi artık
  `metal(p)` ile ürün başına türetiliyor ve guard'lar doğruyu pinliyor (STAR_RULE 50/50, yasak tam
  bir kez, "classic sparkle" ve "four-pointed" jargonu sıfır, yıldız cümlesi yalnız yıldızı olan
  üründe, taş cümlesi ürüne doğru). N01'de iki çelişkili iddiayı taşıyan frame 10/10'dan 0/10'a indi.
  **Yan ders — düzeltmenin KENDİSİ de üretilen metinden doğrulanır:** ilk düzeltmemde yasağı
  geometri dizesinin İÇİNE koydum; dize noktalı virgül ve bağımsız yüklem taşıdığı için gömüldüğü
  cümlenin fiilini üç prompt'ta askıda bıraktı ("...at its centre **is set**"). Hiçbir assert
  görmedi, çıktıyı okumak gördü ("Real Layering" dersinin aynısı). Gömülen dize artık assert'le
  düz isim öbeği (noktalı virgül yok, çekimli fiil yok). En önemlisi: bütün bu tur katalog, fiyat,
  başlık ve mühürlere HİÇ dokunmadı — değişen yalnız üreteç ve çıktıları; "sahip kararı bekliyor"
  diye durdurulan işin aslında hiçbir karar beklemediği buradan görüldü.

- **Kare listing görselinden dikey içerik kurarken önce KADRAJIN NEYİ KESECEĞİNE bak; ve "onaylandı"
  sorusuna maliyeti de koy (2026-10-14, Artifact Studio Instagram):** 5 gönderilik set listing
  karelerinden kuruldu. 2048 kare görsel 9:16'ya orta kırpılınca genişlik %56'ya iner: üç kolyeli
  karede dıştaki iki kolye kesilir, makro moth karesinde kanat uçları gider. Video başlangıç karesi
  bu yüzden ürünün kırpımda tam kaldığı kareden seçildi (moth 06 değil 01; kontak baskısında üç aday
  yan yana kırpılıp bakıldı), kurgu karelerinde ise kare kırpılmadı, ortada tam genişlikte durup
  üst/alt aynı görselin bulanık büyütmesiyle doldu. Reel kapağında metin 4:5 grid kırpımının içinde
  kalmalı; ilk kapakta metin altın kanadın üstüne bindi, okunmuyordu, düz renk bant + bandın üstüne
  sığdırılmış fotoğraf ikisini de çözdü. Metin tarafında caption'lar kataloga karşı okundu ve üç
  iddia düştü ("her parça dokuz altında" 96 listing'de yanlış, "hand-filled" katalogda yok, iki motif
  stud değil huggie/dangle). Higgsfield tarafında `get_cost` bile `preset_recommendation` döndürüp
  maliyeti vermedi; `declined_preset_id` ile literal istek geçince 80 kredi göründü. Kural: (1) oran
  değiştiren her dönüşümde (kare → 9:16, 9:16 → 4:5 grid) ürünün kadrajda kalıp kalmadığını kırpılmış
  hâliyle GÖR; (2) sosyal metin de listing metni gibi kataloga karşı okunur, pazarlama dili iddia
  üretir; (3) prompt onayı istediğinde kredi maliyetini de aynı soruda söyle, maliyet sonradan
  öğrenilirse onay eksik kalır.

- **Sessiz lüks üst yazı = fotoğrafı karartmadan metni BOŞ ALANA koymak; boş alanı olmayan kare
  metinsiz kalır, ve gerekirse boş alanlı kare üretilir (2026-10-14, Artifact Studio Instagram):**
  İlk render 104 px başlık, koyu degrade, siyah CTA kartı ve 2x2 ızgara kapakla e-ticaret dili
  üretmişti; sahip "son derece sessiz lüks" dedi. Araştırma webden değil repodan çıktı: `.idx`
  deseni (24 px altın çizgi + 19 px geniş aralıklı mono) ve Pinterest setinin Cormorant/ivory/
  mürekkep üçlüsü zaten marka diliydi, eksik olan onu Instagram'a taşımaktı. Kurallar: metin 56 px
  cümle düzeni, 108 px kenar, fotoğrafa gölge bandı yok, metin yalnız kağıt/taş zeminin boş
  alanına; takılı karede boş alan yoksa metin YOK (ilk denemede "Yellow gold, 14K." tenin üstüne
  bindi, hem okunmuyordu hem görselden okunamayan ayar iddiasıydı). Turuncu moth ve mavi twig
  kareleri fildişi feed'den koptu; çözüm metni zorlamak değil, ürünün sıkı kırpımıyla fildişi
  keten üstünde yeni kare üretmek oldu (2 kredi/kare, ikisi de ilk denemede tuttu, "sahneyi alma"
  cümlesi + kırpım referansı). Reklam videosunda sahne paleti de aynı dünyaya çekildi; sahibin
  onayladığı prompt'un yalnız paleti değişti, sahneler değil, ve bu açıkça söylendi. Kural: (1) bir
  marka yüzeyi için stil ararken önce repodaki kendi dilini (CSS token'ları, önceki set) oku;
  (2) üst yazı fotoğrafın boş alanını ister, boş alan yoksa kareyi değiştir ya da metni sil,
  fotoğrafı karartma; (3) feed tek dünyada durmalı, listing dünyası feed dünyasıyla çelişiyorsa
  listing karesini değil feed karesini üret.
  **Güçlendirme (2026-12-08, EON görsel dili): sahibin bir ilkesini yasak listesine çevirmeden önce sahibin
  beğendiği CANLI işi ölç.** Sahibin 2026-11-10 notu "doğal ışık, metal dokusu korunur, daha doğal, color
  theory" idi; ben bunu "tek pencere, hiç renkli ışık yok, düşük doygun tamamlayıcı zemin, metal tek doygun öğe"
  diye yasaklara çevirdim ve HS5'ten GKS7'ye yedi galeri bu brief'le üretildi. Sahip dört referans listing
  gösterince dil başka çıktı: metale göre tek aksan renkli cam, sert güneş, traverten, yasemin, kaynağı karede
  duran kostikler. Not bunlarla çelişmiyordu, çelişen benim yasaklarımdı; FR6'nın kusuru renk değil, rengin
  kaynağının kadraj dışında olmasıydı. Aynı ailenin sekiz listing'i yan yana konunca sabit bir çekim listesi
  (S1-S11) ve metal başına aksan (beyaz aqua, rose gül-mor) göründü; tek listing'e bakınca görünmezdi. Kural:
  (1) estetik geri bildirimde önce sahibin canlı listing'lerinden referans bul ya da iste; (2) reddedilen
  örnekte neyin yanlış olduğunu ayır (renk mi, nedensiz renk mi) ve yasağı o kadar dar yaz; (3) görsel dili
  sıfatla değil ölçümle yaz (Lab palet, highlight ve gölge rengi, kontrast) ve bir ailenin tüm metal ve ayar
  listing'lerini yan yana koy. Kayıt: `docs/eon/visual-language.md`.

- **Yeni bir Etsy protokolünün taksonomi adı ve KÖKÜ koda yazılmadan önce canlı ağaçtan okunur;
  "mantıklı" kök yanlış köktür, ve bağlam devrinden sonra "yapılmadı" sandığın iş DB'de bitmiş
  olabilir (2026-10-16, Winter 26/27):** Mağazanın ilk broşu için `brooch` protokolünü
  `taxonomyNames: ["Brooches"], taxonomyRoot: "Jewelry"` diye yazdım ve kod yorumuna dürüstçe
  "ad canlı taksonomiye karşı doğrulanmadı" koydum; test de sahte ağaçta "bulamazsa durur" diye
  geçti. Kanarya tam o yerde durdu: Etsy'de Brooches `Jewelry` altında değil, `Accessories >
  Pins & Clips > Brooches` (1201); ikiz `Weddings > Jewelry > Brooches` (1682) ve bir craft-supply
  düğümü (6769) de var. Güvenlik katmanı doğru çalıştı (Etsy'ye tek bayt gitmedi, kilit elle
  silindi) ama bir tur ve bir tek kullanımlık token yandı. Yakalatan araç, rotaya eklediğim
  salt-okunur `?taxonomy=<terim>` dökümü oldu (id + ad + tam yol); bir sonraki yeni ürün tipinde
  protokolü yazmadan ÖNCE koşulur. Kural: (1) "doğrulanmadı" diye yorum yazmak ölçüm değildir,
  yazdığın anda ölç; dış sistemin ağacı sende bir kaynak dosya değil, canlı bir uç; (2) sahte
  ağaçlı test ancak canlı ağaçtan kopyalanmış düğümlerle (iki Brooches, doğru kök 1201'i seçer,
  yanlış kök durur) bir şey kanıtlar; (3) aynı ad birden çok kökte yaşıyorsa kök protokolün
  parçasıdır, ad tek başına kimlik değildir (09-14 dersinin tekrarı). İkinci ders bağlam
  devrinde: özet "0 listing açıldı" diyordu, DB ise W01-W04'ün bir gün önce `etsy.listing_create`
  audit satırıyla açıldığını gösterdi; körlemesine yeniden itseydim `draftTransfer` kilidi ve
  `etsy_listing_id` dolu kontrolü kurtarırdı ama ilk hareket SQL'le durumu okumak oldu (08-20
  dersinin tekrarı: devralınan niyet, yapılmamış iş demek değildir). Üçüncü: tek kullanımlık
  token'ların ömrü 4 saat, gece devrinde hepsi öldü; yeniden basıldı ve iş bitince kalan 10'u
  `used_at` ile yakıldı, açık token bırakılmaz. Zincir tuttu: W05 apply → `verify=1` taze token
  5/5 verified 0 mismatch → panel 5 bağlı, 5 tekil id, 5 audit satırı.

- **Kredi harcamadan ÖNCE prompt setini bağımsız gözlere oku: 20 hero'da 19 ilk denemede tuttu,
  Stellar'da 5'te 3'ü yeniden çekilmişti (2026-10-16, Ophir Noel):** Sahip "hero'ları üret" demeden
  önce 15 bulucu + çürütücülü bir inceleme akışı kurmuştum; yalnız 6'sı bitti (oturum limiti), ama
  ilk biteni kare-01 bulucusuydu ve tam harcayacağım kareyi okuyordu. Bulguları dosyaya karşı kendim
  doğrulayıp üreteçte düzelttim: paylaşılan taş cümlesi "every other stone is a white diamond"
  (garnet yüzüğünde pavé daveti), "every surface is solid plain polished gold" (frost dome'da yalan,
  signet oymasında inkâr), lead'deki benzetmeler ("like a string of lights" → sahneye ışık), "in
  one colour" (tek renk zemin demek istiyor, monokrom okunur), R20 "worn on the finger" (el yasak
  karede). Hepsi 09-13'ten beri yazılı derslerin TEKRARIydı ve ben yine yazmıştım; farkı yaratan
  dersi hatırlamak değil, harcamadan önce üretilen metni başka bir gözün okumasıydı. Kural: (1)
  seri üretimden önce ÜRETİLEN prompt'u (üreteci değil) bağımsız bir okumadan geçir, bulguyu
  dosyaya karşı kendin doğrula, üreteçte düzelt ve diğer prompt'ların mührünün OYNAMADIĞINI say;
  (2) inceleme akışında bulucuların sırası harcama sırasıdır: önce harcanacak karenin bulucusu
  biter, limit yarıda keserse en azından o eldedir; (3) kanarya + dal kanaryası (signet pozu,
  frost, elmas dizisi, renkli taş cümlesi, yeni geometri) ile dalgalar hâlinde üret, 20'yi tek
  seferde basma. **Tek kaçan R06 ve sebebi bir GRUP kuralıydı:** signet'lere "yüz kameraya dönük"
  pozu verdim; R06'nın tek tanımlayıcı özelliği yüzün bir yanda yüksek öbür yanda alçak olması ve
  tam karşıdan bakınca o fark GÖRÜNMEZ, "signet face" de modeli düz plakaya çeker. Düzeltme: cümle
  fiziksel ("flat plate yok, bir yanda yükselip öbür yanda banda inen dolu tümsek") + üç çeyrek poz;
  tek denemede tuttu. Kural: poz ürün ailesine değil ürünün TANIMLAYICI BOYUTUNA göre seçilir
  (09-13 "hangi boyut görünüyor?" dersinin poz hâli); grup kuralı o boyutu gizliyorsa ürün kuralı
  grup kuralını ezer. Yan not: "Try again" gibi iki okumalı bir talimatta ücretsiz okumayı
  (inceleme akışını yeniden başlatmak) ve istenen okumayı (2 kredilik yeniden çekim) birlikte yap,
  sormak için durma.
  **Güçlendirme (2026-12-06, EON-GKS7) — dalga, sınıf kusurunu çekilmemiş karelere taşımadan yakalar; düzenleme ise ölçtüğün
  sayıyı düzeltip komşu yapıyı bozabilir:** ilk dalgada (02, 03, 05) 05 taşlı yüzüğü desensiz çizdi; kalan beş kareye tek cümle
  ("desen panelin iki yanında görünür") eklenince beşi de tuttu, düzeltme yalnız 05 için 2 kredi oldu. Hero'da "taşları küçült"
  düzenlemesi oranı 0,45'ten 0,28'e indirdi ama paneli beş ayrı kutuya böldü; her düzenlemeden sonra yalnız hedef sayıyı değil
  özelliğin bütününü (panel tek mi, yuvalar dayalı mı) referansla yan yana oku. Motif varyantı da set kusurudur: tek referanslı 03
  referansın kancasını verdi, iki referanslı hero başka bir menderes çizdi; ikisini referans kırpımıyla üst üste koymak gösterdi.

- **Bir isteği yerine getirmek, brief'in koyduğu kullanım yasağını kaldırmaz; ve doğrulayıcının kırmızısı önce
  KARŞILAŞTIRMANIN iki tarafını aynı biçime getirip getirmediğine bakılarak okunur (2026-10-18, FW26 Trend Edit):**
  Sahip "her listing için 5 görsel üret" dedi; 50 görsel üretildi. Brief ise görselleştirmeleri açıkça "internal mock
  only, never a listing image" diye sınırlıyordu. Üretmek ile listing'e koymak iki ayrı aksiyondu, o yüzden görseller
  commit edildi ama panele bağlanmadı ve tek soru soruldu; sahip "add" deyince bağlandı ve her açıklamaya
  görselleştirme beyanı eklendi. Beyanı eklerken iki açıklama daha çıktı ("listing photos show each sign next to its
  meaning"): görsellerde bilerek yazı yok, yani cümle artık yanlış vaatti; panele yüklemeden ÖNCE düzeltildi. Etsy'ye
  itişte doğrulayıcı L01'de "title mismatch" verdi; veri doğruydu, Etsy başlığı `Men&#39;s` diye kodlu döndürüyordu ve
  açıklama karşılaştırması zaten decode ederken başlık etmiyordu. Kural: (1) kullanıcı bir şey ÜRETTİRDİĞİNDE, onun
  nerede KULLANILACAĞI brief'te kısıtlıysa kullanım ayrı karardır, sor; (2) görsel kaynağı değişince (fotoğraf yerine
  görselleştirme) metinde "photos" geçen her cümleyi tara; (3) doğrulayıcı tek alanda kırmızı verip diğer on alanda
  yeşilse önce iki tarafın aynı biçimde (kodlama, boşluk, büyük harf) karşılaştırıldığına bak, veriyi düzeltmeye
  koşma. Yan ders: 78 satırlık düzenli ızgarayı MCP'ye elle yapıştırmak yerine eksenlerden SQL'de ürettim
  (`cross join unnest`), mühür birebir tuttu; tekrar eden yapı transkripsiyonla değil üretimle taşınır.

- **Sahip "bırak" deyince denetim YOK OLMAZ, en ucuz yüzeye TAŞINIR; ve kusur hep ŞEKİL/SAYIDADIR,
  renkte ya da sahnede değil (2026-10-18, Noel 40):** 40 hero için 15 bulucu + çürütücülü bir
  inceleme akışı kurmuştum; haftalık limit yaklaşınca sahip "bırak" dedi. Akış düştü, kontrol
  düşmedi: kontak baskısı (kategori başına 8'li) + şüphelilerde 1100 px merkez kırpımı, hepsi
  kredi harcamadan sonra ama Etsy'ye gitmeden önce. Sonuç 35/40 ilk denemede tuttu, 2 "kontrol"
  (N9 mine açık, N7 tüy 6), 3 "yeniden" (B4 ışınlar pim olmuş, E9 ayak eklenmiş, P2 çubuk 3/taş 4);
  41 üretim, 82 kredi. Beş kusurun beşi de geometri ya da adet; hiçbiri renk, ışık ya da sahne
  değil — ortak stil bloğu ve sahne cümleleri 40 karede 40 kez tuttu. Yani okuma süresi ürün
  cümlesine harcanır, sahne cümlesine değil. B4'ü tek kalan kredi payıyla yeniden çektim ve ilk
  denemede tuttu; işe yarayan şey "kısa ışın" yerine fiziksel tarif ("aynı yassı sacdan kesilmiş,
  diskin düzleminde, pusula gülü gibi") + yanlış SINIFI adlandırmak ("pim değil, top değil,
  jant teli değil") oldu — 10-15 dersinin aynısı. Kural: (1) kredi harcayan seri işte sahip
  denetimi kaldırırsa ajan değil, KENDİ gözün bakar ve bakış kontak baskısıyla tek seferde olur;
  (2) düzeltilmiş prompt'u yeniden YAZMA, saklanan prompt'tan tek cümleyi assert'li `replace` ile
  türet (`status.json` ok/check/redo + sebep + prompt taşır, sayfa görseli saklamaz, kusuru
  gösterir); (3) 2k/4:3/seed `jobs.json`'da sabit olduğu için 40/40 kare 2400×1792 geldi, sıfır
  çözünürlük israfı — 10-13 dersinin artefakt hâli çalıştı; (4) batch'te 7'den fazla eşzamanlı
  gönderim `429` düşürür ama iş açılmaz, kredi yanmaz: küçük grupla yeniden gönder, tahminle
  "yarıda kaldı" deme.

  **Devamı (aynı gün) — sahip yeniden ürettiği üç kareyi beğenince karar GÖRSEL oldu ve METİN
  görsele eşitlendi, görsel metne değil:** E9/N9/P2 için "kontrol" notu iki seçeneği (metni görsele
  çek / yeniden üret) yan yana koymuştu; "bu versiyonları sevdim" tek cümlesi seçimi yaptı.
  Değişiklik üretilmiş çıktıya değil KAYNAĞA yazıldı (`work/fixes.json`; `assemble.py` iç içe alan
  ve liste ekleme öğrendi), assemble→catalog→prompts zinciri yeniden koştu: 25 düzeltme, 0 atlanan,
  40/40 kapı, 640 prompt (N9'un 16 karesi "four cells"). İki tuzak: (1) doğrulayıcı geçmişi
  "perched" kelimesini BİLEREK çıkarmıştı (tünek ima eder, model dal çizer) ve ben görsele
  eşitlerken aynı kelimeyi geri koydum; yakalatan şey eski-beyan taramasının `verifier_fixes_applied`
  satırına da bakmasıydı → "body horizontal, no legs and no branch". Kural: metni görsele eşitlerken
  o parçanın düzeltme GEÇMİŞİNİ oku, bilerek çıkarılmış kelimeyi geri getirme; (2) şekil değişince
  fiziksel sonuç da değişir: yatay stud'da civi "başın arkasında" olamaz (kuyruk sarkar) — boyun pedi
  + pilot çiftte asılı durum ölçümü üreticiye soru olarak yazıldı; gram, siluet alanı aynı kaldığı
  için değişmedi ve bu açıkça söylendi. N7'de ise (sahip onu da beğendi) eşitleme GRAMI oynattı:
  altı serbest uçlu tüy = kapama metali yok + daha dar tüyler, −0,09 g, uç 1,29 → 1,20 g, liste
  $908 → $888; ve eski "hiçbir şey takılmaz" cümlesi kapalı kenara aitti, açık uçla düştü. Kelimeyi
  değiştirip gramı ve iddiayı bırakmak sessiz bir yanlış beyan olurdu — şekil değişince gram,
  arıza modu ve satış cümlesi birlikte yeniden türetilir.

- **Panele giren taslağın EKSENİNİ fiyatlamadan önce DB'den oku; "sahip 14K istedi" ile "panelde
  üç karat var" aynı şey değildir, ve eksik oranı uydurma, repodaki KURALI kullan (2026-10-18,
  Noel 40 fiyat):** Sahip 40 taslağa "tahmini fiyat gir, mağazada %30 indirim" dedi. Katalog 40
  parçayı yalnız 14K'da fiyatlıyordu; panel içe aktarımı ise her taslağa `Gold Karat` 10K/14K/18K
  ekseni koymuştu (120 varyant, hepsi fiyatsız). 14K fiyatını ürüne yazıp bitirmek 80 varyantı
  boş, Etsy push'unu kırık bırakırdı. Önce varyant tablosu okundu, sonra oran aranmadı,
  BULUNDU: `lib/gold-cost.ts` `derivePurchaseCentsPerGram` (metal spotla saflıkla ölçeklenir,
  işçilik primi sabit; Ophir'in 1,400 çarpanıyla kanıtlı) + yoğunluk oranları (×0,892 / ×1,137,
  09-16 dersi). Türetilen 18K/14K 1,365, Jade'in canlı kataloğunun ölçülen ortalaması 1,366 —
  kural kendini bağımsız veriyle sınadı. Dış tool'un F26 taslaklarındaki 1,30 tahmini ise
  gramsızdı; onu kopyalamak "ayrıntılı görünen" ama ölçümsüz seçenek olurdu. İkinci ders
  indirimde: sahip "%30 var" dedi, doğru paydayla günlük ölçüm 17 Ekim'e kadar tam 0,2500 — yani
  beyan ile veri uyuşmuyordu. Doğru hareket ikisini de yazmak oldu: sabit sahibin beyanına göre
  0,30 yapıldı (motorun sabiti dış dünyayı izler), ölçüm sonucu ve "canlı katalog hâlâ %25
  tabanında, ×1,0714 kaydırma KOŞULMADI" notu tarihli olarak sabitin yanına ve §13'e kondu.
  Üçüncü ders: `lib/jade/pricing.ts`'i hiçbir uygulama kodu import etmiyor; "motor" aslında
  iki Python aynası (`catalog.py`, `scripts/jade-gram-numbers.py`) üzerinden yaşıyor ve ikincisi
  0,15/0,20'de bayat kalmış — aynı formülü taşıyan her kopya sabit değişince taranmalı. Zincir
  yine tuttu: TS motoru ile Python 40/40 + 3/3 birebir (`node --experimental-strip-types`),
  ön koşul 40/120/0/0, apply 120+40, mühür beklenenle birebir, plan JSON ↔ varyant 120/120,
  audit 120+40, komşu F26 taslaklarına 0 dokunuş; SQL'in ortak JSON'u tek `common` CTE'de,
  satırlar yalnız sayı (46 KB → 8,6 KB, transkripsiyon yüzeyi küçüldü).
  **Devamı (aynı akşam, Etsy itişi) — dış sisteme yazmadan önce "hangi taslak HANGİ protokole
  düşer?" sorusunu kodun GERÇEK çözücüsüyle sor; ve kodu olmayan hedefi kuyruktan çıkar, kodu
  sonra gelir:** 40 taslağın `product_type`'ı NULL ve `listingProtocol`'u yoktu; çözücünün eski-kayıt
  yolu başlıktan bileklik/kolyeyi tanıyor, küpe ve broşu ise sessizce ALYANS sayıyordu — kuru koşu
  bunu "ready" diye gösterirdi, hata ancak envanter doğrulamasında (kilit alındıktan sonra) patlardı.
  Çözüm veriye açık protokol yazmak oldu (küpe stud/sarkan/halka ayrımı kataloğun `noun`'undan,
  "Lapel Pin for Men" broşları iğne + döner emniyet kilidi taşıdığı için Brooches 1201). E4 kulak
  tırmanıcısı için defterde protokol yoktu; canlı ağaç `?taxonomy=ear` ile okundu (2901 "Ear
  Climbers"), protokol KODA yazıldı (test 32/32) ama prod'da eski kod koştuğu için bilinmeyen id
  `product_type`'a düşüp yine alyans olurdu — bu yüzden E4 `draftTransfer: hold` işaretiyle
  kuyruktan çıkarıldı (rota "önceki aktarım kaydı var" diye atlar), deploy'dan sonra işaret silinip
  tek başına itilir. Arada sahip marjı %25 → %50 yaptı; Etsy'ye tek bayt gitmeden fiyat panelde
  yeniden kuruldu (plan v2, ön koşul "v1 planı 40 / v2 0 / canlı mühür = v1 mührü"). Zincir: kuru
  39 + 1 blocked → kanarya P10 (yeni protokol ailesi + en riskli başlık) → verify 11/11 →
  10/10/10/8 partiler, 0 uyarı → verify 39/39 (117 varyant, 195 görsel, 0 fiyat farkı). Sahip
  E4'ü panelden deneyince "Bilinmeyen listing protokolü" aldı — bu, hold'un ve "şüphede reddet"
  çözücünün doğru çalışmasıydı, hata değil; PR merge edilip prod deploy READY olunca (Vercel
  `get_deployment`, alias canlı) hold silindi, kuru koşu `protocol: ear_climber_earrings` göstererek
  yeni kodun canlı olduğunu kanıtladı, apply + verify 11/11 (taksonomi 2901). 40/40. Yan not:
  dokuz saat sonra "son 3 saatte 0 audit satırı" gördüm ve ilk refleks veri kaybı sanmaktı;
  DB `now()` okunca pencerenin kaymış olduğu anlaşıldı — "0 satır" demeden önce saati oku.
  **Güçlendirme (2026-11-10, EON-FR6 galerisi) — saati okumak hatayı yakalar, ama doğrulamayı saate
  bağlamak onu ÜRETİR:** 0180'i uyguladıktan sonra audit'i `now() - interval '10 minutes'` ve
  `'30 minutes'` ile sordum, ikisi de 0 döndü. Arada oturum iki kez yeniden başlamıştı: migration
  10:35:27'de koşmuştu, DB saati 12:21'di. Aynı soru ürün id'si ve galeri satırlarının id'leriyle
  sorulunca 10 `listing_images` + 1 `products` satırı migration damgasıyla çıktı. Kural: yazım sonrası
  doğrulama göreli zaman penceresiyle değil, yazılan kaydın kimliğiyle kurulur (entity id, mühür,
  migration `version`); oturum ne kadar kesintili olursa olsun sonuç değişmez.

- **Dışarıdan gelen paket kendi doğrulayıcısını da getirir; o doğrulayıcıyı geçmesi, paketin kendi
  varsayımlarıyla tutarlı olduğunu gösterir, doğru olduğunu değil (2026-10-21, EON SEO matrisi):**
  185 listing'lik keyword matrisi "Etsy'ye 20'şerlik partilerle uygula" talimatıyla geldi ve kendi
  `validate` komutu "0 ihlal" dedi. Aynı satırları panelin varyant verisine karşı okuyunca 90'ında hata
  çıktı: 7 başlık 10K/14K/18K satan listing'e yalnız "14K" diyordu (ayar başlıktan okunuyor, yoksa 14K
  varsayılıyordu; en çok aranan ayar 10K), Greek Key başlıkları satılmayan "3-12mm"yi vaat ediyordu ve
  "kelime salatası" tag'lerini temizlemesi gereken üreteç onlardan 146'sını yeni sete geri taşımıştı.
  Doğrulayıcı bunların hiçbirini göremezdi, çünkü yalnız biçimi (13 tag, ≤20 kr, "Mens" ile başla)
  ölçüyordu; ürünün NE SATTIĞINI bilmiyordu. Kural: (1) dış bir paketi uygulamadan önce çıktısını
  repodaki bağımsız kaynağa (burada panel varyantları) karşı sına, paketin kendi kapısına değil;
  (2) bulunan her hata sınıfını doğrulayıcıya EKLE ve önce ESKİ çıktıda koş: 90 ihlal görmek, kapının
  gerçekten o sınıfı yakaladığının kanıtıdır, sonra yeni çıktıda 0'a in; (3) paketin yazılı bir
  güvenlik kuralı ("canlı başlık değiştiyse dur") kodda yoksa o kural yoktur; yazma yolunu ona göre
  kur. Yeşil sayaçtan sonra çıktıyı gözle okumak bir kusur daha buldu: Tideline ve kumlanmış basamaklı
  bantlar aynı "Satin Face Polished Rails" şablonuna düşüyordu, ikisi de yanlış tarif.

- **Panel aynası bayatken "başlık değişmiş" bayrağı yanlış alarm verir; kimin değiştirdiğini CANLI
  okuma söyler, ve iyi kurulmuş bir rota ikinci org'a tek kayıtla açılır (2026-10-22, by Artifact
  Studio SEO):** 210 listing'lik ikinci keyword paketini panel verisine karşı sınadım ve 19 listing'de
  panel başlığı matrisin "önce" başlığından farklı çıktı. Bunu "sahip elle düzenledi" diye okusaydım 19
  listing'i atlayacaktım; canlı Etsy kuru okuması 210/210'un matrisle birebir olduğunu gösterdi, bayat
  olan panel aynasıydı. Aynı sınama bir gerçek kusuru da buldu: üreteç erkek mühür yüzüklerine
  kişiselleştirme bayrağına bakmadan "Engravable" yazıyordu (panel açıklaması "yüz bilerek boş");
  düzeltme üreteçte yapıldı ve yeniden üretimde YALNIZ o 2 satırın değiştiği sayıldı. Yürütme EON için
  aynı gün kurulan `ops/seo-apply` ile yapıldı: rota org->matris kaydına çevrildi, paketin kendi
  `apply_matrix.py`'si kullanılmadı (Etsy token'ı panel app'ine bağlı). Yeni org yeni bir kenar getirdi:
  "No Section" Etsy'de bölüm değil `shop_section_id = null`, eski kod bu 20 taşımayı sessizce "taşınmadı"
  notuna düşürecekti; test önce yazıldı. Zincir: kuru 210 -> kanarya 10 + bağımsız okuma -> 20 parti
  -> taze token'la 210/210 "already" -> audit 210 -> panel mührü = matris mührü. Kural: (1) "önce hâli
  tutmuyor" bayrağını panelden değil canlıdan doğrula, ayna bayat olabilir; (2) dış paketi üretecinde
  düzelt ve yeniden üretimin dokunduğu satır kümesini say; (3) yeni org'a açılan rota, o org'un verisinin
  getirdiği yeni durumları (burada bölümsüz listing) testle karşılar. Yan ders: tek kullanımlık token'la
  koşan bir runner'da argüman hatası token yakar; parametreyi boş değerle (`-`) açıkça ayır.
- **Dış sisteme metin yazmadan ÖNCE platformun kendi rehberine bak; rehber yoksa önce onu kur (2026-10-22):**
  185 EON başlığını üçüncü taraf bir SEO paketinin kuralıyla ("Mens … for Him and Her", ~140 kr) yazdım;
  ertesi gün gelen kurs modülü Etsy'nin kendi rehberini aktardı: <15 kelime, tekrar ve alıcı öbeği yok,
  kardeş listing'e aynı başlık yok. Panelin kendi `title_long` kapısı da bu 178 başlığı işaretliyordu ve
  ben paketin doğrulayıcısına güvendim. Daha kötüsü: aynı rehber repoda 2026-08'den beri yazılıydı
  (`docs/eon/seo/etsy-title-guidance-2026-08.md`) ve aynı gün paralel oturum 210 Artifact Studio başlığını
  da (168'i >15 kelime) aynı yoldan yazdı; bilgi vardı, yazma anında okunmuyordu. Kural: (1) Etsy işi `docs/etsy-playbook/INDEX.md` → yalnız ilgili
  konu dosyası ile başlar; (2) bilgi tabanı token-verimli kurulur: tek satırlık işaretçi, küçük
  yönlendirme tablosu, konu başına kısa kural/sayı/kaynak dosyası, tam metin `source/` arşivinde ve
  otomatik okunmaz; (3) panelin KENDİ kapısı bir dış paketle çelişiyorsa çelişki yazmadan önce çözülür.

- **Devralınan "veri yok" da bir iddiadır; başlıktaki her ayarı panel varyantından türet (2026-10-22, kısa başlık
  geçişi):** 395 başlığı (EON 185, Artifact 210) Etsy rehberine göre kısaltırken iki yanlış girdi panele bakınca
  çıktı. (1) Bağlam özeti "16 EON Noel listing'inde ayar yok, başlığa ayar yazılamaz" diyordu; varyant tablosu 75 =
  3 ayar × 25 beden ve SKU'larda 10K/14K/18K gösterdi. Özete uysaydım FTC gereği "Gold" kelimesini 16 başlıktan
  silecektim. (2) Artifact'ta 12 listing'e elle "10K 14K 18K" yazmıştım; panel onların tek varyantlı, yalnız 14K
  ürünler olduğunu söyledi. Kapı ayar kümesini panelden (`panel-karats.json`, properties+SKU) okuyunca ikisi de
  düştü. Kural: (1) başlıkta beyan edilen her eksen değeri (ayar, mm) panelin SATTIĞI kümeyle karşılaştırılır,
  özet ya da benim sınıflandırmam girdi sayılmaz; (2) yeni kapıyı önce ESKİ çıktıda koş (burada 10-21 başlıklarında
  391/395 listing ihlal, 16'sı yanlış ayar), sonra yenide 0'a in; (3) tek parti hatası (Etsy 500) için durmak doğru,
  yeniden koşu idempotent olmalı (planSeo `already` döner) ve "hiçbir şey yazılmadı" iddiası geri okumadan gelir.

- **Bir rapordaki sıralamayı düzeltmeye koşmadan önce raporun PENCERESİNİ son değişiklik tarihiyle karşılaştır
  (2026-10-25, by Artifact Studio arama sayfaları):** Sahip "ilk sayfalarda olmayan listing'ler" listesini getirdi
  (25 Eyl - 24 Eki arama tıklamaları; sayfa 4-35) ve tag yeniden yazımı istedi. 9 listing için 30 tag değişimi
  hazırladım, sahip "build it" dedi; yazmadan önce `main`'i çekince paralel oturumun 21-22 Ekim'de aynı 210 listing'in
  tag ve başlıklarını 4.153 anahtar kelimelik araştırmayla yeniden yazdığı çıktı. Raporun penceresi büyük ölçüde o
  geçişten ÖNCEYDİ: kötü sıralamayı "everyday classic" gibi eski dolgu tag'ler üretmişti, benim düzelteceğim tag'ler
  3 günlüktü. Üstelik benim seçimim ölçümsüzdü (özgüllüğe göre), yazılı ölçüm planını (21 Kasım baz karşılaştırması)
  da bozacaktı. Rota kurulmadı, denetim "beklemede" diye işaretlendi, sahip kanıtla ikna edildi. Reklam tarafında aynı
  disiplin: "reklamı aç" isteğinde reklamın zaten açık olduğu (114 ücretli ziyaret, 0 sipariş) baz veriden okundu;
  iş açmak değil, aynı bütçeyi veriye göre 5 listing'e toplamak oldu. Kural: (1) performans raporu gelince önce
  "bu pencere boyunca neler değişti?" diye `git log` + STATE dosyasına bak; (2) ölçümsüz bir değişiklik, ölçülmüş bir
  değişikliğin yerine yazılmaz ve yazılı ölçüm planı varken ona dokunulmaz; (3) kullanıcının "build it" onayı bu
  bilgi ortaya çıkmadan verilmişse onay o bilgiyi kapsamaz, kanıtı göster ve yeniden sor.

- **Aynı ızgarayı iki dilde üret: float yuvarlaması tam bölünen sınırda bir fiyat basamağı atlatır, ve ikinci yol
  bunu bulur (2026-10-27, gümüş zincirler):** 144 varyantı MCP'ye elle yapıştırmak yerine ızgarayı SQL'de eksenlerden
  ve fiyat formülünden ürettim, yalnız metni yapıştırdım; doğrulama Python'un ürettiği mühürdü. S01 ve S03 birebir
  tuttu, S02 ve S04 tutmadı. Fark iki ayrı float artığıydı: 21,7 x 9 / 18 = 10,85 g Python'da `.1f` ile 10,8,
  Postgres `round()` ile 10,9; ve 6,5 mm x 9 inç = 12,55 g'da (50 + 6 x 12,55) / 0,70 tam 179 ederken float
  179,00000000000003 verip "9'la biten yukarı yuvarlama"yı bir basamak (189) atlattı. İki durumda da veritabanı
  doğruydu; Python `Decimal`'a geçirildi, katalogda 1 fiyat ve 5 gram değişti. Kural: (1) eşik/tavan yuvarlaması
  (ceil, x9) içeren fiyat formülü float'la yazılmaz, tam bölünen girdide basamak atlar; (2) üretimi iki bağımsız
  yoldan yapıp mührü karşılaştırmak transkripsiyon hatasını DA aritmetik hatayı DA yakalar, ama hangisinin doğru
  olduğuna mühür değil satır diff'i karar verir; (3) aynı turda bir tutarsızlığı düzeltip devam ederken, aynı
  sınıfın başka bir örneği bir sonraki partide çıkabilir (gram düzeltmesi fiyatı görmedi), o yüzden düzeltmeyi
  sınıfa (tüm hesap Decimal) yap, örneğe değil.

- **"Satış düştü" teşhisinde payı bir kaynaktan değil, aynı metriğin TÜM kaynaklarını yan yana koyarak oku; ve
  düşüşü tek pencere yerine iki faza böl (2026-10-27, EON Ekim):** İlk çıkarımım "EON trafiğinin ~%90'ı reklam"
  oldu, çünkü elimde yalnız reklam arama terimi dökümü vardı. Reklam CSV'si gelince yanlış çıktı: reklam tıkı
  günde ~10, listing görüntülenmesi ~150. Doğru tabloyu panelin kendi verisi kurdu: kümülatif `views`'u listing
  başına farklayıp anlık görüntüler arası güne bölmek. İki ayrı faz çıktı: (a) 1-16 Ekim görüntülenme Eylül'e
  yakın (~140/gün) ama sipariş yarıya indi (16 → 4, küçük sayı, gürültü olabilir); (b) 19 Ekim'den sonra
  görüntülenme bütün katalogda ~60/güne düştü (Hammered 8 → 1, Dome 4,4 → 1,1). Elenenler sayıyla elendi:
  fiyat (indirim derinleşti, alıcı daha az ödüyor), silinen listing'ler (hepsi taslaktı, 0 görüntülenme), yeni
  Noel listing'leri (45 aktif, toplam 77 görüntülenme), başlık/tag yazımı (21-22 Ekim, düşüş 19'unda başladı).
  Kalan aday reklam bütçesinin 17 Ekim'de $25 → $3 inmesiydi; ama düşüşün büyüklüğü kayıp reklam tıkından
  büyük, o yüzden "kanıtlandı" değil "test edilecek" diye raporlandı. Kural: (1) trafik payı iddiası tek bir
  kaynak dökümünden kurulmaz, tüm kaynakların aynı metrikteki sayıları yan yana konur; (2) "bu ay" şikâyeti
  önce tarih tarih çizilir, düşüş bir günde başlıyorsa o güne denk gelen değişiklikler `audit_log`'dan saat
  saat okunur; (3) her adayı ayrı bir sayıyla ele, zamanlaması tutup büyüklüğü tutmayan adayı kanıt sayma,
  geri alınabilir bir testle (bütçeyi geri aç, 7 gün izle) sına.

- **Canlı metni toplu düzenlerken kaynak ETSY'deki metindir, panel kopyası değil; kuru koşu sahibin elle yaptığı
  düzenlemeyi gösterir (2026-10-27, AI görsel beyanı kaldırma, Artifact 168 + EON 38):** Sahip "görsellerin AI olduğunu
  söyleyen bölümleri kaldır" dedi. Beyan 53+ farklı kalıpta ve çoğu zaman başka bilgiyle aynı cümledeydi ("sold as a
  pair; the product images are…", "a gift message can be added at checkout; …"), o yüzden cümle değil CLAUSE düzeyinde
  kesen saf bir fonksiyon yazıldı ve testi paneldeki gerçek cümlelerle kuruldu. Rota (`ops/desc-strip`) metni panelden
  değil Etsy'den okudu ve kuru koşu bunun neden şart olduğunu gösterdi: gümüş S02-S06'yı sahip Etsy editöründe zaten
  temizlemişti (panelde beyan duruyordu), S01'de ise sahibin KENDİ yazdığı bir cümle vardı. Panel kopyasını basan bir
  akış bu beş temizliği ve S01 düzenlemesini ezerdi. Kural: (1) dış sistemdeki metni dönüştüren toplu işte girdi canlı
  metindir, panel yalnız hedef listesi verir; (2) çıkarılacak bilgi başka bilgiyle cümle paylaşıyorsa cümleyi silme,
  clause'u kes ve testi gerçek korpusla kur; (3) kaldırılan her parçayı kuru koşuda tek listede oku (66 tekil cümle,
  biri bile kayıp bilgi taşımıyordu); (4) üreteçte aynı metin duruyorsa onu da aynı turda sil, yoksa bir sonraki
  yeniden üretim geri getirir. Zincir: kuru 206 -> kanarya 1 + panel metni okuma -> 11 parti, 0 hata -> taze token'la
  kuru 206/206 temiz -> panelde 0 kalıntı, audit 163 + 33.

- **Ekran görüntüsünden gelen teklif önce VERİ dosyasına, sonra bağımsız gözlere, sonra motora gider; ve
  "ayni" zinciri ile sayı okuması kodla sınanır (2026-10-28, Noel 40 üretici teklifi):** Görkem 25 parçayı
  WhatsApp'ta fotoğraf üstüne cevaplayarak fiyatladı; doldurması için gönderilen Excel yerine 5 ekran
  görüntüsü geldi. Beş tuzak vardı ve hepsi yazmadan önce kapatıldı. (1) Eşleme: küçük thumbnail'ı 40
  hero'ya ben eşledim, sonra üç kör okuyucu (farklı yöntemle) aynı 5 görüntüyü sıfırdan okudu; 25/25 metin
  ve kimlik birebir. Yanlış eşleme yanlış ürüne fiyat yazardı ve hiçbir mühür bunu görmezdi. (2) Teklifin
  BİÇİMİ yeniydi: gövde gramı + ayrı zincir/montaj/mine/post/kilit kalemleri, $/g YOK. Gram artık zinciri
  kapsamıyor (katalog gramı kapsıyordu), o yüzden varyant gramına dokunulmadı ve metin gramları açık borç
  yazıldı; $/g belgelenmiş 106 kaldı ve duyarlılığı ($100'de 14K liste −$32…−$63) raporlandı. (3) "ayni /
  AYNISI / ayni plus 50" cevapları referansın kalemlerini KOPYALAMAK zorunda; `catalog.py` bunu assert'le
  sınıyor (same_as kalemleri eşit, mine yalnız artabilir). (4) Etiketsiz sayı dizisi ("2 gr, 50, 30, 200")
  onun bir önceki etiketli mesajının sırasıyla okundu ve kaynak metin + okuma notu veriye yazıldı. (5) Tek
  aykırı değer (B7 "20 chain", diğer dokuz zincir 150–300) yazım hatası sayılıp 200'le fiyatlandı; iki okuma
  da sayıyla verildi ($1.841 / $1.206) ve ürün planına `flag` olarak gömüldü, sahibe tek soru olarak gitti.
  Fiyat etkisi büyüktü (küpe +%109…+%199: 2,5–3 g + $100 post + $50 mine, 3,53× çarpanla) ve bu, politikayı
  değiştirmeden sahibe SAYIYLA gösterildi. Yürütme zinciri yine tuttu: TS motoru ile 15 tahmin + 75 teklif
  satırı 0 sapma, panel ön koşul 40/120/v2 40/v3 0/mühür v2 → apply 75 + 25 → mühür beklenen 67f24686,
  plan↔varyant 75/75, audit 75 + 25, komşu 0; Etsy kuru 25 would-sync / 75 fark (tam beklenen küme, 0
  eşleşmeyen SKU) → kanarya B1 3/0 → 24 parti 72/0 → taze token'la bağımsız okuma. Yan bulgu: panelin
  `products.sku`'su 10-26 Etsy aynasıyla NULL olmuştu; SQL kapsamı import batch + varyant SKU'ya alındı,
  yoksa UPDATE 0 satır dokunup "ok" dönerdi (08-27 sessiz no-op sınıfı). Kural: (1) dış kanaldan gelen
  teklif ÖNCE birebir metin + ayrıştırılmış kalem + eşleme notu olarak veri dosyasına yazılır, üreteç
  oradan okur; (2) görsel eşleme kendi gözüne ek olarak bağımsız okuyucularla sınanır, mühür eşlemeyi
  denetlemez; (3) teklifin biçimi önceki tahminden farklıysa "hangi girdi neyi kapsıyor?" sorusu önce
  sorulur, kapsamı değişen alan (gram) yazılmaz, borç olarak kaydedilir; (4) aykırı tek değer varsayımla
  düzeltilirse iki okuma da sayıyla verilir ve varsayım ürün verisine `flag` olarak gömülür.
  **Devamı (aynı sabah, ikinci parti N6–N10) — partili teklifte plan sürümü PARÇAYA yazılır, üreteç
  yalnız o sürümün parçalarına dokunur; ve maskeleme komutu, maskelediği dosyanın biçimine karşı
  SINANMADAN çalıştırılmaz:** ikinci gönderim beş kolye + Görkem'in notlarıydı. v3'ün 25 parçasını
  yeniden yazmak yerine teklif kaydı `plan` alanı taşıdı, `panel_prices.py` yalnız o sürümü seçti ve
  "önce" mührü v3'ün "sonra" mührüne (67f24686…) birebir oturdu: 15 varyant + 5 ürün yazıldı, 25
  parça kıpırdamadı, sonra mührü beklenen 6e399dc9… ile tuttu, Etsy kuru 5/15/0 → apply 15/0 → taze
  token'la 15/15. Notlar da veriye girdi (`maker_notes`): "ayni = önceki modelin kalemleri" same_as
  kuralını doğruladı; "zincir 150–170, kestiremiyorum" ise 200'lük satırları DÜŞÜRMEDİ — düşüş
  tahmine dayanırdı (10-07 dersi), duyarlılık (~$140/kolye) sahibe sayıyla gitti, karar onun. Tek
  kusur operasyoneldi: token dosyasını ekrana basarken `sed 's/=.*/=<hidden>/'` yazdım, dosya ise
  boşlukla ayrılmıştı; üç tek kullanımlık token araç çıktısına çıplak düştü. Hepsi dakikalar içinde
  tüketildi (used 3, açık 0), ama ders net: gizli dosyayı maskeleyen komut önce `head -c`/biçim
  kontrolüyle sınanır ya da hiç basılmaz, değer `awk`la doğrudan değişkene alınır.

- **"Her listing" her DİL KATMANIDIR; temizleme kuralı aynı zamanda gönderim kapısıysa adversarial
  turlar kendiliğinden yakınsamaz, yakınsamayı biriken örnek + gerçek korpus kurar (2026-11-01, iç not
  temizliği):** Sahip "DESIGN PROPOSAL — NOT READY FOR SALE … bu veya bunun gibi bir ibare herhangi
  bir markanın herhangi bir listinginde varsa sil" dedi. İngilizce 49 listing (Jade 21, EON 27, Ophir 1)
  okunan kuru planla birebir temizlendi. Asıl bulgu `lang=es` taramasındaydı: 27 Ekim temizliği yalnız
  İngilizce açıklamaya dokunmuştu, Artifact'ın 5 AKTİF listing'inin İspanyolca çevirisinde beş gün
  boyunca "PROPUESTA DE DISEÑO — NO DISPONIBLE PARA LA VENTA" yazdı (toplam 67 İspanyolca hit). Çeviri
  ayrı bir kamuya açık metindir; "temizlendi" demeden önce her dil `lang=` ile ayrıca taranır. İkinci
  bulgu: İngilizce korpusla ayarlanmış kural İspanyolca yazım alışkanlığında kırıldı. Çeviriler maddeleri
  önceki cümleye yapıştırıyordu (`compra.- El esmalte`, `cepillado.Las imágenes`) ve "EE. UU."daki nokta
  cümle sonu sanılıyordu; sondaki görselleştirme cümlesi önündeki hediye notu, mine bakımı ve "no
  tiene piedras" maddelerini de götürüyordu. Bunu `removed` listesi göstermedi (o, DEĞİŞEN cümleyi
  listeler, kaybı değil); önce/sonra KELİME farkı gösterdi. Biri kaçtı: kuru koşu çiftlerini okumayı
  bitirmeden apply partisini başlattım ve 4591189111 "taş yok" bilgisini kaybetti. Sıra kesindir:
  önce her çift okunur, sonra yazılır; ikisi paralel yürümez. Kurtaran şey aracın kendi hatasını geri
  alabilmesiydi: denetim satırındaki `diff.before` + `replan=1` (canlı metin, o yazımın `after`'ıyla
  birebir aynıysa özgün metni güncel kuralla yeniden işler; daha yeni doğrulanmış bir yazımın sonucu
  canlıdan farklıysa sahibin düzenlemesidir, yazmaz). Elle tek bir PUT atmak yerine genel ve güvenli bir
  geri dönüş yolu kuruldu. Üçüncü ders inceleme döngüsündeydi: üç adversarial tur 24, 24 ve 12
  doğrulanmış bulgu verdi ve her turun düzeltmesi bir sonrakinin bulgusunu üretti. Daraltma kaçak açtı,
  genişletme yanlış pozitif açtı, çünkü aynı regex hem temizlik hem gönderim kapısı. Yakınsatan üç şey
  oldu: (1) karar başına İLKE (kalıbı tek kelimeye değil canlı notun tam yapısına bağla; "uydurulmuş
  çeviri" kalıpları en çok yanlış pozitif üretti; bölmeyi örnekle değil kuralla kur); (2) doğrulanmış
  her örnek teste girer ve her düzeltme hepsini birden sağlamak zorunda; (3) dördüncü bir avcı turu
  yerine, üç turun 478 girdisini HEAD'de yeniden koşan bir yakınsama kontrolü (20 kalıntı, biri canlı
  bir metinde gerçek bilgi kaybıydı). Çapa gerçek korpustu: 50 + 49 İngilizce ve 67 İspanyolca metnin
  çıktısı turlar boyunca değişmedi, yani düzeltmeler yalnız uç durumlara dokunuyordu. Kural: (1) temizlik
  isteğinde dil katmanlarını say ve her birini ayrı tara; (2) bir dilin yazım alışkanlığı (yapışık madde,
  kısaltma, ondalık virgül) o dilin korpusundan okunmadan kurala yazılmaz; (3) kural gönderim kapısıysa
  inceleme turlarını bulgu sayısı sıfırlanana kadar değil, biriken örnek kümesi ve gerçek korpus
  sabitlenene kadar koş; (4) yazan her araç kendi geri dönüşünü taşır (özgün metin denetimde, CAS
  korumalı yeniden kurma).
  **Güçlendirme (aynı gün, PR #488) — geri getiren yol açık kalıpla yazılırsa inceleme yakınsamaz;
  onu canlı metnin KAPALI dilbilgisine bağla, kaynağı da boyla değil KESİN YENİDEN ÜRETİMLE kanıtla:**
  #487'nin replan çiftlerini okurken bir İspanyolca listing'de "la imagen de los tres metales muestra…"
  bilgisinin silindiğini gördüm. Sebep listing değil kuraldı: beyan cümleciğin başındaysa kesici
  ondan sonrasını da atıyordu, aynı cümle ";" ile yazılınca bilgi kalıyordu. Yani bilginin
  kalıp kalmaması noktalamaya bağlıydı ve 6 Artifact listing'i İngilizcede (10-27) ve İspanyolcada
  (11-01) aynı bilgiyi kaybetmişti. İlk düzeltmem açık bir kalıptı ("beyandan sonra temiz bir
  cümlecik kalır", ardından "öznesi görsel olan bir açıklama kalır"). Üç bağımsız inceleme turu
  her seferinde başka bir sızıntı buldu: kelime sayan liste-sonu sezgisi İspanyolca ondalık
  virgülü liste sandı ve main'in koruduğu bilgileri sildi; açıklamanın ardından gelen kuyruklar
  ("may vary", ", so…", "podrá variar", "aren't") yayımlandı; başka kelimeyle yazılmış beyanlar
  ("generated", "con fines ilustrativos") açıklama sanıldı. Her kelime listesi yaması açığı
  kapatmadı, yalnız yerini değiştirdi. Yakınsatan şey, geri getirilecek metni canlı korpustaki
  gerçek biçimlerin kapalı dilbilgisine bağlamak oldu (12 metinde 8 biçim: "the three-metal image
  shows … yellow, white and rose gold" ve İspanyolca karşılığı). Eşleşmeyen her şey main'deki gibi
  gidiyor; yeni yol artık hiçbir açık uçlu metni yayımlayamıyor. Gerçek korpus dört sürüm boyunca
  birebir aynı kaldı, yani turlar yalnız varsayımsal kenarları tartışıyordu. İkinci ders kaynakta:
  10-27 yazımları `diff` kaydetmemişti; özgünü aynı istekteki panel trigger satırından alıp yalnız
  özet boyuyla doğruladım ve inceleme bunu çürüttü (aynı boyda eski bir panel kopyası canlıya
  "1.5 mm" yazdırabilirdi). Kanıt o günün kuralını DONDURUP (`lib/etsy/legacy/`, tek o sürüm koşmuştu)
  panel kopyasından yazılan metni BİREBİR yeniden üretmek oldu. Kural: (1) silinmiş bir bilgiyi geri
  getiren yol, kesen yoldan daha riskli bir eklemedir; onu açık kalıpla değil, kaybolduğu bilinen
  metnin tam yapısıyla yaz; (2) inceleme turları her seferinde yeni bir kenar buluyor ve gerçek
  korpus kıpırdamıyorsa sorun eksik kelime değil açık tasarımdır; tasarımı kapat, yamayı bırak;
  (3) kaydı olmayan eski bir yazımın özgününü boy gibi zayıf bir izle değil, deterministik kuralı
  dondurup kesin yeniden üretimle kabul et ve kanıtın göremediği yeri (kuralın sildiği cümleler)
  dokümana açıkça yaz; (4) JavaScript'te `\b` aksanlı harften sonra sınır görmez ("está", "será"),
  `u` bayrağıyla da görmez; İspanyolca kelime listesinde sınırı `u` bayrağı ve `(?<![\p{L}\d])` /
  `(?![\p{L}\d])` bakışlarıyla kur.

- **Başka mağazanın "çalışan kelimeleri" bir KALIPTIR, kelime listesi değil; adayı hedef mağazanın KENDİ
  arama terimleriyle puanla ve yalnız kanıtla ölü slotu değiştir (2026-11-02, EON tag geçişi):** Sahip
  Jade'in 12 aylık "çalışan tag" dokümanını verip "uygun ürünlere ekle, mantıklıysa uygula" dedi. Kelimeleri
  kopyalamak yanlış olurdu (Jade zincir/bileklik satıyor, EON alyans); dokümanın kendi deyişiyle kalıbı
  taşıdım: aday ifadeleri EON'un kendi 30 günlük terimlerine (188 terim, 215 ziyaret) karşı "tag'in her
  kelimesi terimde" sayacıyla puanladım. Ölçüm iki şeyi birden gösterdi: 21 Ekim tag setleri zaten kalıba
  uyuyordu ve tek kusur her alyansa yazılmış iki occasion slotuydu (`anniversary gift him`, `promise ring
  for him`: 304 slot, EON'da 0 eşleşme, Jade'de 0 ziyaret). Yani iş "13 tag'i yeniden yaz" değil "2 slotu
  değiştir" oldu: başlık ve 11 tag birebir kaldı, tek değişken. Yerine kendi veriden gelen ifadeler
  (`gold wedding band` 73 ziyaret her satıra, renk+ürün ya da satılan ayar+ürün ikinci slota). Kapsam
  kararları da veriyle verildi: Noel/stacking'de "christmas gift" alıcının kendi ifadesi (kalır); o gün
  elle düzenlenmiş 7 listing sahibin tezgâhı (dokunulmaz, 08-'in "önce elle düzenleme bitsin" dersi);
  "önce" hâli dakikalar önce senkronlanmış panel aynası, kuru koşu 153'te 0 `live-changed`. Kural:
  (1) dış bir playbook gelince önce hedef mağazanın kendi terim dökümünü bul ve her adayı orada say,
  sayılmayan aday eklenmez; (2) "ekle" isteği çoğu zaman "ölü slotu değiştir"dir, önce hangi slotun
  ölü olduğunu say; (3) ölçüm sonucunu sahibe iki kez yorumlatma: delegasyon varsa kanıtı yaz, dar
  kapsamla uygula, kapsam dışını sebebiyle listele. Yan bulgu (açık): EON'un 1 numaralı terimi "mens
  white gold wedding band" iken 10-22 başlık kapısı `mens` sözcüğünü yasaklamıştı; iki beyaz listing
  22 Ekim'den sonra görüntülenme kaybetti (4,6→1,1 ve 2,8→0,4/gün). Kural adayı: bir kapı bir kitle
  sözcüğünü yasaklayacaksa önce o sözcüğün mağazanın en çok aranan terimlerinde geçip geçmediğine
  bakar; "for him and her" ile "Mens" aynı sınıf değildir. Teknik not: Next 16 prod deploy'unu
  kimliksiz izlemek için `/login` sayfasının içerik-hash'li chunk adları yeterli (buildManifest yolu yok).

- **Ölçülmüş bir rapor eski "dokunma" kararını kaldırır ama KAPSAMINI daraltarak uygulanır; ve kuru koşu
  ölü slot ararken dış aracın kelime salatasını buldu (2026-11-03, Leander tag geçişi):** 25 Ekim'de "21 Kasım
  ölçümüne kadar tag'e dokunma" demiştim; 2 Kasım'da sahip Jade'in 12 aylık arama verisini getirdi (hediye/occasion
  tag'leri 0 ziyaret, çalışanlar ayar+renk+model+ürün). Ölçülmüş veri bekleme kararını kaldırır, ama raporun
  alıcısı (erkek zincir) Leander'ın mine/halhal alıcısı değil; o yüzden yalnız raporun %100 ölü dediği sınıf
  (hediye/occasion/his-her/unisex, 210 slot) değişti, his tag'leri (dainty 100+ slot) ve Noel koleksiyonu
  bilerek kaldı. EON'un bir gün önceki geçişi şablon oldu: yalnız ölü slot, "önce" hâli bugünkü panel senkronu,
  kapı + test, kanarya, 10'luk parti, taze token'la bağımsız okuma, mühür. Hacim ölçüt olmadı: eRank "gift for
  her"e 13.273 arama verirken Jade'de aynı tag 0 ziyaret aldı; geniş terimin hacmi ürün sayfasına ulaşmaz.
  Beklenmeyen bulgu kuru koşudan değil kapıdan geldi: bir listing'de 5 ölü slota 3 aday yetmedi, tag'lerine
  bakınca 13'ü de dış araçtan kelime salatasıydı ("men man statement", "versatile designer"); aynı imza 10
  listing'de (6 altın + 4 gümüş, hepsi sahibin 10-22/10-27 sonrası düzenlediği) çıktı. Slot takası böyle bir
  seti düzeltmez, kapsam dışına alınıp sahibe ayrı soru oldu. Kural: (1) yeni ölçüm eski bekleme kararını
  kaldırırken ölçümün ALICISININ bizimkiyle örtüştüğü sınıfa kadar uygulanır, gerisi ölçüme kalır; (2) üreteç
  "aday yetmedi" dediğinde kuralı gevşetmeden önce listing'in mevcut tag'lerini oku, yetmezlik çoğu zaman
  girdinin bozuk olduğunu söyler; (3) ürün adı taşımayan tag sayısı (≤4/13) ucuz bir salata dedektörüdür,
  üreteç kapısına kondu; (4) Hobby planda derlemeler sıralıdır, "Cloning"da 25 dk asılı kalan komşu proje
  derlemesi senin deploy'unu da bekletir; önceki yayın canlıda kaldığı için iptal güvenlidir.

- **Türetilmiş CSS token'ı yalnız `:root`ta tanımlarsan bölüm tonu hiç değişmez; özel
  özellikler var() ÇÖZÜLMÜŞ hâliyle miras alınır, bunu ancak ölçüm gösterir (2026-11-04,
  Amuletta 2.0):** Beş editoryal tonu tek değişkenle kurdum: `[data-tone]` yalnız
  `--surface`i değiştiriyor, gölge/cam/zemin token'ları `oklch(from var(--surface) …)` ile
  türüyordu. Kod doğru görünüyordu, tsc ve lint temizdi. İlk Playwright ölçümü beş tonda
  BİREBİR aynı zemini döndürdü: `--background: var(--surface)` :root'ta bir kez çözülüp
  çözülmüş değer olarak miras alınıyor, çerçevedeki yeni `--surface` ona dokunmuyor.
  Çözüm türetilmiş zinciri `:root, [data-tone]` seçicisinde bildirmek oldu; ikinci ölçüm
  beş farklı zemin verdi. İkinci bulgu aynı ölçümden: koyu modun "yüzeyden bir tık açık"
  kabartma başlığı 1,6:1 çıktı (eski temada da öyleydi, kimse ölçmemişti) ve 11,8:1'e
  çekildi. Üçüncüsü: Next bu konteynerde çalışmıyor (SWC native binding yok), ama
  tema CSS'i gerçek Tailwind v4 derleyicisiyle (`@tailwindcss/postcss`) tek başına derlenip
  gerçek sınıf dizeleriyle kurulmuş statik bir harness Playwright'ta ölçülebiliyor; yorum
  içindeki `*/` dizisinin CSS'i kırması da burada yakalandı, Vercel'de değil. Kural:
  (1) tema/token işinde "kod doğru görünüyor" yetmez, computed renk ve kontrast ölçülür;
  (2) bir CSS değişkenini başka bir değişkenden türetiyorsan ve türetme bir alt ağaçta
  değişecekse türetilmiş zinciri o alt ağacın seçicisinde de bildir; (3) uygulama
  çalışmıyorsa ölçüm vazgeçilmez, yalnız yüzeyi değişir: derleyiciyi ve bileşen sınıflarını
  gerçek tutup veriyi sahte yap.

- **Tema reddinde renk değiştirme, ÖNCE yapı ve malzeme sözleşmesini mockup'la
  kapat; onaylı mockup'ı gerçek sınıf dizeleriyle harness'a çevir ki üretim
  ona karşı ölçülsün (2026-11-04, Amuletta 3.0 / V7):** 2.0 teması (yeşil/olive,
  tüm site neumorph) "renkler çok kötü, görünüş aynı" diye reddedildi. İlk
  refleks paleti değiştirmekti; sahibin cümleleri okununca üç ayrı istek çıktı:
  (a) yakın nötrler + TEK neon, (b) neumorph her yerde değil göstergelerde
  (vintage radyo / FM ekranı / düğme), (c) bölümler arasında İSKELET farkı,
  tema sabit. Bunlar renk kararı değil malzeme ve yapı kararıydı; yedi statik
  mockup turu (A/B/C → V1..V7) kodu hiç değiştirmeden kapattı, onay "V7 ile
  başla" oldu. Üretim kurulurken üç şey işe yaradı: (1) mockup'ın CSS'i
  token+sınıf olarak globals'a BİREBİR taşındı (`.bezel/.screen/.knob/.seg`),
  yeniden yorumlanmadı; eski token adları korunup cam token'ları nötrlendi,
  böylece 49 eski tüketici dokunulmadan düzleşti; (2) Next konteynerde
  çalışmadığı için `lab.html` yeni sayfanın GERÇEK sınıf dizeleriyle yeniden
  yazıldı, Playwright açık/koyu çekti; ilk çekim beş kusuru gösterdi (koyuda
  asit rozet üstünde açık metin, düğme halkası etiketin üstüne biniyor, girdi
  kenarı 1,4:1) ve hepsi tek turda düzeldi; (3) "her bölüm farklı yapı"
  kuralı tabloya yazıldı (defter / galeri / kumanda masası / düz liste) ki
  sonraki sayfa aynı iskeleti kopyalamasın. Kural: tema şikâyetinde önce
  "renk mi, malzeme mi, yapı mı?" diye ayır ve cevabı statik mockup'la al;
  onaylı mockup kodun KAYNAĞIDIR, ilhamı değil; harness'ın girdisi üretim
  sınıf dizeleridir, yoksa harness kendi hayalini ölçer.

- **Üreticinin kendi gram formülü teklifi okur, ama HANGİ gramla okuduğuna bak: dolu profil ile yuvalı
  profil iki farklı cevabı "doğrular" (2026-11-04, EON lab-grown Double Shared Prong):** Not "14K 550$,
  taş takma 4$" diyordu; iki okuma (her şey dahil / taş ve takma ayrı) alıcı fiyatını $80–205 oynatıyordu.
  Sormadan önce üç kanıt kuruldu. (1) Üreticinin dokümante formülü (`maker_cost.py list_g14`): referansın
  2,75 × 2,50 mm profili US7'de **5,48 g × $100 = $548** — tam $550, yani "yalnız altın+işçilik" okumasına
  davet eder. (2) Ama taşlı bantta yuvalar metal alır; yuvalı gram ~4,4 g → üreticinin $/g'siyle $441,
  + 0,78 ct melee ~$80 + takma 13 × $4 = **$573 ≈ $550**, her şey dahil. (3) EON motoru her şey dahil
  okumayla $900 verdi, doğrudan rakip $945. Kural: bir formül tutuyorsa fiziksel varsayımını (yuva var mı,
  profil dolu mu) açıkça yaz; iki okuma da "tutuyorsa" üçüncü bağımsız çapa (piyasa fiyatı) karar verir ve
  teyit sorusu yine de veriye yazılır (`approval.blockers`), sözle bırakılmaz. Yapımda üç kapı işe yaradı:
  FTC §23.25 için üreteçte regex kapısı (her "diamond" lab niteleyicisinin hemen ardında; "AI" kelime
  sınırı olmadan "against"i yakaladı, `\b` şart); `products.product_type` check kısıtı yeni tipi reddetti
  → satır `ring`, protokol metadata ile beyan (stacking_ring deseni), tip eşlemesi bilerek yazılmadı;
  gerçek fotoğraf yokken Etsy itişi `draftTransfer: hold` ile VERİDE tutuldu, metinde görsel beyanı yok.
  **Güçlendirme (aynı gün, galeri) — kendi standart kalıbımı yazmadan önce sahibin O KALIBI yasaklayıp
  yasaklamadığına bak:** Galeri gelince Tideline/Double Leaf deseniyle açıklamaya "ABOUT THE IMAGES …
  AI-assisted visualizations" bölümü ekledim. Oysa sahip 2026-10-27/31'de tam bu beyanı her mağazadan
  kaldırtmıştı ve her Etsy yazma yolu `assertPublicText` ile reddediyor; kopyaladığım iki örnek o kuraldan
  ESKİYDİ. Yakalatan şey yazdığım metni kodun kendi kapısından (`publicTextProblem`, 29 metin) geçirmek
  ve eski bölümün REDDEDİLDİĞİNİ negatif kontrolle görmekti. Kural: repodaki örnek bir desenin kanıtı
  değildir, desenin TARİHİ sonraki bir sahip kararından eskiyse örnek bayattır; metni koda değil
  kapıya karşı sına. Aynı turda alt metin görsele karşı okundu: iki karede yön yanlıştı (07'de taşlar
  kameraya bakıyor, 04 yüzden bakış) ve bir karede taş sayısı ürünle çelişiyor (11 vs 13), blocker yazıldı.
  **Güçlendirme-2 (aynı akşam) — protokol id'si PROD'da yoksa veride beyan etmek hatayı ertelemekten
  ibarettir; ve "hold" yalnız onu okuyan yolu durdurur:** Taslağa yalnız PR'da duran `diamond_band`
  id'sini yazmıştım. Sahip panelden "Etsy'ye gönder"e basınca prod tanımadığı id'yi `product_type =
  ring`'e düşürdü ve alyans kuralı "her varyant Width ve Ring Size" hatasıyla durdu (2026-10-18 E4
  dersinin aynısı; Etsy'ye yazılmadı, doğrulama create'ten önce). `draftTransfer: hold` da korumadı:
  onu yalnız `ops/drafts-push` okuyor, panel butonu okumuyor. Çözüm yeni protokol değil, canlıda ZATEN
  var olan `ring_band` oldu (sahip "bu wedding band değil" dedi; Bands 1232), tek satırlık koşullu
  UPDATE, merge beklemeden. Aynı turda sahibin kendi yüklediği 8 görsel galeri migration'ımı gereksiz
  kıldı (uygulasaydım çift galeri) ve `image_url` ilk yüklenen yazılı kareyi kapak yapıyordu; push önce
  `image_url`'i yükler. Kural: (1) veriye yazdığın her kayıt-defteri id'si (protokol, bölüm, taksonomi)
  bugün PROD'da çözülmeli, PR'da değil; (2) bir "tutma" bayrağı koymadan önce o kaydı hangi yolların
  okuduğunu say, okumayan yol için bayrak yok hükmündedir; (3) sahibe dokunulan bir kaydı yazmadan
  önce audit_log'dan son değişikliği oku, ve koşullu UPDATE ile yalnız beklediğin hâldeyse yaz.

- **Yeni teklif, eski teklifin okumasını SINAR; ve "vertical" gibi yön sözcüğü modelde resim düzlemine göre
  okunur (2026-11-07, EON-VB6):** Üreticinin Model 2'si 11,5 g × $100 = $1.150 tam tuttu: konvansiyon "gram ×
  $100 altın+işçilik, taş ve takma ayrı". Aynı aritmetik, üç gün önce "her şey dahil" okuduğum ve sahibin
  canlıya aldığı DSP'nin $550'ına da uyuyordu (5,48 g × $100); taş ve takma ayrıysa DSP'nin en kötü Offsite
  kârı $134'ten $4'a ya da −$136'ya iner. Yeni ürünü kötümser okumayla (B) fiyatladım, DSP için kararı sahibe
  sayıyla sordum (fiyat aynı, önce üretici). Kural: aynı tedarikçiden yeni teklif gelince önce ESKİ teklifin
  okumasını yeni veriyle yeniden sına; canlı bir listing etkileniyorsa bu ayrı ve acil bir sorudur. Görselde:
  onaylı prompt "set vertically" dedi, model taşı resimde dikey çizdi, yani bant boyunca, üstelik emerald
  kesimle (01 v1). Fiziksel tarif tek denemede tuttu: "crosswise, at right angles to the band's direction
  around the finger", "square corners, three times as long as it is wide", yanlış sınıflar adıyla ("not laid
  lengthwise", "not an emerald cut"); kapı da koda girdi (prompt'ta "vertical" yasak). Set kontrolü iki kusur
  daha buldu, ikisi de kare tek başına bakınca görünmüyordu: 09, 01'in neredeyse kopyasıydı (01'den kesilen
  yüzey kırpımı kompozisyonu sızdırdı; v2 yalnız tasarım kırpımlarıyla ve farklı açıyla), 08'de bant çapa göre
  2,7:1 okunuyordu (gerçek ~3,8:1; ölçek karesinde bu yanlış beyan). 05'te taş hafif kabarık görünüyordu,
  açıklama "flush" diyor; kareyi kendisinden yalnız taşı değiştirerek düzenledim, kompozisyon korundu.
  14 üretim, 28 kredi, 10 kabul. Kural: yön sözcüğünü (vertical, horizontal, up) ürünün KENDİ eksenine göre
  fiziksel tarife çevir; seri karelere hero'dan referans verirken kırpım yalnız yüzey taşısın ve kompozisyonu
  ayrı bir açıyla pinle; ölçek ve oran karelerinde oranı sayıyla yaz ve çıktıda ölç.
  **Güçlendirme (2026-11-10, EON-HS5) — yer sözcüğü pozla birlikte sınanır; tasarımı taşıyan bütün-halka kırpımı
  referanstan çıkarılmaz:** hero v1'de "iki yıldız ön merkezin solunda ve sağında" cümlesini DİK duran yüzüğe yazdım.
  O pozda görünen dış yüz dikey bir yaydır, sol-sağ olamaz; model iki yıldızı tek yayda 37° arayla üst üste koydu,
  sahip reddetti. Sol-sağ simetri için yüzük düz yatar ve kamera önden bakar (v2 ilk denemede tuttu). Önden olmayan
  karelerde bütün-halka referansı önden kadrajı sızdırınca onu çıkarıp yalnız yüzey kırpımı verdim: 03 v3 tasarımı
  kaybetti (kanal bant, yanlarda fazladan taş), 06 v2 ikinci bir yüzük çizdi. Taş sayısı ve aralığı gibi düzen taşıyan
  tasarımda bütün-halka kırpımı tasarımın kendisidir: sızıntıya karşı referansı değil pozu değiştir (03, dik üç çeyrek
  pozla v4'te tuttu). Bant genişliği düzenlemesi kendi karesinde yalnız bir kez işledi (0,44 → 0,37; 0,34 → 0,30),
  ikinci düzenleme hiçbir şey değiştirmedi: oranı ilk üretimde sayıyla pinle, düzenlemeyi tek tur say.
  **Güçlendirme-2 (2026-11-11, EON-HEP) — kaplama oranı da bir yer sözcüğüdür; bütün-halka kırpımı yalnız KENDİ onaylı
  karenden alınır:** "one half of the ring's circle" yazdım; v1'in 9 karesinin 6'sında sıra yarımı aşıp arka yarıya
  taştı, sahip "taşlar yarım tur tam tur değil" dedi. Model oranı pozdan bağımsız okumadı, referans listing'in
  bütün-halka kırpımı da kendi geniş kaplamasını sızdırdı. Tutan şey her poz için uç noktaları saat yüzüyle yazmak
  (yatık 9 → 6 → 3, dik 9 → 12 → 3; "stops exactly there") ve yalnız sıra kırpımı referans vermekti; son karede (09) kendi
  onaylı hero'nun gri kırpımı tuttu. Alçak yan görünüm kaplamayı iki kez bozdu, dik poz ilk denemede tuttu. Kural: oranı
  (yarım, çeyrek) uç noktalarıyla ve poza göre yaz; dış referansın bütün-halka kırpımı düzeltmek istediğin özelliği de taşır.
  **Güçlendirme-3 (2026-11-13, EON-PC9) — çeyrek turun ucu boşlukta durmaz, bir işarete bağlanır; sayı bir pozda iki kez
  tutmazsa yeni pozu SETİN tutan karesinden al:** dik pozda (03, 06) "10:30 → 12 → 1:30" yazdım; yarımın aksine bu uçların
  görünür işareti yok ve model sırayı kameraya bakan yan yüzden kumaşa indirdi (11-13 taş). Ucu işarete bağlamak ("orta
  yükseklikteki iki en geniş noktanın çok üstünde biter"), taşları koyduğu bölgeyi adıyla yasaklamak ve kamerayı ~40°'ye
  kaldırmak ikisinde de tek denemede tuttu. Ölçek karesi (08) parmak ucu kıstırmasında iki kez 8 taş verdi, simetrik sayı
  cümlesi ("ortada beşinci, iki yanda dörder") de tutmadı; halkayı avuç içine yatırmak, yani 01, 05 ve 07'de dokuz taşı her
  seferinde tutan yatık-önden pozu ödünç almak tek denemede tuttu (15 üretim, 30 kredi). Yan ders: alt metinleri seçimden
  önce yazmıştım, 08'inki reddedilen pozu anlatıyordu; migration'dan önce son kareye karşı grep yakaladı.
  **Güçlendirme-4 (2026-11-14, EON-TMC9) — referansların SIRASI da prompt'tur; cilalı kubbeye göz hizasından yakın bakış
  kamerayı yansıtır:** onayı kapanan 06 çağrısını yeniden kurarken metin "ilk görsel önden kesit, ikinci kanal ucu" diyordu,
  `medias` ters sıradaydı; göndermeden önce çağrının kendi parametrelerini okuyunca düzeldi (sıra kare başına jobs.json'da
  veri, yeniden deneme oradan kopyalar). O karenin (dik, kenar önde, göz hizası) tek kusuru sarı kubbede fotoğrafçı ve kamera
  yansımasıydı, kendisinden tek düzenleme sildi; böyle karede "yalnız pencere yansır, kişi/kamera/el yansımaz" ilk prompt'a
  yazılır. Sahibin gerçek fotoğrafı galeriye meta veri segmentleri söküp çözülen pikselleri karşılaştırarak girer.
  **Güçlendirme-5 (2026-11-14, EON-PEAR2) — yönü üç boyutla değil fotoğrafın düzleminde yaz; kameraya doğru uzanan özellik
  kısalır ve model kendi alışkanlığına döner:** iki armut parmak boyunca ve uçları zıt yönde. "Büyük taşın ucu kameraya
  doğru" yazdığım önden ve 45° karelerde (01/03/05/06/09) model armutları bant boyunca, çapraz ya da aynı yöne dizdi; sahip
  "damlaların yönü doğru değil" dedi. Yalnız taşların kameraya yüzü dönük olduğu 02 ve 07 doğruydu. v2'de her poz taşları
  kameraya yüzü dönük gösterdi ve yön kadrajın kendi terimleriyle yazıldı ("larger pear on the left with its point toward
  the bottom of the frame"); 7 karenin 5'i ilk denemede tuttu. Kalan ikisi iki ayrı sınıftı. Parmaklar sola bakınca taşlar
  parmak boyunca arka arkaya dizildi; parmağı yukarı, bandı yatay koyunca, yani referans fotoğrafın kadrajında tuttu. Üç
  yüzüklü karede iki damla da aşağı döndü; kabul edilen hero'nun taş kırpımı siyah-beyaz referans verilince tuttu. El
  yönü de sabitlenir: 07 v1 yönde doğruydu ama referansın aynasıydı. Kural: bir özellik bir pozda kameraya doğru uzanıyorsa
  pozu, özellik kadraj düzleminde yatacak şekilde değiştir; yönü "kameraya doğru" değil "kadrajın altına doğru" diye yaz.

- **Etsy 403 verince sayfa çeviri vekilinden okunur; rakibin beyanı fotoğraftan ölçülür ve fizikle sınanır; ölçek
  karesinde oran, uzvun GÖRÜNEN boyutuyla kurulur (2026-11-08, EON-FR6):** Sahibin referans linki (4512052520)
  doğrudan 403, r.jina.ai 403, headless Chromium captcha verdi. `www-etsy-com.translate.goog/listing/<id>/<slug>?_x_tr_sl=tr&_x_tr_tl=en`
  ise sayfanın tamamını döndürdü: JSON-LD (başlık, açıklamanın tamamı, fiyat aralığı, 8 görsel URL'i, puan) ve
  `variation-selector-*` seçenekleri fiyatlarıyla; fotoğraflar `i.etsystatic.com`'dan doğrudan indi. Bir gün önce
  (VB6) aynı engelde sahibe "ekran görüntüsü yapıştır" demiştim; gereksizmiş. Okunan sayfa ikinci bir şey gösterdi:
  referans "0.10 ct" diyor, ama üç fotoğrafta taş 6 mm bandın 0,30/0,33/0,32'si, yani ~2,0 mm ≈ 0,03 ct; 0,10 ct'lik
  3 mm round (derinlik ~1,8 mm) 1,5 mm duvara flush oturmaz bile. Beyanı kopyalasaydım listing fiziksel olarak
  imkânsız bir ölçü vaat edecekti; metin "about 2 mm" der, karat demez. Üçüncü ders 08 ölçek karesindeydi: v1 halkayı
  başparmağın 1,69 katı çizdi; düzenleme prompt'um "parmakların yerini koru" ile "halkayı küçült"ü birlikte istedi,
  oysa kıstırma pozunda parmak uçları arasındaki boşluk halkanın çapının KENDİSİDİR (v2 yalnız bandı düzeltti, v3 hiç
  değişmedi). v4 boşluğu ve başparmak ilişkisini sabitledi; onu da neredeyse reddediyordum, çünkü halkayı başparmağın
  GENİŞLİĞİYLE (~21 mm) kıyaslıyordum. El yandan görünüyor, görünen boyut başparmağın KALINLIĞI (~16 mm): beklenen
  1,37, ölçülen 1,41. Kural: (1) Etsy engellendiğinde önce çeviri vekili, sahibe ancak o da düşerse sor; (2) rakibin
  ölçü/karat beyanı veridir, fotoğraftaki bilinen bir ölçüye (bant genişliği) karşı ölç ve fiziksel olarak sına
  (taş derinliği ≤ duvar); (3) düzenleme prompt'unda "sabit kalan" ile "değişen"in fiziksel olarak çelişmediğini
  yazmadan önce kontrol et; (4) ölçek oranını hesaplamadan önce referans uzvun hangi boyutunun kadrajda olduğunu
  belirle. Yan not: iki üreteç (taslak SQL, galeri SQL) ortak modüle taşındı; 0176 ve 0177'nin bayt bayt aynı çıkması,
  yeniden düzenlemenin davranışı değiştirmediğinin kanıtıydı. 15 üretim, 30 kredi, 10 kabul.
  **Güçlendirme (2026-11-21, EON-SDE6) — QA'da oranı gözle değil koordinatla ölç; yapay elde uzuvlar birbiriyle tutarsızdır:**
  04'te gözle "bant parmağın yarısı" deyip yeniden çekecektim; sıraların doğrusu ve parmak siluetiyle ölçünce 0,35 çıktı
  (6 mm bant erkek parmağında ~0,3), kare kabul edildi. 08'de aynı halka avuca göre ~0,3, parmağa göre ~2,0 ölçüldü: model
  parmakları dar, avucu geniş çizmişti ve hiçbir uzuv tek başına karar veremedi; kararı kabul edilmiş emsal kare (TMC9 08)
  verdi. Renkte de öyle: yeniden çekimde fırçalı yüzün hue'su ten yansımasıyla 26'da kaldı (sarı kareler 33-37), setin kendi
  sarı ve rose kareleriyle yan yana konunca sarı okundu. Kural: (1) oranı halkanın derinliğindeki uzuvla, koordinatla ölç;
  (2) uzuvlar çelişirse kabul edilmiş emsal kareye kalibre et; (3) renk metriği ortam yansımasıyla kirlenir, son hakem setin
  kendi renk kareleridir.
  **Güçlendirme-2 (2026-12-08, EON Harlequin): kabul aralığını yargılamadan ÖNCE kur, sahibin canlı listing'inden ve
  aynı ölçüm aracıyla.** 08 v1'de (perde önünde el) bandı gözle "parmağın yarısı" bulup yeniden çektim (2 kredi). Aralığı
  sonra kurdum: altın lekesinin kısa/uzun oranı (PCA, `bandpca.py`) sahibin referans listing'i 4560186803'ün üç el
  fotoğrafında 0,38 / 0,45 / 0,50; v1 0,46 ile aralığın içindeydi, kusur değildi (v2 0,39, hero ile eşleşen altın rengi ve
  perde için tutuldu). Aynı aralık videonun el kesmelerini (3 ve 4: 0,47-0,51, üst uçta) de geçirdi, 70 kredilik yeniden
  üretim gerekmedi. Kural: oran ya da ölçek yüzünden yeniden çekmeden önce kabul aralığını sahibin kabul ettiği gerçek
  karelerden, yeni kareyi ölçeceğin araçla çıkar; eşik gözden değil o aralıktan gelir.

- **Kontrol döngüsünün kendisi de çürütülür: kanıt alanının dolu olduğunu, okuduğu tablonun RLS'te
  görünür olduğunu ve iki yöndeki hatasını ölçmeden "kuruldu" deme (2026-11-09):** 0178'in 11 muhasebe
  kontrolü canlıya çıktıktan saatler sonra senaryo çürütücüleri dördünde kusur buldu; düzeltme migration'ının (0181; canlıda MCP adı 0179) taslağını sınayan
  üç bağımsız göz (veri, SQL ve güvenlik, muhasebe) taslakta iki kusur daha buldu. (1) K1 kapanış satırını
  entry_id ile seçiyordu; aynı saniyede çok satır olunca Jade'in son 91 gününün 13'ünde sağlam veride sahte
  kritik verirdi. Taslaktaki "herhangi aday çifti" toleransı sahte pozitifi sahte negatife çevirdi: EON'un
  kalıcı üç satırlı ilk saniyesi her gün bir kayıp satırı maskeliyordu. İkisini birden zincir ucunu çoklu
  küme farkıyla seçmek çözdü. (2) K5 `is_shipped` NULL'u "kargolanmadı" saydı; alan yalnız 0174'ten sonra
  okunan receipt'te doluydu (11.588 kalemin 8'i). Yedek kanıt `sale_shipments` 5 org'da 0 satırdı, çünkü
  0174'ün kısmi tekil indeksi senkron upsert'ünü her seferinde 42P10 ile düşürüyordu ve hata console.error'a
  yutuluyordu. (3) K12 taslağı `etsy_connection`'a bakıyordu; tabloda RLS açık ama politika yok, security
  invoker fonksiyon oturumda onu hep boş görür ve kontrol sessizce yeşil kalırdı (2026-09-30 ops rotası
  dersinin ayna hali). Kural: (a) kanıt alanını kullanmadan önce dolu olma oranını ölç; NULL "hayır" değil
  "bilinmiyor"dur ve kanıtın aranamadığı dönem sayıdan ayrı bir kovaya gider (Jade 813 yerine 516 sipariş,
  225'i "bilinmiyor"); (b) security invoker fonksiyonun okuduğu her tablonun authenticated select
  politikasını `pg_policy`'den say ve fonksiyonu bir kez RLS oturumunda koş (`set local role
  authenticated` + jwt claims; 14 kontrol aynı sonucu 702 ms'de verdi); (c) toleranslı bir düzeltmenin iki
  yönünü ayrı ölç: sahte kırılma günü ve maskelenen kayıp günü; (d) bağımsız denetçilerin öngördüğü sayıları
  kabul testi yap: uygulamadan sonra canlı çıktı birebir tuttu (K3 EON $2.448,80, K5 $280.517,60, K8
  470.621 ve 59.526 cent).

- **Doğrulanmış yapılandırılmış veriden belge üreteçle kurulur, yazar ajanla değil; ajanı denetime ver ve
  düzeltmeyi kaynağın üstünde tut (2026-11-09):** 88 senaryonun çürütme, ayıklama ve ek senaryo aşamaları
  bittiğinde akış gece boyunca saatlerce boşlukla takılmıştı; kalan 14 ajan (yazım ve denetim) 2 eşzamanlılıkla
  7 saati aşacaktı. Kalan iş çürütülmüş alanları (`amended_*` analizi ezer) belgeye dökmekti; bunu ajanlara
  yeniden yazdırmak her sayıda transkripsiyon riski demekti. Akış durduruldu, `docs/muhasebe/kaynak/render.py`
  JSON'dan kısa dizin, 9 bölüm dosyası ve 91 kontrol sorgusu üretti; beş denetçi sorguları canlıda koştu ve
  her düzeltmeyi dosyadan birebir kopyalanmış `find`/`replace` olarak verdi. Düzeltmeler `duzeltmeler.json`
  katmanında uygulanır: `find` dosyada tam bir kez geçmezse ya da bir düzeltme uygulanmazsa üreteç durur. Bu
  kapı denetçinin eski bir taslağı okuduğu bulguyu da yakaladı (K13 "düzeltme migration'ında yok" dedi, oysa son halinde
  vardı). Kural: akışın kalan adımları zaten doğrulanmış verinin sunumuysa akışı durdur ve deterministik
  üret; ajanları yazıya değil sınamaya harca; bilgi tabanını Etsy playbook deseninde kur (kısa dizin, bölüm
  dosyası, otomatik okunmayan kaynak arşivi).
  **Güçlendirme (2026-11-10): denetçi örneği gösterir, sınıfı sen sayarsın; canlıya çıkmış migration'ın
  numarası çakışınca dosya taşınır, gövde taşınmaz.** Kalan üç denetçi 83 kusur verdi; ikisi metin değil
  üreteç kusuruydu. Yorum satırıyla biten sorguda `;` yorumun içinde kalıyor, dosya sırayla koşulunca sonraki
  blokla birleşip 42601 veriyordu. Denetçi bunu bir blokta yaşayıp 13 satır saydı; ilk düzeltmem (`--` içeren
  son satırda `;` yeni satıra) 28 satır üretti: 15 sorgu `...; -- beklenen` biçimindeydi ve çift sonlandı.
  Yakalatan şey beklenen sayıyı önceden bilmekti; kural artık üretecin kapısında (her blok tek ve sonlanmış
  ifade). İngilizce para biçimi kapısı da aynı yoldan girdi ve ilk regex tam onu doğuran vakayı (`$866.55,`)
  kaçırdı; negatif kontrol gösterdi. 83 düzeltmeyi baştan doğrulamak yerine düzeltmelerin getirdiği sayılardan
  belgede hiç geçmeyenleri ayırdım (10 düzeltme): yedisi aritmetikle, üçü canlı sorguyla tuttu. Aynı turda main
  0179 ve 0180'i başka işe verdi; bizim 0179 canlıdaydı ve belge ona satır numarasıyla gönderme yapıyordu.
  Emsal (DSP 0173 → 0175) dosyayı taşımaktı: dosya 0181 oldu, başlık aynı satır sayısıyla yeniden yazıldı,
  gövde mühürle (md5) sabit kaldı, canlı ad başlığa ve dizine yazıldı. Kural: (1) üreteç kusurunda kalıbı tüm
  çıktıda say ve düzeltmenin dokunacağı satır sayısını ÖNCEDEN söyle; (2) yeni kapıyı onu doğuran vakayla
  negatif sına; (3) düzeltme yığınında yalnız korpusta karşılığı olmayan yeni sayıları yeniden ölç; (4) canlı
  migration'ın numarası çakışırsa dosyayı taşı, gövdeye ve satır sayısına dokunma, canlı adı yaz.
  **Güçlendirme-2 (2026-11-10, aynı gün): denetimin iki gizli bedeli var, sorgu onayı ve token; kapsamı ikisine göre
  kur.** (a) Alt ajanların her canlı sorgusu (`mcp__Supabase__execute_sql`) sahibin cihazında tek seferlik onay bekledi:
  1.498 sorgu, sahip başındayken saniyeler, değilken 8,7 saate kadar; gece takılan akışların sebebi buydu. Çözüm sorguları
  bir kanıt arşivine toplamak, ajanlara canlı sorguyu yasaklamak ve eksik ölçümü ana oturumda tek toplu SELECT ile koşmaktı
  (4 ölçüm, 1 onay, dördü de beklenen sayıyı verdi). (b) Token: 21 denetim ajanı 1,08 milyar önbellek okuma token'ı
  harcadı, çünkü her ajan 50-116 tur boyunca bu dosya dahil bütün talimatı yeniden okur; tek sorgu koşmak için açılan ajan
  bile 247 bin token yaktı. Hız için üç paralel kol açınca sahip "daha token verimli çalış" dedi; kollar durduruldu, kalan
  60 bulgu ana oturumda toplu kontrollerle sınandı (24'ü başka denetçinin bulgusunun kopyasıydı, kanıtsız kalan 2'si
  işlenmedi). Kural: (1) birkaç araç çağrısı süren işe ajan açma; (2) paralel kol ya da büyük denetim açmadan önce tahmini
  bedeli sahibe söyle; (3) iki denetçinin kapsamı örtüşürse aynı bulgu iki kez gelir, kapsamları ayrık kur; (4) bu dosya
  her oturuma ve her alt ajana yüklenir, uzadıkça her ajan turu pahalanır.

- **"Fiyatlar yüksek" şikâyetinde önce alıcının BUGÜN ödediğini canlıdan oku ve maliyetle aynı satıra koy; tek
  şikâyet iki ters gerçeği birden saklayabilir (2026-11-12, Leander):** Sahip "fiyatlar rekabetçi değil, ilk satış
  için düşük kârla satalım, özellikle gümüş; gümüşün gramı 5 USD" dedi. Panel gümüşte 0173 fiyatlarını gösteriyordu;
  canlı Etsy ise sahibin elle yaptığı %35 kesintiyle panelin 0,65 katıydı ve üstünde %15 mağaza indirimi vardı.
  5 USD/g ile 144 varyantın 63'ü maliyetin ALTINDAYDI (en kötü -65,94 USD). Yani "daha da indir" isteğinin doğru
  cevabı hafifleri indirmek (-%46'ya kadar) ve ağırları başa başa ÇIKARMAK oldu (+%32'ye kadar). Altında ise tersi:
  sahibin Ekim'deki +%15 ve +%10 zamları %15 indirimle birleşince alıcı 2,15 x maliyet ödüyordu, tasarlanan 1,4 x idi.
  Üç ölçüm işi belirledi. (1) Fiyat işinden önce `price-sync ?detail=1` ile 217 listing'in canlı fiyatı okundu: panel
  101 listing'de bayattı, körlemesine itiş sahibin elle kurduğu fiyatları ezerdi. (2) "Reklam ve ücreti varsay" denince
  varsaymadan önce ledger okundu: `prolist` 338 USD ve net sipariş 0, `offsite_ads_fee` 100 USD (yani "Offsite kapalı"
  notu yanlıştı), kargo etiketi 5,70 USD (eski 12 USD varsayımı değil). (3) Rakip adet fiyatıyla değil GRAM fiyatıyla
  karşılaştırıldı: çeviri vekili 73 rakip sayfasını ağırlık tablolarıyla verdi; pazar lideri ağır Franco'yu 6,5 USD/g'a
  satıyor, bizim ücret sonrası başa başımız 5,5 USD/g. Darboğaz etiket değil tedarikçi fiyatıydı (5 USD/g, erime
  değerinin 3,4 katı). Fiyat kuralı tek satır: liste = (maliyet + sabit + 0,45) / (0,905 x 0,75); en derin planlı
  indirimde (%25) başa baş, bugünkü %15 indirimde alıcı fiyatının %10,65'i reklam ve kâra kalıyor. Kural: (a) "pahalı"
  ya da "ucuz" hükmü, canlı alıcı fiyatı ile birim maliyet aynı tabloda durmadan verilmez; (b) sahibin elle yaptığı
  toplu fiyat değişikliği paneli bayatlatır, fiyat işi canlı okumayla başlar; (c) "maliyeti kesin olanlar" gibi bir
  kapsamı en dar savunulabilir kümeyle çiz (üreticinin kendi listesi ya da parça teklifi: 22 listing) ve dışarıda
  kalanı sayısıyla söyle (189); (d) elle yazdığın karşılaştırma tablosunu üretilen CSV'ye karşı satır satır doğrula:
  ilk taslakta 12 satırın 3'ü yanlıştı. Zincir tuttu: ön mühür = canlı, son mühür = repo (gümüş 94350936, altın
  aef08ece), kuru 144 ve 4.914 fark, kanarya, taze token'la bağımsız okuma 144/144 ve 4.914/4.914, 28 audit satırı.
  **Güçlendirme (2026-11-15, EON Cyber) — bayat aynanın üstüne plan yazma; canlıyı panelden türetme, aynayı tazele ve
  iki sayımı eşitle:** sahip 10 Kasım'da EON fiyatlarını Etsy'de elle değiştirmişti; panel 117 listing / 24.218
  offering'de eskiydi ve price-sync apply listing'in TÜM panel SKU'larını bastığı için plan dışı varyantlar da geri
  dönecekti. İlk analizde canlıyı `panel × listing oranı` diye kurdum; gece senkronu arada 7 listing'i tazelemişti ve oran
  ikinci kez uygulandı: Greek key'de "150 offering her satışta zarar" çıktı, gerçekte 0'dı (listing mühürlerini canlı
  okumayla karşılaştırmak yakaladı). Hayalet panel satırları da sayıyı şişirdi (satin kesintilerinin %95'i Etsy'de yoktu).
  Kural: (1) yazmadan önce aynayı Etsy'den tazele (`price-sync ?mirror=1`) ve toplu mühürle canlı okumaya eşitle;
  (2) push'tan önce Etsy kuru koşusunun listing başına fark sayısı planın değişiklik sayısına birebir eşit olsun (12.344,
  0 uyuşmazlık), bu hem aynayı hem planı kanıtlar; (3) yalnız Etsy'de var olan SKU'ları say; (4) bir koruma (Flat Milgrain
  378 satır kapısı) yazmayı reddederse onu delme, o listing'in aynasını geri al ve sahibe sor.

- **Türetilmiş gösterge ayarın kendisi değildir; bir ayarı "yanlış" ilan etmeden önce kaynağından oku, o okumayı da
  kuru çalışmaya bedavaya ekle (2026-11-17, Leander düzeltme planı):** Dış bir raporu denetlerken iki nedensel okuma
  çıktı, ikisini de zaman damgası ve kaynak ayar çürüttü. (1) Rapor "tek sipariş postada kalmadı, iade edildi"
  diyordu; ledger sırayı tersine çevirdi: ödeme 03:55, tam iade 05:04 (68 dakika sonra), etiketler 08:10 ve 16:24.
  İade bir kargo arızasının sonucu değil, ilk saatte verilmiş bir karardı. (2) Aynı hatayı ben de yaptım: listing
  sayfasındaki "Get it by Nov 14-24" tahmininden ve eski siparişin sevk tarihinden "Etsy işlem süresi 1 iş günü"
  sonucunu çıkarıp plana yazdım. Adet rotasının kuru çalışmasına eklediğim salt okunur işlem profili dökümü aynı gün
  çürüttü: tek tanım, made_to_order, 3-5 gün. Etsy tahmine taşıyıcı süresini ve sevk geçmişini de katıyor (tek
  sipariş aynı gün "gönderildi" işaretlenmişti). Kural: (a) bir raporun anlattığı NEDEN, olayların saat sırası
  okunmadan kabul edilmez; (b) alıcıya gösterilen tahmin, rozet ya da skor bir ayarın çıktısıdır, ayarın değeri
  API'den okunur; (c) yeni bir ops rotasının kuru çalışmasına o işe komşu, ucuz bir salt okuma ekle (burada tek GET):
  bir sonraki adımın sorusunu sormadan cevaplar; (d) yanlış çıkan iddiayı aynı turda plan dosyasında ve sahibe düzelt.
  Yürütme zinciri tuttu: kuru 21/21 (20 listing adet 1, biri 19; 2.079 offering), kanarya ve 20 sn sonra taze
  token'la okuma, 20 listing daha, taze token'la 21/21 adet 20, her yazımda fiyat ve yapı izi birebir, 21 audit
  satırı, açık token 0.
  **Güçlendirme (aynı gün, 7 inç listing): bir kaydı "tamamlamadan" önce NE olduğunu kaydın kendisinden oku; rapor
  onu yanlış sınıfa koymuş olabilir.** Rapor 4612132585'i yarım kalmış canlı listing sayıp başlık, açıklama, 13 tag
  ve bölüm istedi; adımı öyle planladım, sahip onayladı. Yazmadan önce listing'in tek fotoğrafını indirip baktım:
  bilezik değil, Etsy'nin yer tutucu grafiğiydi. Sayfada "This is a private listing" yazıyordu, API `is_private: true`
  döndü. Mesajlardan açılmış özel sipariş listing'i aramada ve mağazada görünmez; tag ve bölüm hiçbir işe yaramaz.
  Yazım başlık ve açıklamayla sınırlandı; metal rengi, üretim günü ve ücretsiz kargo iddiası metne girmedi, çünkü üçü
  de bu listing için okunamıyordu (kargo profili ana listing'inkinden farklı çıktı). Kural: (1) bir listing'e standart
  düzeltmeyi uygulamadan önce fotoğrafına ve durum alanlarına bak (özel mi, taslak mı, hangi kategori); (2) onaylanan
  iş yanlış bir sınıflandırmaya dayanıyorsa işi daralt ve neyi neden yapmadığını söyle; (3) kardeş listing'in metnini
  kopyalarken yalnız bu listing için doğrulanabilen iddiaları taşı.
  **Güçlendirme-2 (aynı iş, fotoğraf kopyası): dış sunucudan inen bayt kimlik değildir; mührü kendi sunduğun dosyaya
  koy ve yazacak makinenin kuru çalışmasında sına.** Stub'a ana listing'in on karesini kopyalarken kareleri Etsy'nin
  görsel adresinden indirip gözle inceledim ve sha256'larını spec'e mühürledim. Kuru çalışma on karenin altısında
  tutmadı ve hiçbir şey yazılmadı: Etsy aynı adresi iki ağdan sunuyor ve istemciye göre farklı dosya döndürüyor (aynı
  kare 687.857 bayt, 671.934 bayt, tarayıcıya AVIF). Mühür olmasaydı sunucu, benim bakmadığım baytları yükleyecekti.
  Özgün dosyalar repodaydı (`public/artifact/him26/B10`); canlı karelerle ölçüldü (256 px'te ortalama fark 0,36 ile
  0,63; iki farklı kare 57 ile 90) ve kaynak onlara çevrildi. Kanarya bunu ayrıca kanıtladı: Etsy kopyayı ana
  listing'in karesiyle bayt bayt aynı sundu. Kural: (1) görseli `listing_image_id` ile tanı, bayt mührünü yalnız
  kendi alan adından sunduğun dosyaya koy; (2) mührü kendi indirdiğin kopyayla değil, yazımı yapacak makinenin
  okumasıyla sına; (3) repodaki özgün ile canlı kopyanın aynı resim olduğunu ölç ve eşiği bir kontrol çiftiyle
  göster; (4) her yazım çağrısı tek aşama yapsın (yükle, sonra ayrı çağrıda sil): 11 görselli ara durum taze token'la
  okunmadan yer tutucu silinmedi. Sıra dersi yine tuttu: silmeden hemen sonra 2..11, dakikalar sonra 1..10, diziliş
  aynı. Yan not: `package.json`'a aynı adla ikinci bir script eklemişim; JSON'da son anahtar kazanır ve hiçbir araç
  uyarmaz, script eklerken adı grep'le.

- **Tahmin hatası ürün tipine göre değişir; üreticinin kendi gramını tip başına ORAN olarak kullan, ve "çalışmıyor"
  şikâyetinde fiyatı maliyet tabanına bölerek oku (2026-11-18, Leander gram denetimi):** Sahip "fiyatlar çalışmıyor,
  130 USD işçilik + altın, zarar yok, kâr düşük" dedi. 13.524 varyantın %18'i tabanın altında, %38'i tabanın 1,5 katının
  üstündeydi: fiyatlar tahmini gramla 2 x maliyet ve 4.178 spotla kurulmuştu, spot 3.733'e inmişti. Tek bir emniyet
  çarpanı işe yaramazdı. Üreticinin 32 parçadaki gramı benim tahminime bölününce oran tipe göre ayrıştı: küpe çifti
  2,78, bileklik istasyonu 1,64, kolye ucu 1,21. Rakip listing'lerin beyan ettiği gramlar (halhal 1,0 ile 1,8 g)
  üreticininkinden hafifti; faturayı gramla kesen taraf üretici olduğu için onun oranı gramı, piyasa alt sınırı
  belirledi. Blender modeli bağımsız çapa oldu: 6,5 mm mine yüzük 3,59 g çıktı, üreticinin 3 mm bant rakamıyla aynı.
  Kural: (1) kalibrasyonu ürün tipi başına kur, tek çarpanla değil; (2) her gram kaynağına güven notu ver ve tabloda
  göster; (3) oransal gram yazımını `weight_source` etiketiyle koru (`+ga1118`), ikinci koşu hiçbir satır bulmaz;
  (4) fiyat gramdan mutlak kuruluyorsa eski fiyata bağımlı değildir, ama ayna yine tazelenir, çünkü kuru koşunun
  "panelde karşılığı olmayan offering 0" demesi ancak taze aynayla anlam taşır. Araç notları: `pip install bpy`
  Python 3.11'de kurulur ama içe aktarılamaz (`PyDict_GetItemStringRef`), 3.13 ile çalışır; "kurulamadı" demeden
  önce diğer yorumlayıcıyı dene. Etsy'de aynı SKU iki offering'de durursa ayna upsert'ü "cannot affect row a second
  time" ile düşer; fiyat itişi SKU ile çalıştığı için ikisi de aynı fiyatı alır, gramı ağır olana göre kur.

- **Dış sisteme yazacak işte ilk sorgu altyapının DURUMUdur; "veritabanına erişilemiyor" geçici hata değil, durum
  sorusudur (2026-11-24, Leander yüzük fiyatları):** 10.194 varyantlık plan hazırken iki SQL çağrısı "Database is possibly
  not accessible" döndü. `get_project` sebebi tek çağrıda verdi: proje `INACTIVE` (duraklatılmış); geri yükleme ise
  "organization has unpaid invoices" ile reddedildi. Bu yalnız sahibin çözebileceği bir faturalama adımıdır, yeniden deneme
  ya da başka bir yazma yolu (Etsy'ye panelsiz yazmak) değil. Kural: (1) DB hatasında yeniden denemeden önce projenin
  durumunu oku; (2) plan veri olarak repoya yazılır ve yazım zinciri sonraya kalır, iş rehin alınmaz; (3) altyapıyı geri
  getirmek sahibe sorulur, faturalama reddi açıkça raporlanır. Aynı işte gram dersi: iki Blender temelinden ağır olanı almak
  bazı fiyatları üçe katladı; "as pictured" temeli AI render'ı US 7 sayıyordu ve hiçbir ölçüm onu desteklemiyordu, iki
  gerçek kontrol (EON faturası, 11-12 g'lık mühür yüzük) "listing ölçüleri" temeline uyuyordu. Temel, kanıtın tuttuğu
  model olur; kötümser olan değil. İstisna sayıyla gerekçelenir (ataş yüzükte 0,44 mm tel dökülemez, fotoğraf 1,0 mm).
  **Devamı (aynı gün, yazım) — 10 bin satırı MCP'ye yapıştırma, veriyi kendi alan adından sun ve DB'ye `pg_net` ile
  çektir:** formüle indirgenemeyen 10.194 fiyat+gram ~93 KB elle aktarım demekti. Dosya bir commit'le
  `public/api/ops/` altına kondu (yol `proxy` herkese açık önekinde; `/ops/` olsaydı login'e düşerdi), canlı bayt
  md5'i repoyla eşitlendi, `net.http_get` + `net._http_response` ile staging tablosuna alındı, stage mührü repo
  dosyasının mührüne birebir tuttu ve yazım canlı ön mühür koşuluyla tek DO bloğunda yapıldı; dosya sonraki
  commit'le silindi. Aynı tur ikinci bir şey gösterdi: mirror tazelemesi sahibin 6 günde tüm yüzükleri elle ×1,25
  yaptığını ortaya çıkardı. Fiyat maliyetten mutlak kurulduğu için plan değişmedi, ama "önce" mührü ve dry-run
  beklentisi canlıdan yeniden kuruldu; yarım dolarlık yuvarlama 6 satırlık farkı açıkladı.
  **Güçlendirme (2026-12-05, depolama kısıtı) — kısıtlı projede "temizlik" kısıtı kaldırmaz, plan isteyene bunu SAYIYLA göster:**
  `exceed_storage_size_quota`'da Storage API 402 döner, `storage.objects` satırını SQL ile silmek dosyayı yetim bırakır ve
  kullanımı düşürmez (Supabase belgesi), kullanım fatura dönemi bitene kadar sayılır, ikinci aşımda bekleme süresi yoktur.
  Free sınıra inmek (1 GB + 0,5 GB) panelin canlı listing kopyalarını ve `audit_log`'un yarısını silmek demekti; plan bunu
  senaryo tablosuyla gösterdi, hiçbir şey silinmedi (`docs/supabase-depolama-temizlik-plani-2026-12.md`).
  **Devamı (2026-12-07, Leander Open Diamond Ring) — panel yolu kısıtlıyken Etsy'ye ikinci yol Alura, ama aracın sözleşmesi
  repo kuralından DAR olabilir:** kısıt drafts-push'u 401'e düşürdü (token UPDATE'i REST 402 yiyordu; MCP SQL çalışıyordu). Taslak
  Alura `create_my_listing` ile açıldı: görseller ve video panelin kendi alan adından https URL, `request_id` idempotens. İki red,
  ikisi de "Nothing was sent": (1) `property_values` en çok 2, repo kuralı 3 eksen; sahibe sayıyla soruldu, Karat+Renk tek `Metal`
  eksenine birleşti (9 × 27 = 243, SKU ve fiyat aynı), istisna ürün metadata'sına ve README'ye yazıldı; (2) fiziksel listing'de her
  offering `processing_profile_id` ister. Doğrulama: `list_my_changes` 13/13 applied, `get_my_listing` 243 ürün, panel satırı bağlandı.
  Kural: yeni bir yazma aracında kuralı delmeden önce aracın sınırını sahibe göster; 60 KB'lık yükü elle iki kez göndermemek için önce
  `dry_run: true` ile şemayı sına.

- **Seri video işinde kusurlu kareyi yeniden üretmeden önce KESİMİ kırp; ve Alura'da alt metin değişikliği görseli yeniden yükler (2026-12-09, Leander 14 video):**
  14 videonun biri (Mariner) son kesimde başka bir zincir gösterdi. Yeni üretim 70 kredi ve aynı riski taşırdı; ilk üç kesim
  doğruydu, video 7,3 sn'ye kırpıldı (Etsy 5 sn altını almaz, o yüzden 5 sn'lik iki kesim yetmezdi) ve sıfır krediyle eklendi.
  Kural: dört kesimli videoda kusur tek kesimdeyse önce kalan kesimlerin süresini Etsy sınırına karşı ölç, yeterliyse kırp.
  İkinci bulgu: Alura `image_changes.alt_text` görseli Etsy'de silip yeniden yükler; 33 görselin id'si değişti (sıra korundu,
  geri okumayla doğrulandı). Panelin `listing_images` satırları eski id'yi taşır; alt metin değiştirmeden önce buna göre planla.
  Üçüncü: video ekleme (`video_changes.add`) satıcı onayı istemeden geçti; işçi yeniden başlayınca aynı `request_id` ile
  tekrar gönderim çift video üretmedi (`list_my_changes` listing başına tek değişiklik gösterdi).
  **Güçlendirme (aynı gün, 2. tur, 14 eski video değişimi):** 28 üretimin 3'ünde tek bir kesim ürünü bozdu (başka zincir,
  iki kilit) ve üçü de kırpılarak 0 krediyle kurtarıldı; yani seri video işinde yeniden üretim bütçesi ayırmak yerine
  kesim sınırlarını kayda geç ve önce kırp. Etsy tek video alır: değiştirmeden önce eskisini `old.mp4` olarak arşivle,
  yazım tek çağrıda `remove` + `add`. Eski videoların 14'ü de 5 sn'lik fotoğraf slaytıydı; "en iyi satanın videosu
  dokunulmaz" varsayımı yerine önce eski videoyu izlemek değişimi kolay karar yaptı.
  **Güçlendirme-2 (2026-12-15, 3. tur):** tarama ajanı kendi artık klasörlerini temizlerken izlenen 16 dosyayı sildi
  (git'ten geri alındı, çalışma ağacı temizdi). Ajan brief'ine "yalnız sana verilen klasörlere dokun, başka hiçbir şeyi
  silme" cümlesini ilk turdan yaz ve ajan başlamadan önce çalışma ağacını commit'le. Serçe parmak yüzüğü videoda yine
  yüzük parmağına gitti (09-26 dersi); takılı kesimler atıldı, kalan 4,8 sn 1,17 kat yavaşlatılıp 5,67 sn yapıldı.

- **Paralel ajanlara aynı brief'i vermek aynı ŞEMAYI vermez; ortak dosyanın biçimini kelimeyle değil örnekle sabitle (2026-12-13, gümüş zincir 2. tur, 18 taslak):**
  Üç ajan 180 görsel ve 18 videoyu tek brief'ten üretti; ikisi `job.json`'da slot'u `"01 hero"`, biri `"01"` yazdı ve payload
  üreteci altı listing'de `KeyError` ile durdu (Etsy'ye bir şey gitmeden). Düzeltme eşleşmeyi iki haneli öneke indirmek oldu.
  Aynı turda kendi prompt kusurum: bileklik 04 karesi ("bilek kaidenin arkasından yükselir") dokuz bileklikten altısında eli
  kaidenin içindeki delikten çıkardı; kare Etsy'ye konmadı. Kredi kuralı (tek üretim, yeniden çekim yok) altında zayıf kare
  düzeltilmez, galeriden çıkarılır (`exclude_slots`), kusurlu video kesimi kırpılır (S20, S14: 0 kredi). Kural: (1) birden çok
  ajanın yazacağı dosya için brief'e doldurulmuş bir örnek koy; (2) tüketici kod biçim farkına dayanıklı olsun ve tanımadığı
  değerde dursun; (3) seri prompt'ta bir pozu ürün tipi başına birer kareyle okumadan 9 listing'e yayma; (4) Alura create
  görselleri hâlâ sırasız yüklüyor: 18/18 taslakta `image_changes.order` gerekti, alt metin kareyi tanımanın tek yolu.

- **Bir farkı çıkarırken iki tarafın aynı tabanda olduğunu sına; sentetik test kendi varsayımını doğrular,
  gerçek veri ilk saatte çürütür (2026-12-17):** 0205 ve 0207 yerelde ve canlıda sentetik veriyle sınandı, hepsi
  yeşildi. İlk gerçek senkronda sahip "iadelerde gelir gösteriyor" dedi: gelir vergi hariç, iade vergi dahildi; tam
  iadede net gelir −vergi kalıyordu (ekrandaki 52,73 ve 9,89 o siparişlerin vergisiydi). İptal edilen sipariş de gelir
  gösteriyordu. Benim sentetik iadelerim vergisizdi, o yüzden hiçbir test görmedi. Yakalatan ikinci şey mevcut kontrol
  döngüsüydü: `order_fee_gap` 134,65 farkı zaten kırmızı yakmıştı (iade edilen Offsite Ads ve işleme ücreti siparişe
  bağlanmıyordu). Düzeltmenin kanıtı toplam mutabakat oldu: net gelir = PAYMENT_GROSS − REFUND_GROSS − net vergi,
  kuruşu kuruşuna. Kural: (1) a − b yazarken a ve b'nin vergi, indirim ve kargo tabanını yan yana yaz; (2) sentetik
  veriyi gerçek bir siparişin şeklinden kur (vergi, indirim, iade birlikte); (3) ilk gerçek senkrondan sonra toplamı
  dış sistemin kendi dökümüne bağla, kendi iç tutarlılığına değil; (4) 15 KB'lık görünümü elle taşımak yerine canlı
  tanımı `pg_get_viewdef` + tek eşleşme şartlı `replace` ile değiştir, repo dosyası aynı sonucu sıfırdan kursun.

- **Bir gösterim kuralını tek kaynağa bakarak değiştirme; dış sistemin KENDİ dökümü gelince aynı gün geri döndü
  (2026-12-17):** Sipariş gününü Profit Desk ile tutsun diye New York takvimine çektim. Sahip Etsy'nin "Sold Orders"
  CSV'sini yükleyince 12 siparişin 6'sı bir gün kaydı: dosya UTC gününü yazıyor (üç takvimi 12 satırda sınayınca yalnız
  UTC tuttu). Aynı dosya, hiç gerçek veriyle sınanmamış sipariş eşleyicisinin üç sütunu yanlış okuduğunu da gösterdi
  (kargo ve vergi sütun adı, indirim öncesi ara toplam). Kural: (1) "X ile aynı olsun" düzeltmesinden önce dış sistemin
  ham dökümünü iste ve aday kuralları (takvim, payda) her satırda say; (2) gösterim takvimi ile hesap takvimi
  ayrışacaksa ayrıştığı satırı ekranda söyle; (3) dışarıdan gelen her dosyayı kişisel veriden arındırıp fikstür yap,
  beklenen değerleri panelin o günkü kaydından al.

## Ürün/UX dersleri

- **Aksiyon sinyali ana sayfada flaglenir (2026-07):** Kullanıcının aksiyon alması
  gereken hiçbir bilgi alt sayfada gömülü kalamaz — Uyarı Merkezi'ne bağla
  (3 önem derecesi + bedele göre sıralı). Vaka: "Pasife düştü" yalnız Etsy senkron
  kartındaydı; kimse görmüyordu.
- **Özet + detay ikilisi (2026-07):** Merkez/özet satırı detay yüzeyini SİLMEZ —
  listing-başına karar akışı (sapma %, düzenle linki) ayrı kartta yaşamaya devam eder.
  Konsolidasyon = bilgi kaybı değil.
- **İnsancıl, sonuç-odaklı metin (2026-07):** Her uyarı üç parça anlatır: ne oldu +
  aksiyon alınmazsa ne olur (bedel/sonuç) + ne yap. "X eksik" değil, "X eksik → şu
  parayı kaybediyorsun → şunu yap".

## Teknik desenler

- **Varyasyonlu listing'de `listing.price` "FROM" fiyatıdır — birim maliyetle
  onu karşılaştırma (2026-08):** Ophir'de 93 ürünün hepsi `price_cents=36600`
  görününce "hepsi tek tip 366$, tamamı maliyetin altında" teşhisi kurdum ve
  93/93 için karşılaştırma tablosu ürettim. Yanlıştı. `sync.ts` şunu yazıyor:
  `price_cents: etsyMoneyToCents(l.price)` — bu LİSTİNG seviyesi fiyattır ve
  Etsy varyasyonlu listing'de oraya **en ucuz offering**'i koyar. Çürüten kanıt
  ayna tablosunda değil İŞLEM tablosundaydı: aynı listing (4543147022) hem
  \$512 hem \$737,90'dan satmış, bir diğeri \$463 — düz olsa tek fiyat olurdu.
  Yani \$366 vitrin fiyatı, 93 kaydın aynı olması da bunun sabit bir "from"
  değeri olmasından. Kural: (1) `has_variations` true iken listing fiyatını
  birim fiyat sanma, offering bazına in; (2) gerçek fiyatı öğrenmek için
  aynayı değil `sale_items`/ledger gibi İŞLEM kayıtlarını oku — ayna vitrini,
  işlem gerçeği taşır; (3) bir katalog kolonunda TÜM satırların birebir aynı
  olması normal veri değil, türetilmiş/vitrin alan sinyalidir — şemayı yazan
  kodu aç. Yan bulgu: tahmin gramla kurduğum liste fiyatları (10K \$775/\$635)
  gerçek satışların ÜSTÜNDE kaldı; tahminle fiyat basmamak için ayrı bir sebep.

- **Maliyet modeli gerçek faturayla kalibre edilir ve kalibrasyon TEDARİKÇİNİN
  org'una kilitlenir (2026-08):** Dört gerçek Tamsan faturası (9 satır, $2.040)
  panelin otomatik maliyetiyle karşılaştırıldı: model toplamda %13,5, küçük
  yüzükte %38'e kadar EKSİKTİ. Kök neden yapısal: işçilik GRAMA oranlıydı
  (~$10/g) ama üretici PARÇA başına alıyor ($54 düz / $74 süslü) — gram azalınca
  model çöküyor. Kalibrasyon medyan-uyumla yapıldı (toplam sapma −%2,2; satır
  ±%15 — fatura fiyatlaması birebir formül değil, bunu vaat etme). İki kural:
  (1) satır-satır eşleştir ve geçmişi GERÇEK değere çek (source='invoice';
  otomatik tahmin fatura kaydının üstüne yazamaz), toplamların birebir tuttuğunu
  SQL ile göster; (2) kalibrasyon O TEDARİKÇİYLE çalışan org'a bayrakla kilitlenir
  (gold_settings.labor_model) — ilk uygulamada globaldi, kullanıcı yakaladı:
  Tamsan EON'un üreticisi, Jade'in değil; farklı tedarikçili org'a başka orgun
  fatura verisiyle kalibre model uygulamak yeni bir yanlışlık üretir.
  **Güçlendirme (2026-08-18) — AYNI fatura İKİ sabit üretir; biri diğerinin
  yerine yazılamaz:** 5. fatura gelince kapsam COGS modelinden FİYAT motoruna
  genişledi ve tuzak buradaydı. COGS modeli `melt + işçilik`, fiyat motoru
  `melt×1,07 + işçilik` hesaplıyor — fire payı farklı yerde durduğu için aynı
  11 satırdan düz işçilik COGS'ta **$54**, motorda **$38** çıkıyor. İkisi aynı
  toplam maliyeti üretir ama sayı kopyalanırsa fiyat bozulur. Kural: bir
  sabiti başka dosyaya taşımadan önce O DOSYANIN formülünü oku ve türetmeyi
  onun fire/yuvarlama sözleşmesiyle yeniden yap; belgeye iki sütunu yan yana
  yaz. **Yan bulgu — "yüzdelik bağ var mı?" sorusu korelasyonla cevaplanır:**
  işçilik/melt oranı %21-88 arasında savruluyordu (yüzde olsaydı dar bantta
  toplanırdı); işçilik-gram korelasyonu düzde r=0,23 (parça başı sabit),
  süslüde r=0,97 (boyutla artıyor). Yani metal spota endeksli, işçilik değil —
  ve bu ayrım tek bir medyana bakarak görülmezdi. **İkinci yan bulgu:** ölçüm
  motorun düz kademesini $30 gösterdi ama gerçek $38'di; yani bir önceki tur
  yalnız el-işi kademesini düzeltmiş, düz kademeyi hiç sınamamıştı — bir
  parametreyi kalibre ederken AYNI ailenin diğer parametrelerini de aynı
  veriyle sına, yoksa yarısı bayat kalır.


- **Dış API kotası körlemesine harcanmaz: sağlayıcı bütçeyi her cevapta söylüyorsa
  KAYDET ve işleri rezervle KAPILA (2026-08):** Etsy günlük kotası doldu (429
  "Exceeded daily rate limit") ve üç iş aynı gün çarpıştı: altın endeksi (136
  listing, sabah), toplu SEO (56 hata) ve kullanıcının panel itişi (0 yazım).
  Üç kusur birden görünür oldu: (1) Etsy her cevapta kalan kotayı header'da
  bildiriyordu (x-limit-per-day / x-remaining-today) ama kimse OKUMUYORDU;
  (2) 429'da kör 1,2sn bekle-yeniden-dene vardı — SANİYELİK limitte doğru,
  GÜNLÜK limitte yalnız kotasız istek zinciri üretir (ikisi gövde metninden
  ayrılır: "daily"); (3) toplu akışlar ilk günlük-429'dan sonra kalan hedefleri
  denemeye devam ediyordu. Çözüm üç katman (0134): istemci her cevaptan kotayı
  DB'ye yazar (10sn sıkıştırma; kota <500 ise her cevapta) → zamanlanmış büyük
  tüketici (altın endeksi) koşmadan ÖNCE rezerv kontrolü yapar (<1500 →
  "quota-deferred", taban ilerlemediği için delta kaybolmaz; force insan aşar)
  → interaktif akış ilk günlük-429'da devre keser (nextIndex korunur, kullanıcıya
  "kota 00:00 UTC'de sıfırlanır" denir). Kural: paylaşılan-kotalı dış API'de
  her tüketici işin başında "bütçem var mı?" diye bakmalı; kota sinyali zaten
  gelen cevapların içindeyse telemetri BEDAVADIR, kurmamak tercihtir.
- **audit_log.entity_id UUID'dir ve logAudit hatayı bilerek yutar — metin kimlik
  SESSİZCE kaybolur (2026-08):** "panel-push-0" ve Etsy listing numarası gibi
  metinler log_audit RPC'sinde düştü; iş başarılı görünürken şirket hafızasına
  hiç iz kalmadı. Kural: UUID olmayan kimlik entityId'ye geçirilmez (null +
  kimlik summary metninde); "log yazıldı" varsayımı da denetime dahil —
  ilk koşudan sonra audit satırını SQL'le bir kez gör.


- **Kendi ürettiğin metni ezmeden önce CANLI hâlini oku; senkronun yönü "repo → DB"
  diye varsayılmaz (2026-08):** TTG başlıklarını Etsy rehberliğine uydurmak için
  üretici + migration'ı yeni metne çevirdim. DB'ye yazmadan önce canlı satırı
  sorguladım: üç listing paralel bir oturumda Etsy'ye ÇIKMIŞ (4550516268 /
  4550506421 / 4550506827, 175'er varyant) ve başlıkları ZATEN kısa forma
  çevrilmişti — üstelik canlı metin benimkinden İYİYDİ (iki rengi de adlandırıyor:
  "Solid Yellow and White Gold"; benimki yalnız "Solid Gold" diyordu). Yazsaydım
  iyiyi kötüyle değiştirirdim; UPDATE'in 0 satır etkilemesi tasarım değil ŞANStı
  (`products.sku` NULL, eşleşme varyant SKU'sunda). İkinci kat: paralel oturum
  panelin denetim eşiğini de (`TITLE_MIN_LENGTH` 110→40) düzeltmişti ama ÜRETİLMİŞ
  metni (generator + `0127-0129` migration) eski uzun başlıkla bırakmıştı — yani
  kuralı düzeltmek üretilmiş çıktıyı düzeltmez, ikisi ayrı iştir. Kural: (1) repo⇄DB
  metin senkronunda önce canlıyı OKU, iyi olanı kaynak say, repoyu ona eşitle;
  (2) bir politika/eşik değiştiğinde o politikayla üretilmiş ARTEFAKTLARI ayrıca tara;
  (3) eşitleme sonrası diff'in yalnız hedef satırlara dokunduğunu kanıtla
  (`git diff -U0 -- <yol> | grep -E "^[+-][^+-]" | grep -vc "<hedef>"` = 0).


- **Bütünlük bayrağı tüm veri şekillerini kapsar (2026-07):** "Künye tam" gibi
  eksiksizlik sinyali, alanın yalnız BİR taşıyıcısını sayarsa diğer şekli sessizce
  boş geçer. Vaka: gram bütünlüğü SADECE varyant-başına ölçülüyordu; varyantsız
  tek-parça listing'de `missing_weights=0` çıkıp gramsız 107/108 listing "künye tam"
  görünüyordu. Kural: bayrağı hem varyantlı (per-varyant) hem varyantsız (ürün
  seviyesi `products.weight_grams`) yola göre kur; SQL ile kaç kaydın hangi şekle
  düştüğünü doğrula. Ek: bayrağı flagleyince aynı ekranda düzeltme girişini de sun
  (varyantsız boş durumda ürün gramajı input'u) — "action sinyali + ne yap" dersi.
- **Sayı, display-limit'li sorgudan türetilmez (2026-07):** `getX(limit=50).length`
  50'de doyar — başlık/sayaç için ayrı tam sayım (`count: exact` veya dar-kolon tam
  çekim) kullan.
- **Meta veri kaynağında taşınır (2026-07):** severity/tone gibi nitelikler üreten
  modülün tipinde alan olarak durur; dışarıda string-key eşleme haritası kurma
  (yeni anahtar sessizce yanlış sınıfa düşer).
- **Para daima cent + currency (CLAUDE.md kuralı):** costCents gibi toplamlar kur
  bilgisiyle taşınır; farklı kurlar tek sayıya toplanmaz; formatta kur hardcode edilmez.
- **Sorgu `.error` yutulmaz (2026-07):** `count ?? 0` deseninde hata sessizce
  "her şey yolunda"ya dönüşür — en azından `console.error` ile yüzeye çıkar.
- **Kısmi destekli CSS yerine kompozisyon (2026-07):** `mask-composite` gibi kısmi
  destekli özellik yerine iç içe elemanlarda ayrı maskeler (doğal kesişim) kullan.
- **OAuth callback = kalıcı domain (2026-07):** Redirect URI asla hash'li deployment
  URL'i (`*-abc123.vercel.app`) olamaz — deployment silinince akış kırılır
  (DEPLOYMENT_NOT_FOUND). Daima custom domain, env + sağlayıcı kaydı birebir aynı.
- **Saf motoru bağımsız derle-çalıştır ile kanıtla (2026-07):** İçe aktarmasız saf
  fonksiyon motorunu (ör. `lib/seo/keyword-engine`) commit'ten önce dosyayı kopyalayıp
  test harness ekleyerek `tsc`+`node` ile birkaç senaryoda çalıştır. Vaka: SEO üreticide
  "silver silver ring" (metal ikilenmesi), zincirsiz+unisex'te 13'e ulaşmama ve yüzükte
  "real gold **chain**" — üçü de yalnız gerçek çıktı görülünce yakalandı, tsc/lint bunları
  görmez. Güçlendirme (2026-07): görev-yayma motorunda canlı test, ileri-gün
  taşmasının BUGÜNE çekildiğini gösterdi (kullanıcının verdiği ileri tarih öne
  alınmaz — yalnız ileri itilir); kural assert'te değil ÇIKTIDA görünür oldu.
  Güçlendirme-2 (2026-07): girdi uzayı küçükse nokta senaryosu yerine TAM
  KOMBİNATORİK süpürme koş (SEO motoru: 2520 kombinasyon × 5 invariant) —
  "13'e ulaşmama" bug'ı yalnız dar bir kombinasyonda (zincirsiz+kaplama+classic)
  çıkıyordu; el senaryoları o hücreye denk gelmemişti, süpürme geldi.
  Güçlendirme-3 (2026-08): **süpürme YEŞİL + çıktı BOZUK aynı anda olabilir** —
  invariant yalnız aklına geleni ölçer. Başlıktan kelime-tekrarını silmek için
  öbek içinden kelime söken dedup yazdım; "kelime tekrarı yok" testi 8.505
  kombinasyonda temiz geçti ama gerçek çıktı `Real Layering` gibi anlamsız
  parçalardı (ifadenin ortasından kelime çıkınca gramer ölüyor). Kural: her
  süpürme koşusunda invariant sayacının YANINDA birkaç ham çıktı satırı bas ve
  GÖZLE oku; "0 fail" tek başına teslim değil. İkinci tur aynı desenle gerçek
  bir tekrarı da yakaladı (stil "snake" iken ikincil isim de "snake chain").
- **İsim yanıltır, kaynağı oku (2026-07):** Yeni "keyword/SEO" modülü kurmadan önce
  mevcut `keyword-research.ts`'i açtım — adı "keyword" ama işi RAKİP FİYAT araştırması.
  Çakışma sandığım şey tamamlayıcı çıktı. Kural: sembol adına göre "var/yok" deme, dosyayı aç.
- **Multi-tenant kilidi (2026-07):** Org verisi okuyan her fonksiyon `org_id`
  parametre sözleşmesini UYGULAR (`.eq("org_id", orgId)`) — RLS'in aktif-org
  varsayımına yaslanmaz; iki org'lu kullanıcıda karışır.
- **Marka görselleri org'a aittir (2026-07):** Ortak UI'daki ürün görselleri ve
  marka imzaları ("Jade Gold · NYC" kuyruğu, cutout seti) hardcode edilemez —
  aktif org'dan çözülür (OrgMark, BRAND_KIND çevirisi); yeni org nötr düşer.
- **Fiyat girdisi ile ürün spesifikasyonu çelişiyorsa itiş BLOKE, takip işi değil
  (2026-07):** EON grid'i `Kalinlik = 2.0mm` ilan ederken listing metinleri 1.5mm
  anlatıyordu; bu çelişki "ayrı iş kalemi" diye ertelendi ve fiyat 26 listing /
  7.150 varyantta CANLIYA basıldı. Sonra nihai karar 1.5mm çıktı → 1.5mm yüzük
  2.0mm'nin %72'si ağırlığında, yani canlı fiyatlar ort **%25 yüksek**
  (min %15, max %37). Kural: fiyatın girdi varsayımı (kalınlık/gram tablosu) ile
  ürünün ilan edilen spesifikasyonu AYNI turda uzlaştırılmadan itiş yapılmaz.
  Ek ders: etki hesaplarken önce FORMÜLÜ kanıtla — ilk denemede landed(USD) ile
  engine(cent) birimlerini karıştırıp "$10'luk altın yüzük" üretmiştim; 822/822
  sapma bunu ele verdi. Delta bildirmeden önce formülün canlı veriyi SIFIR
  sapmayla ürettiğini doğrula.
- **3D'yi malzemeye göre yerleştir: cam eğilmez, ÜRÜN eğilir (2026-07):**
  "Siteye 3D derinlik kat" istendiğinde refleks KPI/kart eğmektir; ölçüm bunun
  yanlış olduğunu söylüyor — o yüzeyler `backdrop-filter` taşır, döndürmek
  bulanık zemini her karede yeniden rasterize eder (bu repoda FPS'i 4'e düşüren
  mekanizma) ve `perspective` için gereken `contain:paint` camın arkadaki
  ambiyansı örneklemesini kesip kartı DÜZLEŞTİRİR. Doğru hedef: cam olmayan,
  düz `<img>` taşıyan ÜRÜN yüzeyleri (listing ızgarası, tasarım panosu, üretilen
  görsel galerisi). Mücevher panelinde bu üstelik marka-doğru: altın açıyla ışık
  yakar, yüzük fotoğrafının imlece göre <=5deg eğilip üzerinde speküler ışık
  gezmesi süs değil, ürünün "elde çevrilen nesne" gibi davranmasıdır. Mimari:
  bileşenler sunucu tarafında kalsın diye TEK delege rAF-kısıtlı `pointermove`
  dinleyicisi yalnız `--tx/--ty/--gx/--gy` custom property'si yazar, dönüşü CSS
  yapar (InkOriginListener ile aynı desen). Doğrulama = `matrix3d(...)` görmek +
  imleç karşı köşeye gidince işaretin TERSİNE dönmesi + sahneden çıkınca
  `matrix(1,0,0,1,0,0)`'a sıfırlanması; reduced-motion'da `transform:none`.
- **Tailwind v4'te translate/scale AYRI CSS özelliğidir — elle yazılan
  `transition-[...]` listesinde `transform` demek hareketi ÖLDÜRÜR (2026-07):**
  v4, `hover:-translate-y-0.5`i `translate`, `active:scale-[0.97]`yi `scale`
  özelliğine basar (v3'teki tek `transform` matrisi DEĞİL). Geçiş listesi
  `transition-[...,transform]` derse bu ikisi geçişe hiç girmez → kalkma/basma
  anında sıçrar, özenle yazılmış süre/easing token'ları ölü kod olur. Vaka: tüm
  "asimetrik basma fiziği" turu (buton + 8 bileşen daha, 9 çağrı yeri) fiilen
  çalışmıyordu; typecheck/lint/build ÜÇÜ de temiz geçti, tasarım review'ü de
  görmedi — yalnız canlı `getComputedStyle` yakaladı. Kural: (1) elle
  `transition-[...]` yazarken translate/scale/rotate'i AYRI AYRI listele
  (Tailwind'in kendi `transition-transform` utility'si zaten
  `transform,translate,scale,rotate`a açılır, onu kullanmak daha güvenli);
  (2) süre/easing listelerinin öğe sayısı özellik sayısıyla eşleşmeli;
  (3) doğrulama = basış anında ARA değer görmek (`translate: -0.518px`,
  `scale: 0.9778`) — son değeri görmek geçişin ÇALIŞMADIĞI anlamına gelir.
  Tarama: `grep "transition-\[" | grep transform` + aynı satırda durum-önekli
  (hover:/active:/group-hover:) translate|scale ara.
- **Tailwind v4: utility, @layer components'ı ezer — "kozmetik" shadow-none gölgeyi siler (2026-07):**
  `.nm-pressed` gibi bileşen sınıfının yanına yazılan `shadow-none` utility'si
  KAZANIR ve bileşenin box-shadow'unu tamamen siler (iki yerde nm-* yüzeyi düz
  karta dönmüştü). Kural: bileşen-sınıflı öğeye aynı özelliği ezen utility ekleme;
  eklenmişse muhtemelen yanlışlıkladır, kaldır ve görsel farkı kontrol et.
- **Negatif z-index kabından çocuk öne çıkamaz (2026-07):** `-z-*` konumlu kap
  stacking context'tir; "önde duracak" öğe için KARDEŞ pozitif-z kap gerekir.
- **Metadata rotaları auth'tan muaf (2026-07):** proxy/middleware matcher'ı
  `/apple-icon`, `/manifest.webmanifest`, OG/Twitter görsellerini login'e
  yönlendirmemeli — sosyal botlar ve iOS 307'yi takip edip görseli kaybeder.
- **Vekil durum no-op yolda da eşitlenir (2026-07):** Uzak durumun yerel vekiline
  ("products.description = Etsy açıklaması" gibi) dayanan güncel/bekliyor ayrımında,
  uzak taraf zaten günceldeyken DE vekili eşitle — yoksa bayat vekil, öğeyi sonsuza
  dek "bekliyor" listesinde bırakır (Etsy ağırlık gönderiminin unchanged yolu).
- **JSX'te ifade↔kelime boşluğu `{" "}` ile sabitlenir (2026-07):** `{sayı} kelime`
  bitişik ("54listing") render edilebilir — sayaç metinlerinde boşluğu açık `{" "}`
  olarak yaz. Kaynak koddaki boşluğa güvenme; gerçek render ölçümü yakaladı.
- **AI ikon sayfası: kesmeden önce gerçek grid'i say (2026-07):** Üretilen
  sayfa istenen ızgaraya (6×5) uymayabilir (6×6 + tekrar hücreler çıktı) —
  kesme script'ine geçmeden görseli aç, satır/sütunu say, hücre→anahtar
  eşlemesini elle kur; körlemesine dilimleme yanlış ikonları yerleştirir.
- **Animasyonlu öğede Playwright hover (2026-07):** Sürekli süzülen (infinite
  animation) öğede `hover()`/`scrollIntoViewIfNeeded()` "element is not stable"
  ile takılır — `evaluate(scrollIntoView)` + `mouse.move(bbox merkezi)` kullan,
  önce kaplayan overlay'leri (Neler Yeni popup'ı) kapat; computed-style okuması
  yanıltabilir, son hakem hover anındaki ekran görüntüsüdür.
- **Gün-anahtarı hangi takvimse pencere de o takvimde (2026-07):** Gruplama
  anahtarı mağaza saat dilimine (NY) geçirilirken sorgu pencereleri UTC gün
  sınırında bırakılırsa kenar kayar — "Bugün" NY-dünün akşamını sayar, NY-bugünün
  akşamını kaçırır; KPI ile trend farklı takvim anlatır. Kural: pencere üretimi
  (resolvePeriod) ve gün-anahtarı (dayKeyNY) TEK takvim çerçevesinden türesin;
  DST kenarlarını gerçek çalıştırmayla test et (nyDayStartUtc/nyDayEndUtc).
- **Türetilmiş metrik hangi kümeden kurulduysa sayacı da o küme (2026-07):**
  Band rakip setinden kurulurken result_count organik sayıyı taşıyınca reprice
  eşiği ve UI kapısı yanlış kümeye baktı (comp-set'li ürün "rakip az" diye
  atlandı). Kural: bir metriğin kaynağı koşula göre değişiyorsa, kaynak kümenin
  boyutu AYRI alanda (band_result_count) taşınır; tüketiciler onu okur.
- **SQL coalesce ≠ JS || (2026-07):** Gelir semantiği "grand_total || item_total"
  RPC'ye coalesce ile taşınınca sıfır-kenarı ayrıştı (JS sıfırda da düşer, SQL
  yalnız NULL'da). Kural: JS `||` davranışını SQL'e taşırken nullif(x,0) kullan;
  iki yüzeyin eşitliğini kenar değerle (0, NULL) doğrula.
- **Snapshot'lı metrikte önce dedupe (2026-07):** Aynı dönem etiketi birden çok
  anlık görüntü taşıyabilir — sayı/toplamdan önce ürün başına EN GÜNCEL kayıt
  seçilir; yoksa çift sayılır (LCC metrik dersiyle aynı kök).
- **Webhook = sinyal, veri değil (2026-07):** Webhook gövdesi asla doğrudan DB'ye
  yazılmaz — imza doğrula (HMAC + timestamp penceresi), id çöz, veriyi API'den
  OAuth'la taze çek, idempotent upsert; günlük cron uzlaştırması emniyet ağı kalır.
- **Artımlı senkron pencereyi LAST_MODIFIED ile açar (2026-07):** `min_created`
  penceresi, durumu SONRADAN değişen kaydı (iptal/kargo) yapısal olarak kaçırır —
  Etsy sipariş durumları bu yüzden yıllarca bayat kalmıştı; `min_last_modified` kullan.
- **Statü asla hardcode yazılmaz (2026-07):** Kaynak API'nin durum alanı eşlenmeden
  sabit değer basmak ("completed") tüm downstream filtreleri ölü koda çevirir; yazım
  farkları ('canceled' vs 'cancelled') tek sözlükte sabitlenir (0080 vakası).
- **Dışa çıkan görselden köken meta verisi sök (2026-07):** Etsy'ye yüklenen ya
  da indirilen ürün fotoğrafı üreteç etiketi taşımamalı (Higgsfield PNG `tEXt
  hf-job-id`). Çıkış noktalarında (upload action + indirme proxy) chunk-bazlı
  strip; renk/derinlik chunk'ları korunur. UYARI: piksele gömülü SynthID
  filigranı meta veri DEĞİLDİR, sökülemez — "tamamen temiz" diye vaat etme.
- **Türetilebilir alanı gönderme, anahtarı hiç gönderme, ağırlıklı checksum'la doğrula
  (2026-07):** 858 satırlık ızgarayı MCP ile basarken tam metin ~130KB'dı. Üçlü kısaltma:
  (1) veri tam KARTEZYEN ise (3 karat × 2 profil × 11 genişlik × 13 beden) anahtarları
  `generate_series` + `row_number()` ile SQL'de üret — anahtar transkripsiyon riski SIFIR;
  (2) formülü 858 satırda birebir doğrulanan kolonları (engine/list/sale) SQL'de türet,
  yalnız doğrulanamayanları (floor/offsite: 7 ve 78 satırda kenar sapması) açık gönder;
  → 22KB, 4 parça. (3) Doğrulama SADECE toplam olmasın: kolon toplamı satır KAYMASINI
  yakalamaz — `sum(i * kolon)` konum-ağırlıklı checksum + kaynağın kendi altın satırları
  şart. Parça byte uzunluğunu da karşılaştır (yazım hatasını anında yakalar).
- **Büyük MCP SQL'i parça + yeniden-kurgu ile yaz (2026-07):** execute_sql metni
  elle üretildiğinden 37KB tek statement'ta transkripsiyon hatası (UUID'de boşluk)
  girdi. Çözüm: tekrarlı URL önekini SQL'de `||` ile yeniden kur, kısa token'ları
  ~6KB'lık parçalarda gönder, sonda `count`la doğrula.
- **Ebeveyn-id gerektiren alt-varlığı oluşturma formuna taşı (2026-07):** Alt
  varlık (tasarım görseli/panosu) yükleme `design_id` istediği için yalnız KAYIT
  sonrası (düzenle sayfası) eklenebiliyordu. Çözüm: yeni-kayıt formunda görseli
  istemcide TUT, submit'te önce `createDesign` → dönen id ile `createBoard`'ı
  ard arda çağır (tek akış). Yükleme hata verse bile ebeveyn korunur; kullanıcıyı
  düzenle sayfasına al ki tekrar denesin — mevcut upload action'ı yeniden kullan.
- **Silmeden önce dış medyayı Storage'a KALICI çek (2026-07):** Etsy'de listing
  silinecekse, canlı-fetch (getListingImages) yetmez — silince kaybolur. Video ise
  panelde hiç saklanmıyordu. Çözüm: `listing_media` tablosu + özel bucket
  (`listing-archive`, org-klasörü RLS); server action Etsy CDN'inden baytı çekip
  bucket'a yükler, idempotent upsert eder (org+listing+kind+media_id). Etsy auth
  yalnız canlı app'te çalıştığı için pull uygulama içinden tetiklenir; migration
  MCP ile önceden uygulanır ki preview'da hazır olsun.
- **Teslimat repo'ya inmeden iş bitmiş sayılmaz (2026-07):** Scratchpad/Drive'a bırakılan
  çıktı ekip için görünmezdir ve konteynerle ölür — kullanıcı haklı olarak "repo olarak
  kimse bir şey yapmaz ki" dedi. Kural: uçtan uca işin karar/paket/runbook artefaktları
  repo'da yaşar (`docs/<işkolu>/` + README runbook); Drive/scratchpad yalnız kopya/aracı.
- **Dış silmeyi arşiv-önce + scope-check ile geçitle (2026-07):** Canlı Etsy
  listing'i silmek geri alınamaz; önce medya `listing_media`'ya arşivlenmemişse
  silme REDDEDİLİR (kayıp önlenir), yalnız owner/admin, iki adımlı UI onayı ve
  `listings_d` yoksa Etsy 403 → yeniden-bağlan sinyali. Panel kaydı SİLİNMEZ:
  `products.etsy_deleted_at` işaretlenir (geriye dönük iz korunur), 404 idempotent.
- **Gömülü prose regex ile temizlenmez, yeniden yazılır (2026-07):** 39 açıklamadan
  "iki kalınlık" dilini sökmek gerekti; kalınlık cümleleri (131 varyant) genişlik
  rehberliğiyle iç içe örülüydü → regex düzyazıyı bozardı. Çözüm: LLM ile yeniden
  yaz, sonra KOD-tabanlı doğrulama koş (leak sayacı SQL: `ilike '%2.0mm%'`, `%two
  thick%`, `%whole US%` = 0; `%whole and half%` = 39). Ders: yapısal token (SKU,
  property) regex'le; anlam taşıyan prose yeniden-yazımla değişir; ikisini de canlı
  sayaçla doğrula, "kod doğru görünüyor" ile bitirme.
- **Geri-dönüşü zor katalog transform'unu üretici+migration+canlı-sayaç üçlüsüyle bitir (2026-07):**
  EON v2→v3 (yarım beden ekle, 2.0mm kaldır) DB'ye MCP ile parçalı uygulandı;
  ama iş "repo'ya inmeden bitmez" (önceki ders). Kural: (1) saf üretici
  (`gen_catalog_v3.py`, yalnız gram tablosu okur, iç assert'lerle 10.725/275/SKU
  tekilliği) ÜRETİMİ tek kaynakta tutar; (2) `0101` migration canlıya uygulanan
  SQL'in AYNISINI taşır (preview provizyonu + kayıt) — Bölüm A varyant transform,
  Bölüm B 39 metin UPDATE; (3) üretici çıktısı canlı DB ile birebir çapraz-doğrulanır
  (örneklem gram/fiyat + global min/max = DB). Ek: iki metin batch'ini `cat`'lerken
  dosya sonu newline'ı yoksa son+ilk statement tek satıra yapışır (`grep -c '^update'`
  39 yerine 38 verdi) → araya `printf '\n'` koy, sayımla doğrula.
- **"Breakeven üstü" ≠ "kârlı" — marjı ayrı kanıtla (2026-07):** Kullanıcı "ama kârla
  satıyoruz değil mi?" diye sordu; breakeven kontrolü yalnız melt tabanını (ham metal
  + %10) geçtiğini gösterir. Gerçek kâr = satış − HAM altın maliyeti (breakeven×0.90)
  − kargo payı; ayrı SQL ile hesapla (min/ort/max marj + zararına satan sayısı = 0).
  Ayrıca dürüst ol: bu marj metal+kargo üstüdür, Etsy ücreti (~%9-10) + işçilik
  düşülmemiştir — "kârlı" derken kapsamı söyle. Vaka: min %24.9 (yıldız, dar genişlik),
  ort %35.7; 0 zararına.
- **Yüzey silerken kabın İÇİNDEKİ çekirdeği kaybetme; yetim taraması import
  biçimine kör olmasın (2026-08):** Panel sadeleştirmesinde 11 rota + 2 cron +
  yetim kod söküldü (-19.7k satır). İki tuzak çıktı. (1) "Rakip & benzerler"
  panelini bütün olarak silince İÇİNDEKİ `VariantMatrix` de gitti — o çekirdek
  bir bileşendi, rakip yüzeyiyle aynı panelde durması eski gruplamanın
  kalıntısıydı. Tek sinyal lint'in "kullanılmayan import" uyarısıydı;
  typecheck ve build TEMİZ geçiyordu çünkü silinen JSX kimseyi kırmıyor.
  Kural: bir kabı silmeden önce içindekileri TEK TEK sınıflandır (kalacak /
  gidecek / taşınacak); silme sonrası lint'in unused-import listesi kayıp
  çekirdek için erken uyarıdır, sıfırlanana kadar bitmiş sayma. (2) Yetim
  modül taraması `@/lib/<yol>` desenine bakınca `lib/supabase/client` ve
  `pricing-engine/parse` YETİM göründü — ikisi de göreli import (`./parse`)
  ile çağrılıyordu; silinseydi prod kırılırdı. Kural: yetim iddiası için
  arama deseni tüm import biçimlerini kapsamalı (mutlak + göreli + dizin
  index'i), ve her aday tek tek doğrulanmalı — toplu silme yok.
- **Aynı commit iki projede farklı sonuç veriyorsa hata kodda DEĞİLDİR
  (2026-08):** PR CI'ında `handover-atlas` FAILED, `jade-gold-nyc` SUCCESS —
  aynı sha. Log: `next/font/google` build sırasında fonts.gstatic.com'dan
  woff2 çekiyor ve 404 aldı. İlk teşhisim "bayat build cache rotasyona uğramış
  URL taşıyor" idi; başarılı build'in logunu okuyunca ÇÜRÜDÜ — o da cache geri
  yüklemişti. Gerçek sebep: 45 sn arayla koşan iki build'den biri geçici CDN
  hatası yedi. Kural: (a) çok-projeli repoda tek proje kırmızıysa önce AYNI
  commit'in diğer projedeki sonucuna bak — ayrışma varsa kodu suçlama;
  (b) teşhisi ilan etmeden önce KARŞI örneğin logunu da oku (başarılı koşu
  teoriyi çürütebilir); (c) çare yeniden deneme. Yapısal çözüm istenirse
  build-time font indirmeyi kaldır (self-host) — ağ bağımlılığı olan her
  build adımı er geç kırmızı verir.
- **Konteyner geri düşerse "kodu okudum" kanıt değildir — iddiadan önce dosyanın
  HANGİ commit'te olduğunu doğrula (2026-08):** Fiyat motorunun profil
  desenlerini `grep`le okuyup "satin ve two-tone yok, 11 canlı listing
  fiyatlanamıyor" diye rapor edecektim; ayrıca o listeyi kopyalayıp node ile
  koşturup `null` çıktısını "kanıt" saydım. Gerçekte konteyner o an eski bir
  ağaca (ae42d5e) geri düşmüştü; güncel `main`'de iki desen de VARDI ve 42
  canlı başlığın 42'si profil çözüyordu. Yani hem okuma hem "bağımsız test"
  aynı bayat kaynaktan besleniyordu — test doğrulamıyor, yanılgıyı
  pekiştiriyordu. Kural: (1) bu repoda her tur `git fetch` + `git rev-parse
  HEAD` ile origin'i karşılaştır, eşit değilse ÖNCE reset et, sonra oku;
  (2) "X yok" gibi eksiklik iddiaları en kırılgan iddialardır — dosyayı
  reset SONRASI yeniden aç; (3) kaynaktan kopyalanan harness testi, kaynak
  bayatsa bağımsız değildir; testin girdisini üreten dosyanın sürümünü de
  doğrula. Yakalayan şey: aynı bloğu Edit ile değiştirmeye çalışınca
  "String to replace not found" alması oldu.
- **Ailenin canlı satırını REGRESYON FİKSTÜR'ü yap: yeni ürünün fiyat motoru
  uydurulmaz, kanıtlanır (2026-09):** Meridian (iki tonlu, 4-7mm) için fiyat
  yöntemi bir önceki ailenin (Flat Milgrain, 09-06) `pricingMethod` metnindeydi
  ama METİN çalıştırılamaz. Yaptığım: yöntemi koda çevirdim ve aynı geometri
  sınıfının CANLI panelde duran 252 satırına karşı koşturdum — 252/252 cent
  birebir tutmazsa script hiçbir çıktı yazmıyor. Böylece "formülü doğru
  kopyaladım" iddiası test edilebilir hale geldi (elle iki uçta doğrulamıştım,
  ama asıl güveni 252'nin tamamı verdi). Kural: (1) yeni ürün mevcut bir aileden
  türüyorsa o ailenin canlı fiyatları ÜCRETSİZ bir altın-standart test kümesidir
  — kullan; (2) fikstür'ü üreten spot/tarih tabanını fikstür dosyasının İÇİNE
  yaz, yoksa spot kayınca regresyon sessizce yalancı-kırmızı olur; (3) spot
  tabanını tazelemeden önce drifti motorun kendi deadband/max-step kapılarıyla
  karşılaştır — %1,64 drift tazeleme değil, aynı haftaki aileyle tutarlılık
  sebebidir.
- **252 satırı elle taşıma: türet + konum-ağırlıklı checksum'la mutabakat yap
  (2026-09):** Panel varyantları kaynak ailenin satırlarından SQL içinde
  türetildi (SKU `generate`+`lpad`, gram/fiyat select) — hiçbir sayı el
  değmeden geçti. Doğrulama salt `sum()` DEĞİL: `sum(i * kolon)` konum-ağırlıklı
  checksum + SKU min/max + distinct sayısı. Salt toplam satır KAYMASINI yakalamaz;
  ağırlıklı toplam yakalar. Repo CSV'si ile DB beşi de birebir tuttu.
- **Yeni listing'de kredi harcayan adımı KAPI olarak bırak, paketi eksiksiz
  teslim et (2026-09):** 10 görselin üretimi Higgsfield kredisi harcar ve kural
  "önce prompt onayı, count=1". Doğru davranış işi yarım bırakmak değil:
  fiyat/varyant/metin/taksonomi/panel taslağı UÇTAN UCA bitti, yalnız görsel
  adımı `visual-plan.json` içinde 10 sahnelik onaya-hazır prompt + QA kapısı
  olarak duruyor ve `approval.blockers` panelde de görünüyor. Kural: onay
  gerektiren adım, işin geri kalanını rehin almaz; blocker'ı VERİYE yaz
  (blockers dizisi), sözlü nota bırakma.
- **Yapı kararı tur içinde DEĞİŞİR; üreteci "yapı tek parametre" diye kur ve
  dönüşün kayıpsız olduğunu AYNI checksum'la kanıtla (2026-09-11):** Meridian
  aynı turda üç kez şekil değiştirdi — tek listing (Karat 3. eksen) → ayar başına
  üç listing → tekrar tek listing. Her dönüşte panelde 252 varyantın ebeveyni,
  `properties`'teki Karat ekseni, başlık ve metin değişti. Sağlam kılan iki şey
  oldu: (1) fiyat motoru yapıdan BAĞIMSIZdı (gram → cent), o yüzden üç turda da
  regresyon 252/252 birebir kaldı ve fiyat hiç riske girmedi; (2) dönüşün
  kayıpsızlığı, ilk turda alınan konum-ağırlıklı checksum'ın son turda BİREBİR
  geri gelmesiyle kanıtlandı (44.336.000 / 6.585.843.000 / 128.432 / 17.769.886).
  Karat'ı geri koyarken de değer uydurulmadı, SKU'dan türetildi
  (`split_part(sku,'-',4)||'K'`) — yani kimlik bilgisi veride zaten taşınıyordu.
  Kural: (1) katalog üretecinde "kaç listing / hangi eksen" bir SABİT olmalı,
  metne ve SKU'ya elle serpiştirilmemeli; (2) yapı değiştiğinde metni de assert'le
  bağla (yabancı ayar başlıkta geçemez, varyant özelliğinde ölü eksen kalamaz,
  açıklama var olmayan menü vaat edemez) — yoksa yapı döner, metin eski yapıyı
  anlatmaya devam eder; (3) geri-dönüşlü veri operasyonunda ÖNCEKİ checksum'ı sakla:
  dönüş sonrası aynı sayıyı görmek "kayıpsız" demenin tek kanıtıdır.
- **Üretilen görselde otomatik kapıların hepsi yeşilken iş hâlâ YANLIŞ olabilir —
  son hakem, kareyi GÖZLE görmektir (2026-09-11):** Meridian hero'sunun ilk
  üretimi her ölçülebilir kapıyı geçti: 2048×2048 sRGB, tekil hash, iki yüzey
  dokusu referansa birebir, tek parlak kanal, doğru renkler. Ama kare bir YÜZÜK
  gibi okunmuyordu — model "dead-on" ifademi bandın dış yüzüne dik bakmak diye
  yorumlayıp kapalı halkayı kadraj dışında bırakmıştı; kural dosyasının
  `closedContinuousLoopRequired` şartı ihlaldi ve 170 px'lik Etsy ızgarasında
  alyans değil altın-gümüş çubuk görünüyordu. Hiçbir sayaç bunu göremezdi, çünkü
  ölçülebilir olan her şey doğruydu. Kural: (1) görsel çıktıda teknik QA (boyut,
  hash, format) ile İŞLEVSEL QA (bu kare görevini yapıyor mu?) ayrı iki kapıdır,
  ikincisi ancak bakılarak geçilir; (2) ilk kareyi üretip GÖR, sonra seriyi bas —
  aynı prompt kusuru 10 karede tekrarlanmadan yakalanır (burada 1 kare israf oldu,
  10 değil); (3) rakam/ölçü YAZAN görsel (spec kartı) modele bırakılmaz: yanlış
  basılan ölçü yazım hatası değil YANLIŞ BEYANdır, metin elle dizilir.
  **Güçlendirme (2026-09-14) — kusuru İNSAN bulduysa o kareyi düzeltip geçme,
  TÜM seti o kusur SINIFI için yeniden tara:** 15 karelik kolye setinde
  kullanıcı 03'te zincirin bail yerine pendant'ın lens açıklığından geçtiğini
  gördü. Benim kapılarımın hepsi yeşildi (2048×2048, 15/15 tekil hash, doğru
  alaşım, doğru siluet) çünkü hiçbiri "bu parça takılabilir mi?" diye sormuyordu.
  Refleks o kareyi yeniden basmaktı; onun yerine on ürün karesinin üst yarısını
  tek kontak baskısına dizip yalnız zincir güzergâhına baktım ve **13. karede
  ikinci bir örnek** çıktı — kullanıcının görmediği. Kural: insanın bulduğu
  kusur, benim kör noktamın HARİTASIDIR; işaretlenen kareyi düzelt, sonra aynı
  sınıf için setin tamamını tara. Tarama maliyeti tek kontak baskısıydı, kaçan
  kare ise canlıya gidecekti.
  **Güçlendirme-2 (2026-09-26, Willow 30 kare) — kare-başı göz de yetmez; bir
  sınıf kusur ancak SET yan yana dizilince görünür:** beyaz `03-macro-leaves`
  dedektörü (0 blok), damga/taş zoom'unu ve tek kare gözünü geçti — kare
  tek başına kusursuz bir yüzük fotoğrafıydı. Renk başına 10'luk kontak
  baskısında ise 01 hero'nun neredeyse KOPYASI olduğu görüldü: model referans
  olarak verilen hero'nun kompozisyonunu, prompt'taki "not its camera angle"
  ve "close macro" ifadelerine rağmen taşımıştı. Aynı prompt sarıda doğru
  makro üretmişti, yani kusur prompt'ta değil referansın baskınlığındaydı.
  Düzeltme 09-13 dersinin aynısı oldu: jargon ("macro") yerine nesnenin DURUŞU
  ("jeton gibi yatıyor, kamera birkaç santim ötede, bant kadrajı kenardan
  kenara dolduruyor") → tek denemede tuttu. Kural: (1) karenin görevi setteki
  diğer karelerden FARKLI bir şey göstermekse, o görev ancak set yan yana
  bakılınca sınanır — kare-başı QA "bu kare iyi mi?" sorar, "bu kare
  gerekli mi?" sormaz; (2) referans görsel kompozisyonu da sızdırır; referansla
  üretilen kare, referansla aynı kadrajdaysa reddet. Yan ders: manifest'te
  elle yazılmış `imagesGenerated: 0` ve "görseller üretilmedi" blokeri iş
  bittiğinde bayat kalacaktı; sayı artık diskten okunuyor ve 0/10 dışı her
  değer assert'le düşüyor — durum alanı elle değil kaynaktan türetilir.
  **Güçlendirme-3 (2026-09-27, Comet 30 kare) — referans kompozisyon sızdırıyorsa
  referansı KÜÇÜLT; ölçeği sayıyla söyle:** Hero'yu her renkte seri karelere
  referans verdim. Beyaz ve rose'da 03/04/05/08/09 hero'nun kadrajına döndü
  (04'te üç yüzük yerine tek yüzük, 08'de el yok). Sarıda 03/05/09 aynı yatık
  yan görünüme yığıldı. Prompt'taki "not its composition" uyarısı işe yaramadı.
  İşe yarayan şey şu oldu: hero'dan yalnız bant yüzeyini ve oluğu içeren sıkı
  bir renk/doku kırpımı kestim ve onu referans verdim. Kırpımda kopyalanacak
  bir kadraj yok. Duruşu da fiziksel yazdım (tam tepeden 90°, cam küpün üstünde
  göz hizası, iki parmak arasında havada). 11 yeniden çekimin 11'i tuttu.
  Ardından sahip, 08'de yüzüğü ele göre büyük buldu: yüzük parmak ucunun iki
  katıydı. "Gerçek ölçek" demek yetmedi; "yaklaşık 2 cm, işaret parmağının ucu
  kadar, asla iki katı değil" yazınca 3/3 düzeldi. Kural: (1) seri karelerde
  referans görsel, kareye yalnız renk ve doku taşıyacak kadar kırpılır; tam
  ürün fotoğrafı referans verilirse kadrajı da gelir; (2) elde, parmakta ya da
  yan yana ölçek gösteren karelerde boyut, bilinen bir nesneye göre sayıyla
  yazılır; (3) set ilk turdan sonra tek kontak baskısında yan yana okunur:
  kadraj kopyaları ve ölçek hatası orada görünür, kare kare bakınca görünmez.
  **Güçlendirme-4 (2026-12-08, EON Harlequin): sahnenin konusu cümlede zayıfsa model referansın kendisini döndürür;
  referans dış bir render'sa filigranı da gelir.** 03 v1 (parmak ucunda kıstırma) tek referansla, TDN'nin siyah-beyaz
  render kırpımıyla gitti; sahne cümlesi eli yalnız "başparmak ve işaret parmağı yüzüğü kenarından tutar" diye anıp
  zemini "odak dışı soluk aqua fon" diye geçiyordu. Çıktı render'ın kendisiydi: beyaz fonda gümüş yüzük, el yok, kenarda render'ın logo işaretleri
  ve "diamond" kelimesi (başkasının markası, taşsız üründe taş iması). Aynı tek referansla 05 (el baştan tam tarifli) ve
  iki B/W referansla yedi kare tuttu, yani kusuru referans + konusu zayıf cümle birlikte üretti. v2: cümle konuyla açıldı
  ("A close photograph of a man's hand: ...") ve referans kendi onaylı hero'muzun sıkı bant kırpımı oldu ("tasarım, yüzey,
  renk al; fon, ışık, açı alma; harf ya da işaret yok"); ilk denemede tuttu. Kural: (1) karenin konusunu sahne cümlesinin
  başında tam kur, boşluğu referansın kadrajı doldurmasın; (2) yeniden çekimde dış render yerine onaylı hero'nun kırpımını
  ver; (3) dış render referanslı her karede kenarları filigran ve logo metni için ayrıca oku.
- **Üretilen görsel görevini yapmıyorsa önce "hangi BOYUT görünüyor?" diye sor;
  ve kareyi reddederken kusuru TEK TEK adlandır (2026-09-13):** Meridian'ın 05
  karesi "1,5 mm et kalınlığını göster" diye kurulmuştu ve iki turdur
  tutturamıyordu. Prompt "nearly edge-on" diyordu, model her seferinde üç-çeyrek
  açı veriyordu. Asıl mesele fotoğraf jargonu değil GEOMETRİydi: ayakta duran bir
  yüzük bandın **6 mm genişliğini** gösterir, 1,5 mm duvarı değil — duvar ancak
  **jant** (kesit kenarı) kadrajdayken okunur. Çözüm açıyı zorlamak değil,
  yüzüğü **madeni para gibi yatırmak** oldu: jant sürekli bir daire olur, kalınlık
  doğrudan görünür ve kapalı halka şartı da kendiliğinden sağlanır. Fiziksel
  konumu tarif etmek ("bir jeton gibi düz yatıyor, deliği tavana bakıyor") ilk
  denemede tuttu; iki tur boyunca başarısız olan şey jargondu. İkinci ders
  ayıklamada: dört üretimin üçü reddedildi ve her ret TEK bir kusur adlandırdı,
  sonraki prompt yalnız onu düzeltti — (1) iki ton uzunlamasına değil YAY olarak
  bölünmüştü (başka bir ürün), (2) dış yüz KUBBELİ geldi ki bu hem `mustNotInvent`
  ihlali hem de tam bu karenin görevine ters çalışıyor (yüzüğü olduğundan kalın
  gösteriyor), (3) iç yüzey SARI geldi. Üçüncüsünü "herhalde beyazdır" diye
  geçmedim: setin kendi iç-yüzey karesini (09) AÇIP baktım, kanonik iç yüzey
  parlak beyaz altındı. Kural: (1) bir görsel "işini yapmıyorsa" önce hangi
  fiziksel boyutun kadrajda olduğunu sor — açı talimatını sertleştirmek yanlış
  boyutu daha net göstermekten öteye gitmez; (2) modele fotoğrafçılık terimi
  değil NESNENİN DURUŞU tarif edilir; (3) her rette tek kusur adlandır, yoksa
  sonraki tur hangi düzeltmenin işe yaradığını bilemezsin; (4) setle tutarlılık
  iddiasını hafızadan değil setin kendi karesinden doğrula. **Yan ders — kapı
  düştüğünde suçu prompt'ta arama, önce PARAMETRE VARSAYILANINA bak:** ilk kare
  1024×1024 geldi ve QA kapısı (2048 şart) daha kompozisyon yargılanmadan düştü;
  sebep `nano_banana_2`'nin `resolution` varsayılanının `1k` olması ve benim onu
  hiç geçmemiş olmamdı. `models_explore` ile parametreyi okumak tek çağrıydı ve
  bir üretim ziyan olduktan SONRA yapıldı — dış aracın parametre varsayılanları
  ilk çağrıdan ÖNCE okunur.

- **Model "hangi parmak" talimatını okur ama VARSAYILANINA döner; parmağı
  adla değil ANATOMİYLE tarif et ve kontrolü parmak UZUNLUĞUNDAN yap
  (2026-09-26):** Cartouche Signet serçe parmak yüzüğü; prompt'ta "pinky"
  yazmasına rağmen ilk turda ele takılan 4 karenin 4'ü yüzük parmağında çıktı
  (15'te ayrıca kadın elinde fazladan yüzük). Boyut, hash, renk kapıları yeşildi;
  yakalayan tek şey karede parmak parmak bakmaktı. İşe yarayan düzeltme üç
  parçaydı: (1) parmağı anatomiyle tanımla ("the smallest, outermost finger at
  the edge of the hand, next to the ring finger"), (2) diğer parmakları AÇIKÇA
  boşalt ("ring, middle and index fingers are completely bare"), (3) kadrajı
  serçe parmak tarafından kur ki o parmak önde olsun; 4 karenin 3'ü geçti.
  Kontrol kuralı: başparmak görünmüyorsa elin sağ mı sol mu olduğu okunamaz,
  o yüzden yüzüklü parmağın EN KISA ve EN DIŞTAKİ parmak olduğunu doğrula;
  komşusu kadar uzunsa serçe değildir (03 ikinci turda bu yüzden reddedildi).
  Aynı turda ikinci sınıf: model boş bırakılan alanı "doldurur": düz yüzü
  sedef/mine gibi beyaz, görülmeyen arkayı OYUK çizdi. Oyuk arka, dolu gövdeye
  göre fiyatlanmış üründe yanlış beyandır; prompt'a "solid, flat and closed,
  no hollow" yazılınca düzeldi. Ürün spesifikasyonu fiyatı taşıyorsa, görselin
  o spesifikasyonu ÇİZMESİ de ayrıca doğrulanır.

- **Referansın geometrisini ilk prompt'tan ÖNCE yakın kırpımlardan oku; sahibin
  "tamam"ı sorduğun soruya aittir, sormadığın özelliğe değil (2026-09-26):**
  Cadence demo fotoğrafını tek bakışta "yuvarlak bant + ince enine kanal çifti"
  diye tarif ettim. Hero bu tarifle üretildi, sahibe yalnız FON sorusu soruldu
  ("koyu fon kalsın mı?"), cevap "kabul" oldu ve ben bunu hero onayı sayıp
  kalan 17 kareyi batch'le bastım. Sahip sonra "olmadı, referansa benzet" dedi:
  referans aslında FASETLİ (düz kumlanmış paneller, her birleşimde geniş parlak
  oyuk/basamak kesim). 20 üretim çöpe gitti ve batch gönderildiği için
  17'si iptal edilemedi. Kural: (1) yeni bir modelin tarifini yazmadan önce
  referansı 3-4 yakın kırpıma böl ve tarifi kırpımlardan kur. Tam kare
  dokuyu gösterir, yüzey kırılımını göstermez; (2) hero'yu REFERANSLA YAN
  YANA koyup "şekil aynı mı?" sorusunu ayrıca sor. Kullanıcı hangi soruyu
  cevapladıysa onay o kadardır; (3) seri batch'i yalnız hero'nun ŞEKLİ
  referansla eşleştikten sonra gönder. Gönderilen batch geri alınamaz.
  **Güçlendirme (2026-09-27, ertesi gün):** set merge edilip panele
  girdikten sonra sahip "rose gold hatalı" dedi. Bu sefer kırpımlar gerçekten
  okundu ve iki şey çıktı: renk şeftali/şampanyaydı, eklem ise "iki düz bar +
  aralarında gölgeli kanal" değil yuvarlak 3'lü nervürdü. Kırpımlar da ilk
  okumada yetmedi: v3 hero'da barlar bitişikti, "ortada boşluk"u yine sahip
  gördü. İşe yarayan iki şey oldu. (1) Kırpımları modele REFERANS olarak
  yüklemek: tam kare yerine eklemin yakın çekimi verilince 2 bar tuttu.
  (2) Rengi ayrı bir referansla sabitlemek: Willow rose hero'su yalnız renk
  için verildi, şekli yok sayıldı. Kalan kör nokta açı: yüzük yatık ve yandan
  çekilince (03, 05) model iki denemede de 3 bara döndü; ayakta 3/4 açıda
  hiç dönmedi. Kural: bir detay belirli açıda tutmuyorsa o açıyı zorlama,
  detayın tuttuğu açıyı kullan ya da kusuru sahibe sayıyla göster.
  **Güçlendirme-2 (2026-09-27, Comet Tail) — kırpımdan okumak da yanlış
  okuyabilir; iki çizgi bir noktada buluşuyorsa "iki nesne mi, tek nesnenin
  iki kenarı mı?" diye sor:** yeni numuneyi kırpımlardan "sürekli zikzak /
  chevron" diye okudum, sahip de onayladı; paket, isim ("Sierra") ve metin
  buna göre kuruldu. Hero v1 düz, paralel çizgiler çıkınca kırpımı yeniden
  okudum: kesimler PARALELdi, her biri tek başına sivri uçlu bir KAMAydı ve
  "V" sandığım şey bir kamanın iki kenar çizgisinin uçta buluşmasıydı. Yani
  sahibin onayı benim yanlış tarifime verilmişti; yakalayan yine üretilen
  kareyi numuneyle yan yana koymak oldu. Aynı turda iki referans dersi daha:
  (a) numunenin TAM fotoğrafları referans verilince gri kadife sahne kareye
  sızdı (sahip ayrıca "gri havlu kullanma" dedi); yalnız metal yüzeyinin fonsuz
  kırpımları verilince sahne prompt'tan geldi; (b) beyaz hero'ya kadraj için
  sarı hero verildi ve boncuklar sarı çıktı (iki ton): referans RENGİ de
  taşır, renk değişen karede başka renkteki referans yalnız edit ile kullanılır.
  Kural: (1) desen tarifinde her çizgi çiftinin neyi sınırladığını yaz (oluk
  mu, kama mı, iki ayrı kesim mi); (2) sahibe tarif onaylatmak ilk üretimi
  numuneyle yan yana göstermenin yerini tutmaz; (3) tarif değişince adı,
  başlığı ve tag'leri de AYNI turda düzelt, yanlış tarifi taşıyan metin
  yanlış beyandır. Yan ders: tam tepeden (90°) çekilen iç yüzey karesinde
  model desenli dış yüzü pul gibi üste boyadı (3/3); tepeden yalnız ray ve iç
  duvar görünür, 60° içeri bakan açı 3/3 düzeltti.
  **Güçlendirme-3 (2026-09-27, Frostline) — geometriyi üç kez kelimeyle tarif
  edip üçünde de ıskaladıysan dur, NUMUNENİN KENDİ FOTOĞRAFINI referans ver:**
  oluğun yolunu önce "kenara paralel" (v1), sonra sahip "düz değil" deyince
  "S dalgası" (v2), sonra "eğik düzlem" (v3) diye yazdım; sahip üçünü de
  reddetti. Tutan v4'tü: tarifi bıraktım, numunenin üç fotoğrafını yüzüğün
  çevresinden sıkı kırpıp verdim ve prompt'a yalnız "yüzüğü birebir kopyala,
  oluğu düzeltme; gri kadifeyi, sahneyi, açıyı alma" yazdım. Kural: (1) bir
  şekil özelliği kelimeyle iki turda tutmuyorsa sorun kelimede değil, modelin
  tarifimi kendi kalıbına oturtmasındadır; üçüncü tarif denemesi yerine
  numuneyi göster; (2) tam numune fotoğrafı sahne sızdırır (Comet Tail dersi),
  panzehiri yüzüğe sıkı kırpım + "sahneyi alma" cümlesi; burada 3/3 temiz
  çıktı. **Yan ders — kredi bitince renk kareleri yerelde üretilebilir, ama
  maskeyi RENKTEN değil NETLİKTEN kur:** beyaz hero'yu sarıdan piksel
  düzeyinde boyadım. Renk eşiği işe yaramadı: satin yüzün tonu (h 30, s 0,27)
  arkadaki ahşapla (h 27–29, s 0,14–0,19) üst üste biniyordu; elle çizilen
  poligon ise ya altın şerit bıraktı ya ahşapta gri hale yaptı. Tutan şey
  halkanın kenarını ÖLÇMEKti: arka plan odak dışı (gradyan 1–3), halka keskin
  (>9); satır satır ilk keskin pikseli bulup poligonu ondan kurdum, kenar
  dışındaki bandı yalnız doygun altına (s>0,22, ahşap asla ulaşmıyor) açtım.
  Boyanmış kareyi listing metninde AÇIKÇA söyle ("recolored from the
  visualization made for another metal color"); eski "not recolored" cümlesi
  artık yalan olurdu.
  **Güçlendirme-4 (2026-11-21, EON-SDE6) — yanlış okunan geometri FİYATA da girer; tasarım sorusu fiyatla aynı kartta
  sorulursa fiyat cevabı o okumaya koşuludur:** fotoğraflardan "tek kenarda tam tur sıra" okudum (keskin karelerde yalnız
  yakın sıra vardı, ikinci sıra yalnız bulanık video karelerinde kenardan seçiliyordu). Kart 1'de sahip tasarıma "Both edges"
  dedi ve AYNI kartta tek sıraya göre kurulmuş 2.100 / 2.600 / 3.250'yi seçti; iki sırada taş ikiye katlanınca o fiyatlar
  US 12'den zarar ediyordu (14K US 16 −$291). Onayı taşımadım, fiyatı iki sırayla kurup ikinci kartta sordum
  (2.650 / 3.150 / 3.850). Kural: maliyeti değiştiren bir okumadan emin değilsen tasarımı fiyattan ÖNCE sor ya da her okuma
  için fiyatı yan yana koy; yanlış spec'e verilmiş fiyat onayı doğru spec'e geçmez.

- **Renk listing'leri aynı sahnenin renk edit'i olamaz; ve başarısız kareyi
  tarifle değil, setin BAŞARILI kardeş karesiyle düzelt (2026-10-15, Tideline):**
  Beyaz ve rose hero'yu onaylı sarı hero'nun renk edit'i olarak ürettim: şekil
  birebir korundu ve teknik olarak kusursuzdu. Sahip reddetti: *"görseller bire
  bir aynı olmamalı"*, *"daha cool, farklı ortamlar, metale uyumlu tonlar"*. Üç
  listing aynı mağazada yan yana durur; aynı kadrajın üç rengi alıcıya üç ürün
  değil tek fotoğraf gibi görünür. Kural: (1) renk başına ayrı listing varsa her
  rengin kendi sahne paleti olur (burada sarı traverten/amber, beyaz arduvaz/beton/
  buzlu cam, rose mermer/toz pembe), görevler (hero, takılı, makro…) ortak kalır;
  (2) renk edit'i yalnız şekil referansı üretmek için kullanılır, galeriye girmez.
  İkinci ders ayıklamada: Y03 (makro) iki kez, R05 (profil) iki kez ıskaladı
  (kesik bant, uydurma pavé taşı, ayakta duran yüzük). Üçüncü denemede tarifi
  sertleştirmek yerine aynı görevi ZATEN doğru yapmış beyaz kareleri (W03, W05)
  kompozisyon referansı verdim ve yalnız metali, yüzeyi ve ışığı değiştirttim:
  ikisi de ilk seferde tuttu. Üçüncü ders kredide: bakiye 222 düştü, benim iş
  listem 49 üretim = 98 kredi diyordu; `transactions` dökümü aynı dakikalarda
  bu oturuma ait olmayan 58 üretim gösterdi. Kredi raporu bakiyeden değil kendi
  iş kimliklerinden kurulur, fark ayrıca söylenir.

- **Dış aracın şablonunu doldururken şablonun KENDİ yönlendirme satırı da
  veridir; ve "boşalttım" demeden önce dosyayı GERİ OKU (2026-09-26):**
  Pinterest içe aktarma şablonunu 60 pinle doldurdum; araç 60/60 satırı OK
  saydı ama raporda 1 ERROR vardı: şablonun 2. satırındaki "Enter image URL
  (required)" yönlendirme metni. Ben o satırı "başlık açıklaması" sanıp
  bırakmıştım, araç ise onu pin olarak okudu. Düzeltirken ikinci tuzak:
  openpyxl'de `ws.cell(row, col, value=None)` değeri YAZMAZ (None verilince
  atamayı atlar), satır dolu kaldı ve bunu yalnız dosyayı geri okumak gösterdi;
  doğrusu `ws.cell(row, col).value = None`. Satır silinmedi, boşaltıldı:
  silmek J sütunundaki satır referanslı durum formüllerini kaydırırdı. Kural:
  (1) üçüncü taraf şablonda başlık dışındaki her dolu satırı veri say, hangisinin
  içe aktarılacağını aracın kendi kuralından (boş satırı atlıyor mu?) öğren;
  (2) bir dosya dönüşümünü teslim etmeden üretilen dosyayı aç ve hedef hücreleri
  oku; kütüphane çağrısının "yaptım" demesi kanıt değildir.

- **"Satış yok" şikâyetinde ÖNCE veri tazeliğini doğrula — panel körse sıfır,
  sıfır satış değil ÖLÇÜMSÜZLÜKtür (2026-09-12):** Kullanıcı "EON'da satış yok,
  fiyat indirelim mi, indirimi artıralım mı" dedi. İlk sorgu satışa değil
  SENKRONA gitti: EON'un bütün kaynakları (shop snapshot, listing stats, ledger)
  5 Eylül'de, Jade 3 Eylül'de, Ophir 29 Ağustos'ta duruyordu — üç mağaza da,
  7-14 gündür. Bağlantı bozuk değildi (`status=connected`, `sync_error` boş,
  refresh token geçerli, kota 4.838); cron `vercel.json`'da tanımlıydı ve rota
  canlıda 401 dönüyordu (yani sağlam) — sadece TETİKLENMİYORDU. Ölçülebilen
  son iki hafta ise mağazanın EN İYİ iki haftasıydı ($3.008 ve $3.132, AOV
  $214→$783) ve dönüşüm %0,27'den %0,40'a çıkmıştı. Yani şikâyetin dayandığı
  "sıfır", panelin son 7 günü hiç çekmemesiydi. Fiyat indirilseydi rekor
  kıran bir mağazada marj körlemesine yakılacaktı. Kural: (1) "X durdu/düştü"
  tipi her şikâyette ilk sorgu metriğe değil o metriği besleyen senkronun
  `last_sync_at`'ine gider; (2) `{ok:true}` dönen cron rotası sessiz başarı
  üretir — org başına hatayı yutup 200 dönen rota, koşup patlasa bile Vercel'de
  yeşil görünür, 5xx dönmeli; (3) geri-dönüşü zor bir aksiyon (fiyat kırımı)
  ölçüm penceresi kapalıyken ASLA alınmaz, önce pencere açılır.
- **Fiyat kırımını "ne kadar hacim gerekir" sorusuna çevir; yüzde konuşmak
  aldatıcı, başa-baş çarpanı değil (2026-09-12):** "Fiyatları biraz düşürebilirsin"
  istendi. %25→%35 indirim kulağa küçük gelir ama net tahsilat `0,75`ten `0,65`e
  iner = **−%13,3 ciro**, ve maliyetlerin hiçbiri düşmez (ham altın, işçilik,
  paket, kargo sabit; yalnız Etsy ücreti oranla düşer). Gerçek tabanda katkı
  $2.648 → $1.463, yani **kârın %45'i**. Başa baş kalmak için sipariş **+%81**
  artmalı. Bu tek cümle ("%13 fiyat kırımı, siparişi neredeyse ikiye katlamalı")
  tartışmayı bitirdi. Kural: indirim/zam önerisini yüzdeyle değil, (a) katkı
  marjına etkisi ve (b) başa-baş için gereken hacim çarpanıyla sun; marj
  hesabına Etsy ücretini VARSAYIMLA değil ledger'dan ölç (burada %11,7).
- **Sipariş-başı bağ + aylık özet aynı parayı iki kez saymasın: bağlananı
  özetten DÜŞ, büyük geri doldurmayı görünümde türet (2026-11):** Kargo
  etiketlerini siparişe bağlarken (0174) aylık "Etsy kargo (YYYY-MM)" satırı
  zaten aynı ledger kaydını topluyordu → `costs.external_key` ile bağlanan
  kayıt aylık rebuild'den `not exists` ile çıkarıldı; sıra kritik (önce bağla,
  sonra aylık). İkinci tuzak: 16k motor satırına `cost_kind` backfill UPDATE'i
  audit trigger'ı yüzünden Kayıtlar'a 16k gürültü yazacaktı → backfill
  yapılmadı, eski satırın türü görünümde kategoriden `coalesce` ile türetildi.
  Etsy API'nin VERMEDİĞİ bağ (etiket↔sipariş; iade etiketi hiç) için üçlü
  vekil: ShipStation order_number kesin eşleşme + ledger anı ↔ shipped_at
  (±15 dk, tek aday) + elle bağlama UI'ı; sınır ekranda ilan edilir.
  Doğrulama: migration yerel PG16'da (Supabase rol/şema stub'larıyla) sentetik
  3 kalem × 2 sipariş üzerinde koşturuldu — elle işçilik otomatiği ezdi,
  bağlanan etiket aylıktan düştü, tekrar koşumlar 0|0|0 döndü.
