# EON-GKS7 galeri prompt'ları: inceleme sayfası (2026-12-05)

Kaynak `prompts.py` → `prompts.json` (bu sayfa ondan üretildi; elle düzenlemeyin). Model `nano_banana_2`, 2k, 4:3, `count` 1, kare başı 2 kredi. Plan: önce yalnız **01 hero** (2 kredi), referans kırpımlarıyla yan yana kontrol; tutarsa kalan 8 kare (16 kredi). Yeniden çekim payıyla tahmin **~26 kredi**, tavan 40. 10. kare ölçü kartı yerelde dizilir (kredisiz).

Referanslar (sahibin linkindeki TDN render'larından yüzük başına sıkı kırpım, repoya alınmadı): `refHer` taşlı yüzüğün önü, `refHis` anahtarlı yüzüğün yüzü; beyaz, rose ve üç-renk karelerinde siyah-beyaz kopyaları. 03 (anahtarlı yüzük tek başına) yalnız `refHis` alır: taşlı kırpım taşı sızdırabilir. Büyük filigran kırpımların dışında; soluk tekrar eden logo izlerini prompt yok saydırır.

Her prompt = **kareye özgü metin** + oran cümlesi + YÜZÜK bloğu + LIGHT + PHOTO + referans cümlesi.

## YÜZÜK bloğu: set (sarı; diğer renklerde yalnız renk cümlesi değişir, tek yüzüklü karelerde yalnız o yüzük anlatılır)

The set: two solid gold rings that match, a five-stone ring and a Greek key ring. Each is about 7 mm wide and about 1.8 mm thick, with a flat outer face. Along each edge of the outer face runs a narrow, polished, flat bevel, and just inside each bevel a thin straight groove runs all the way around the ring, parallel to the edge. Between the two grooves the face has a fine brushed satin finish whose brush lines run around the ring, and into this brushed zone a Greek key pattern is cut: one continuous meander of linked square spirals, each spiral turning inward at right angles and joining the next, outlined by narrow crisp grooves whose walls catch the light, while the metal between the grooves keeps the brushed satin finish. Each square spiral is about as long as the patterned zone is wide, so the pattern repeats about every 4.5 mm around the ring. The inside of the ring is smooth, high-polished gold. On the Greek key ring the key pattern runs all the way around the band without a break; this ring has no stones. On the five-stone ring the same Greek key pattern runs around the band but stops at the front of the ring, where the brushed face is plain for a short section and holds a narrow rectangular panel outlined by a thin polished rim, about a third of the band's width wide and about 11 mm long, centred across the band and running along it. Inside the panel sit exactly five small round brilliant cut stones in one straight line along the band, following its curve, side by side; each stone is about 2 mm across, a little less than a third of the band's width, and sits in its own small square seat, separated from its neighbours by thin polished bars and held by tiny beads at the seat's corners. Plain brushed satin shows on both sides of the panel, and a short plain gap separates each end of the panel from the Greek key pattern. The gold is warm, soft yellow gold; the brushed faces are a pale, even satin yellow and the polished bevels, groove walls and insides are brighter warm yellow. Both rings are the same gold colour. The five stones are colourless lab-grown diamonds, bright and clear, each showing crisp white and dark facets. These are the only stones in the image: exactly five small round stones in one line on the five-stone ring; none on the Greek key ring, no stones in the Greek key pattern, no larger stone, no second row, no engraved letters, no hallmark, no text.

## LIGHT (taşlı karelerde + taş cümlesi)

Light: natural daylight only, from one large window to one side, soft and slightly directional, in true neutral colour, with no coloured tint, no coloured light patches and no studio-flash look. Real soft shadows fall away from the window. The metal keeps its true natural colour and real reflections, with highlights but none blown out, no mirror-chrome look and no glow; on the polished insides only the soft window reflects, no person, no camera and no hands. The stones show real facets, never a blur or a glow. Real metal and real stones, never smooth plastic or a computer render.

## PHOTO

Photorealistic product photograph, natural colour, sharp focus on the jewellery, gentle shallow depth of field. No text, no logo, no watermark, no packaging.

## 01-hero: the set at a glance (Etsy first photo: one product, no text)

md5 `68b0accbc60df1ba09c0715a0f2b3bf6`, 990 kelime, yüzük `pair`, metal Y, referans refHer, refHis.

**Kare:** The two rings stand upright on their edges side by side on a smooth, matte, pale blue-grey ceramic tile, seen from the front and slightly above, at about 20 degrees. The five-stone ring stands in front on the left, turned so that the front of its band faces the camera: on this upright ring the panel with the line of five stones runs from top to bottom down the middle of the visible front of its band, with the Greek key pattern curving away above and below it, and through its opening the polished inside is visible. The Greek key ring stands just behind it on the right, turned three-quarters so that its continuous key pattern shows on the curving front of its band, its polished inside showing through its opening. Daylight comes from a window on the left: the stones show crisp facets, the polished bevels and the walls of the grooves catch thin lines of light, and the brushed faces stay soft and matte. The two rings sit in the centre of the frame and together fill about half of the frame's width, with generous space all around so that a square crop keeps both rings whole. Behind them a pale blue-grey plaster wall is softly out of focus. Colour: the tile and the wall are muted cool blue-grey, so the warm yellow gold is the only warm, saturated colour in the image. The two rings are the only objects in the image.

## 02-stones: the five stones up close

md5 `2b848fbc55df112977a9a8800c203509`, 853 kelime, yüzük `stone`, metal Y, referans refHer, refHis.

**Kare:** Close-up of the stones. The five-stone ring lies flat on blue-grey slate and the camera is low and close, level with the ring, looking straight at the front of its band: the band fills the width of the frame like a low curved wall about 7 mm tall, its polished bevels running along its top and bottom edges. In the middle of this front wall the polished panel with the five stones runs from left to right across the middle of the wall, the stones side by side in one line, each in its own square seat; to the left and right of the panel the brushed face is plain for a short gap, and then the Greek key pattern begins and curves away out of focus. The five stones are in sharp focus. Low daylight from one side: each stone shows crisp facets, the beads and bars catch tiny highlights and the brush lines of the face are visible. Behind the ring the slate is out of focus. Colour: the slate is a muted cool blue-grey, so the warm yellow gold is the only warm colour in the image. The ring is the only object in the image.

## 03-key: the Greek key face at eye level: 7 mm width

md5 `70b42fd391b77f3fe5cdcb5f8dd214b3`, 596 kelime, yüzük `key`, metal Y, referans refHis.

**Kare:** The Greek key ring lies flat on matte charcoal slate and the camera is low and close, level with the ring, looking straight at the front of the band: the band fills the middle of the frame like a low curved wall about 7 mm tall, with a polished bevel and a thin groove along its top edge and the same along its bottom edge. Between them the Greek key pattern runs from left to right across the brushed face, one square spiral linked to the next, and continues around the curve until it softens toward the left and the right. Above the front of the band the polished inside of the back of the ring is just visible. Daylight from the left draws thin lines of light along the groove walls and one long soft sheen along the brushed face. Colour: the charcoal slate is a cool dark grey, so the gold reads warm and bright against it. The ring is the only object in the image.

## 04-hands: the set worn: a man's and a woman's hand

md5 `3879f9ca09b27c4972c6b184cac0ccf1`, 936 kelime, yüzük `pair`, metal Y, referans refHer, refHis.

**Kare:** A man's left hand and a woman's left hand rest side by side, palm-down, on soft charcoal-grey wool, almost touching, seen from slightly above and from the side of the fingertips; the woman's hand is a little in front. The man wears the Greek key ring on his ring finger, the fourth finger, between the middle finger and the little finger, near the base of the finger. The woman wears the five-stone ring on her ring finger, the fourth finger, near the base, with its panel of five stones on top of her finger facing the camera: the line of stones runs across the top of her finger from one side to the other. Each hand wears exactly one ring; all other fingers and both wrists are bare, no watch and no bracelet. Each band is 7 mm wide: about a third of the width of the man's finger and almost half of the width of the woman's finger. Natural skin texture, short clean natural nails. Colour: the wool is a muted cool charcoal grey and the skin natural, so the gold is the warmest accent in the image.

## 05-white: the set in white gold

md5 `cb359c654dbc5221f7b4113848554e08`, 931 kelime, yüzük `pair`, metal W, referans refHer_bw, refHis_bw.

**Kare:** The two white gold rings lie flat side by side on a slab of warm, matte sandstone, a little apart, seen from the front and above at about 40 degrees: the five-stone ring in front on the left, the Greek key ring behind it on the right. On each ring the brushed face forms the front wall of the band, facing the camera; on the five-stone ring the panel with the line of five stones runs from left to right across the middle of this front wall, and on the Greek key ring the key pattern runs along its front wall; through each opening the polished inside of the back of the band is visible. Daylight from the left. Colour: the sandstone is a warm, muted honey-beige, the complement of the cool white gold, so the silver-white metal and the clear stones stand out against it. The two rings are the only objects in the image.

## 06-rose: the set in rose gold

md5 `1991b7945f7493f50975452f6fdbe87c`, 945 kelime, yüzük `pair`, metal R, referans refHer_bw, refHis_bw.

**Kare:** The two rose gold rings rest on soft, muted sage-green linen: the Greek key ring lies flat, and the five-stone ring stands upright on its edge leaning against the side of it, turned so that the front of its band faces the camera: the panel with the line of five stones runs from top to bottom down the middle of the visible front of its band. The key pattern shows along the front wall of the lying ring. Seen from the front and slightly above, at about 25 degrees. Daylight from the left, the linen weave softly visible. Colour: the sage green is the muted complement of the warm pink gold, so the rose gold is the only warm colour in the image. The two rings are the only objects in the image.

## 07-three: the five-stone ring in yellow, white and rose gold

md5 `765df756f5dd1a50f85a23fd549da922`, 898 kelime, yüzük `three`, metal 3, referans refHer_bw, refHis_bw.

**Kare:** Three of the five-stone rings lie flat side by side in a row on a slab of pale, matte, neutral limestone, a little apart, seen from the front and above at about 40 degrees: from left to right yellow gold, white gold and rose gold. On each ring the brushed face forms the front wall of the band, facing the camera: the panel with its line of five stones runs from left to right across the middle of this front wall, with the Greek key pattern curving away on either side; through each opening the polished inside is visible. All three are the same size and completely in view, evenly lit by daylight from the left. Colour: the limestone is a neutral pale grey-beige, so each gold keeps its own true colour. These three rings are the only objects in the image.

## 08-scale: real size in a man's palm

md5 `5704f16481d3bde234b02c6fa2e489a7`, 934 kelime, yüzük `pair`, metal Y, referans refHer, refHis.

**Kare:** Real-size view. A man's open hand, palm up, is seen from slightly above, the fingers relaxed and slightly curled; the two rings lie flat side by side in the middle of the palm. On each ring the brushed face forms the front wall of the band, facing the camera: on the five-stone ring, a little in front, the panel with the line of five stones runs from left to right across the middle of this front wall, and on the Greek key ring beside it the key pattern runs along its front wall. The rings sit on the palm at their real size: each ring's whole width, about 22 mm, is about a quarter of the width of the palm, a little more than the width of one finger at its base. Natural skin texture, short clean nails. Behind the hand, soft blue-grey linen is out of focus.

## 09-dark: the Greek key ring in front, on black stone

md5 `e5a67cb977f80e995c37c1baf72910bc`, 960 kelime, yüzük `pair`, metal Y, referans refHer, refHis.

**Kare:** On a slab of matte black basalt, the Greek key ring stands upright on its edge in front, turned three-quarters so that its continuous key pattern faces the camera on the curving front of its band, its polished inside showing through its opening; just behind it and to the right the five-stone ring lies flat, its brushed face forming the front wall of its band, facing the camera, where the panel with the line of five stones runs from left to right across the middle of this front wall. The camera is low, a little above the stone, looking slightly down. A single soft window light comes from the right; the black stone stays matte and dark and the gold and the stones stand out quietly against it. The two rings sit in the centre of the frame and together fill about half of the frame's width. Colour: the basalt is a neutral matte black, so the yellow gold keeps its own true colour. The two rings are the only objects in the image.

