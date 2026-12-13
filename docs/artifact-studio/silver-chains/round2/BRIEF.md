# Round 2 media run (owner approved 2026-12-13: 180 images + 18 videos, 1,620 credits)

You produce the media for the listings assigned to you. Data: `listings.json` in this folder (id, model, piece,
frames[10] with slot + prompt, video_prompt). Repo root: /home/user/JadeGoldNYC.

## Hard rules (CLAUDE.md credit rule)
- Exactly ONE generation per image prompt and ONE per video, count 1, use_unlim false. No retries, no variants,
  no upscales. A refused submit (429, not charged) may be re-sent; a completed bad result is NOT regenerated: record
  the flaw and move on.
- Do not write to Etsy or Alura. Do not commit or push. Do not edit catalog.py or listings.json.
- Never print secrets. Load Higgsfield tool schemas with ToolSearch (select:mcp__Higgsfield__...).

## Per listing (id Sxx, model KEY, piece N or B)
1. References: `refs/KEY-macro.jpg` (link pattern close up) and `refs/KEY-whole-N.jpg` or `-B.jpg` (whole piece).
   Upload each once per model with media_upload -> curl PUT -> media_confirm (type image); reuse the media ids for
   both listings of the model.
2. Images: nano_banana_2, resolution "2k" (pass it explicitly, the default is 1k), aspect_ratio "1:1", count 1,
   medias = [macro, whole] in that order. Prompt = the line below + the frame prompt, unchanged:
   "Reference images: the first shows the exact link pattern of this chain close up, the second shows the whole piece. Copy only the chain's link design from them; do not copy their surface, light, colours or framing. "
   Use generate_image_batch with at most 5 items per call, then jobs_wait (timeout <= 15 s per call, loop).
   Quote the first item with estimate_image_cost: it must be 2 credits; if not, STOP and report.
3. Save: download each result, re-encode to JPG 2048x2048 under 950 KB (Pillow, quality stepping down from 90,
   no metadata) as `public/artifact/silver/Sxx/NN.jpg` (NN = 01..10 by slot).
4. QA: build one contact sheet per listing (10 frames), LOOK at it, and look at a 900 px crop of 01 and 06.
   Check: link pattern matches the reference macro, one piece only, necklace reads neck length / bracelet wrist
   length, bright white silver (no gold), no text except the small 925 stamp in 09, hands have five fingers,
   frame 01 on black slate with the piece alone, no duplicate compositions.
5. Public URLs: upload each final JPG with media_upload -> curl PUT -> media_confirm; record the returned
   https://d2ol7oe51mr4n9.cloudfront.net/... URL after checking its md5 equals the local file.
6. Video: seedance_2_5, mode omni_reference (check params once with models_explore), duration 10, aspect_ratio
   "1:1", generate_audio false, resolution "720p", medias = the generated frames 01, 06 and 02 (job ids or the
   uploaded media ids). Prompt = `video_prompt` unchanged. Quote with estimate_video_cost first: must be 70
   credits; if not, STOP and report. Submit at most 3 videos at a time.
   Post: `ffmpeg -i in.mp4 -an -vf scale=1080:1080:flags=lanczos -c:v libx264 -crf 18 -pix_fmt yuv420p
   -movflags +faststart media/Sxx/video.mp4` (folder under this round2 directory). QA with an 8 frame contact
   sheet: four cuts, same chain in every cut, no text. If exactly one cut is wrong and the remaining contiguous
   part is at least 5.0 s, write the cut boundaries in job.json (do not trim; the main session decides).
   Upload video.mp4 the same way (type video), check md5, record the public URL.
7. Write `media/Sxx/job.json`: id, reference media ids, per frame {slot, job_id, file, public_url, md5, qa},
   video {job_id, public_url, md5, qa}, credits spent, flaws.

## Report back (short)
A table: listing, images ok/flawed (which slot, what), video pass/flaw, credits spent. Nothing else.
