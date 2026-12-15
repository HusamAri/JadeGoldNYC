# Leander listing videos, 2026-12-09 run (owner approved 14 videos, 980 credits)

Shop LeanderFineJewelry 68033014. One silent 10 s video per listing, highest views first.
Credit rule (CLAUDE.md): exactly ONE generate_video call per listing, count 1, use_unlim false.
No retries, no variants. If a generation fails or the result is bad, STOP for that listing and report.

## Recipe (same as zigzag-ring, docs/artifact-studio/zigzag-ring/images/jobs.json "video")
- model seedance_2_5, mode omni_reference (check params with models_explore once), duration 10,
  aspect_ratio 1:1, generate_audio false, resolution 720p. Expected cost 70 credits: confirm with
  estimate_video_cost before generating; if it is not 70, STOP and report.
- References: 3 of the listing's OWN Etsy photos, imported with media_import_url: the clearest hero
  (piece alone), one macro/detail, one worn. Look at the images first (download, view) and pick.
- Prompt template (fill from the photos and the listing description; colour world = the gallery's
  own ground colour as seen in the photos, name + approximate hex):
  "A 10 second silent jewelry commercial in four cuts, natural and unhurried, for exactly this
  [product] from the reference images: [precise shape: link type, width, charm, enamel colour, clasp].
  Cut 1 (0 to 2.5 s): extreme macro gliding slowly along it lying on matte [colour world] [stone/paper/
  linen as in the gallery], a soft beam of light travels across the gold. Cut 2 (2.5 to 5 s): [it
  lies / stands] on the same surface, the camera makes a slow half orbit, one long soft shadow turns
  with the light. Cut 3 (5 to 7.5 s): [natural putting-on movement for wrist / ear / neck / finger /
  ankle, matching the worn photo's model]. Cut 4 (7.5 to 10 s): worn, turns slightly so the gold
  catches the light, gentle rack focus, then hold. Clean straight cuts, no transition effects. Only
  this one piece (or pair, for earrings), never redesigned, same [key detail] in every cut; no other
  jewelry, five fingers, natural skin texture. Colour world [colour] and its tints and shades only;
  soft directional key light from the upper left, true colour, fine film grain. No text, no logo,
  no watermark, no music, no sound."
  Physical description, not jargon. Name the wrong class if a detail is easy to confuse.
- QA: extract 8 frames (ffmpeg), view them as a contact sheet: 4 cuts present, same piece in every
  cut, correct body part, hands natural, no text. Report pass or the exact flaw.
- Post: download result, `ffmpeg -i in.mp4 -an -vf scale=1080:1080:flags=lanczos -c:v libx264 -crf 18
  -pix_fmt yuv420p -movflags +faststart out.mp4`, save as
  docs/artifact-studio/leander-videos/<listing_id>/video.mp4, then upload it with Higgsfield
  media_upload -> curl PUT -> media_confirm (type video) and record the returned public URL
  (d2ol7oe51mr4n9.cloudfront.net/...) after checking its md5 equals the local file.
- Write docs/artifact-studio/leander-videos/<listing_id>/job.json: listing id, title, references
  (etsy image ids + media ids), prompt, job id, credits, qa, public_url, md5.
- Do NOT attach the video to Etsy and do NOT commit; the main session does both.

## Round 2 (2026-12-09): replace OLD videos on the 14 highest-viewed Leander listings
Owner approved another 980 credits to replace videos older than today (today's 14 untouched).
Same recipe as above, plus:
- First download the CURRENT Etsy video (url given per listing) to
  docs/artifact-studio/leander-videos/<listing_id>/old.mp4 (archive before replacing; Etsy deletes it).
  Watch it (contact sheet) and note in job.json what it shows, so the new one does NOT repeat it:
  new scenes, new camera moves, same piece.
- Silver listings (title says silver / sterling): metal is sterling silver, not gold; Leander silver
  grounds are dark and cool (black slate, black marble, olive waxed canvas, indigo denim). Write
  "sterling silver" in the prompt, never gold.
- Wedding bands / signets: worn cut on a man's or woman's finger as the listing photos show.
- Do NOT touch Etsy; the main session swaps the video.

## Round 3 (2026-12-15): replace the next 14 slideshow videos (owner approved 14 videos, 980 credits)
Same recipe and rules as Round 2. Differences:
- `old.mp4` and `listing.json` (title, views, old video id, first 10 image ids + urls) already exist in
  each `<listing_id>/` folder; do not download the old video again.
- Touch ONLY the folders of the listing ids you were given. Never delete or clean anything else in
  `leander-videos/` (a cleanup in the scan step removed tracked files; do not repeat that).
- `job.json` must use exactly the keys of `4590687777/job.json` (read it first and copy its shape).
- Bad cut: do not regenerate. Report the cut and its time range; if the remaining good cuts give at
  least 5.2 s, trim with ffmpeg (re-encode, same scale settings), keep the untrimmed file as
  `original.mp4`, and upload the trimmed `video.mp4`.
