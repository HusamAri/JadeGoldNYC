-- 0198_eon_lab_grown_gks7_gallery.sql
-- EON-GKS7 galerisi: sahibin onayladığı 10 kare (Higgsfield nano_banana_2, 2k, 4:3, pencere gün ışığı, metalin tamamlayıcısı düşük doygun zeminler; 10. kare yerelde dizilmiş ölçü kartı),
-- public/eon/lab-grown-gks7/01-10.jpg. Seçilen/reddedilen çekimler: docs/eon/lab-grown/10-greek-key-set/images/status.json.
-- Üretici: scripts/eon/gen_lab_grown_gks_gallery_migration.mjs — ELLE DÜZENLEMEYİN.
-- ÖNCE dağıtım: 10 URL canlıda 200 dönmeden uygulanmaz. Etsy'ye yazmaz.
begin;

insert into public.listing_images (org_id, product_id, url, source, alt, position)
select p.org_id, p.id, g.url, 'url', g.alt, g.pos
from (values
  (0, $gks7$https://amuletta.artifactstudio.info/eon/lab-grown-gks7/01.jpg$gks7$, $gks7$The matching set standing on a pale blue-grey tile: a gold Greek key band and its five-stone partner, five round lab-grown diamonds in a polished panel framed by the same key pattern.$gks7$),
  (1, $gks7$https://amuletta.artifactstudio.info/eon/lab-grown-gks7/02.jpg$gks7$, $gks7$Close view of the five-stone band's front: five round lab-grown diamonds in square beaded seats inside a narrow polished panel, plain brushed gold on each side and the Greek key beyond.$gks7$),
  (2, $gks7$https://amuletta.artifactstudio.info/eon/lab-grown-gks7/03.jpg$gks7$, $gks7$The Greek key band lying on charcoal slate, seen from the front: the continuous key pattern cut into the brushed face between the polished beveled edges.$gks7$),
  (3, $gks7$https://amuletta.artifactstudio.info/eon/lab-grown-gks7/04.jpg$gks7$, $gks7$A man's and a woman's left hand on grey wool: he wears the Greek key band, she wears the five-stone band, its lab-grown diamonds across the top of her ring finger.$gks7$),
  (4, $gks7$https://amuletta.artifactstudio.info/eon/lab-grown-gks7/05.jpg$gks7$, $gks7$The set in white gold on warm sandstone: the five-stone band in front with its line of lab-grown diamonds, the Greek key band behind it.$gks7$),
  (5, $gks7$https://amuletta.artifactstudio.info/eon/lab-grown-gks7/06.jpg$gks7$, $gks7$The set in rose gold on sage green linen: the Greek key band lying flat and the five-stone band standing against it, its lab-grown diamonds running up the front.$gks7$),
  (6, $gks7$https://amuletta.artifactstudio.info/eon/lab-grown-gks7/07.jpg$gks7$, $gks7$The five-stone band in yellow, white and rose gold side by side on pale limestone, each with five round lab-grown diamonds framed by the Greek key pattern.$gks7$),
  (7, $gks7$https://amuletta.artifactstudio.info/eon/lab-grown-gks7/08.jpg$gks7$, $gks7$Both bands resting in a man's open palm to show their size: the five-stone band with its lab-grown diamonds in front, the Greek key band beside it.$gks7$),
  (8, $gks7$https://amuletta.artifactstudio.info/eon/lab-grown-gks7/09.jpg$gks7$, $gks7$On black basalt the Greek key band stands upright in front, and the five-stone band lies behind it with its five round lab-grown diamonds facing the camera.$gks7$),
  (9, $gks7$https://amuletta.artifactstudio.info/eon/lab-grown-gks7/10.jpg$gks7$, $gks7$Drawing of both bands laid flat and in cross-section: about 7 mm wide and 1.8 mm thick, a Greek key repeating about every 4.5 mm, five round lab-grown diamonds of about 2 mm on one ring.$gks7$)
) g(pos, url, alt)
join public.products p on p.org_id = '9d0336c0-8772-456d-a80c-a5f2cfe7bbd0' and p.sku = 'EON-GKS7' and p.etsy_listing_id is null
where not exists (select 1 from public.listing_images li where li.product_id = p.id and li.url = g.url);

update public.products p
set image_url = $gks7$https://amuletta.artifactstudio.info/eon/lab-grown-gks7/01.jpg$gks7$,
    num_images = (select count(*) from public.listing_images li where li.product_id = p.id),
    updated_at = now()
where p.org_id = '9d0336c0-8772-456d-a80c-a5f2cfe7bbd0' and p.sku = 'EON-GKS7' and p.etsy_listing_id is null and p.image_url is null;

commit;
