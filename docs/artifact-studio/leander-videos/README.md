# Leander listing videos, 2026-12-09

Owner asked for videos on the highest-viewed Leander listings without one, budget 1000 credits.
69 listings checked in views order, 49 already had video; the top 14 without got one (980 credits,
one Seedance 2.5 generation each, references = the listing's own photos). Recipe in `BRIEF.md`,
per-listing prompt, job id, QA and public URL in `<listing_id>/job.json`.

All 14 attached on Etsy via Alura `update_my_listing video_changes.add` (no seller prompt needed).

| Listing | Piece | Note |
|---|---|---|
| 4590689501 | Elongated Cable Bracelet 3mm | |
| 4590688719 | Wheat Bracelet 2mm | cut 2 hides the clasp |
| 4590701534 | Mariner Bracelet 3mm | cut 4 showed another chain; trimmed to 7.3 s, no extra credits |
| 4590690655 | Polished Huggie 10mm | |
| 4590701168 | Rope Bracelet 2mm | |
| 4585874097 | Domino Pendant | |
| 4585880432 | Cocoa Acorn Ring | |
| 4590690863 | Ribbed Huggie 12mm | |
| 4590702246 | Brushed Square Studs 4mm | cut 1 macro reads thicker than the real plate |
| 4590348460 | Christmas Bell Necklace | |
| 4585856835 | Ginkgo Lariat | |
| 4586563683 | Strawberry Anklet | alt texts cleaned |
| 4586562837 | Scarab Anklet | alt texts cleaned |
| 4586563185 | Ladybug Anklet | alt texts cleaned |

Anklet alt texts carried internal codes (`[ss27-anklets/A29/01 …]`); replaced with buyer-facing
text. Etsy re-uploads an image to change its alt text, so those 33 images have NEW image ids
(order unchanged, verified on Ladybug); panel `listing_images` rows still hold the old ids.

Remaining without video (next run): Brushed ID Bar Bracelet 4590700782, Two Tone Evil Eye
Bracelet 4592082029, Snowflake 4590337133, Oxblood Cherry Necklace 4585878522, Cherry Station
Bracelet 4585870241, Bar Drop Earrings 4590691215, plus listings ranked below 69 by views.

## Round 2 (2026-12-09): old videos replaced on the 14 highest-viewed listings

The 14 most viewed Leander listings whose video predated today (today's round untouched). Every old video
was a 5 s slideshow of the listing photos; each is archived as `<id>/old.mp4` before the swap (Alura
`video_changes` remove old id + add new). 980 credits, one generation each, no regenerations.

| Listing | Piece | Views | Note |
|---|---|---|---|
| 4590688355 | Solid Gold Cuff 2.5mm | 469 | macro reads slightly wider than 2.5 mm |
| 4604339049 | Franco Chain Necklace, silver | 437 | |
| 4590704706 | Hammered Wedding Band 4mm | 344 | cut 1 gold a touch paler |
| 4604362590 | Silver Cuban Bracelet | 260 | |
| 4582909101 | Reeded Cuff, Hidden Engraving | 220 | inner engraving shown, as the listing offers |
| 4604362346 | Silver Franco Bracelet | 215 | cut 2 had two clasps; trimmed to cuts 3-4, 5.04 s |
| 4590687777 | Box Chain Bracelet 2mm | 193 | |
| 4604362474 | Silver Cuban Curb Necklace | 166 | |
| 4591189111 | Figaro Chain Bracelet 2.5mm | 157 | |
| 4590700626 | Curb Chain Bracelet 3mm | 147 | |
| 4604339881 | Silver Figaro Bracelet | 83 | cuts 1-2 showed a curb chain; trimmed to cuts 3-4, 5.04 s |
| 4579034421 | Evil Eye Bracelet, Blue Stone | 75 | |
| 4590692297 | Brushed Wedding Band 5mm | 72 | |
| 4590704340 | Pinky Signet, Square Face | 67 | |

Next candidates (old slideshow videos, by views): Brushed Flat Band 4590700108, Octagon Band 4591189545,
Bar Signet 4590691861, Bell Charm Bracelet 4590336235, Silver Figaro Necklace 4604339755.
