# Leander visual language (listing images)

Studied 2026-12-07 from the live shop (Alura, 216 active listings, the top 30 by views) and from
the image systems that produced the For Him (`docs/artifact-studio/him26/shots.py`) and Anklets
(`docs/artifact-studio/ss27-anklets/shots.py`) sets. This file is the rule for every new Leander
listing. BRAND.md §8 points here.

## 1. The two layers

Every Leander listing has a thumbnail and a gallery, and they do different jobs.

| Layer | Job | Look |
|---|---|---|
| Thumbnail (frame 01) | Win the click in search; the shop grid reads as one catalogue | Neutral and quiet, the same in every listing of a section |
| Gallery (frames 02 to 10) | Sell the piece; every listing feels like its own world | One saturated colour world per listing, never repeated |

The data agrees: the 13 most viewed gold listings all use the neutral stone thumbnail (cuff 457
views, hammered band 339, cable chain 268).

## 2. Thumbnail (frame 01)

**Gold, For Him / Rings / Bracelets / Earrings:**
- Ground: warm grey matte stone or concrete, measured `#9D938B` to `#A69993` (the four top
  thumbnails). Not white, not cream, not black.
- The piece alone, centred, about 40 to 50 percent of the frame, generous empty space.
- Camera slightly above, three-quarter view. Rings stand upright; chains lie in a closed soft oval
  with the clasp visible at the lower right; cuffs lie on their side with the opening visible;
  earrings are a pair, one flat and one tilted to show the post.
- One soft key light from the upper left, one long soft shadow falling to the lower right.
- No props, no hands, no text.

**Silver:** same composition on a darker, cooler ground: black slate, black marble, olive waxed
canvas, indigo denim. Silver needs the dark ground to read as bright metal.

**Anklets:** colour-world paper hero: a sheet of the listing colour curls in one wave across the
top over a paler tint floor; the anklet lies in an open curve below it, charm centred in sharp
focus, clasp visible. (Example live: Scarab on lapis blue.) The owner may put an editorial worn shot
first instead (live: Wave anklet starts with the legs-up shot, the linen reference hero last);
keep the owner's order when it exists.

**Necklaces and seasonal (Christmas, Evil Eye):** warmer scenes are allowed (ivory linen, plaster
arch, pink paper curl with a fir sprig), but the product stays alone and centred.

## 3. Gallery colour world (frames 02 to 10)

- One ground colour per listing, given as a name plus hex, used in every gallery frame with its
  paler tints and deeper shades only. Never reuse a hex inside a collection (asserted in code).
- Gold looks richest on deep jewel tones (navy, oxblood, forest, plum, charcoal, burgundy) and on
  warm mid tones (tobacco, cognac, rust, caramel, apricot). **No white, cream or yellow grounds**:
  they dull gold.
- Enamel pieces: the ground is complementary or split complementary to the enamel (blue charm on
  apricot, orange on periwinkle, green on blush). A same-hue ground needs a 20 to 30 percent value
  gap. Solid gold charms get the deepest grounds.
- Materials tell the section:
  - **For Him:** matte stone, wool, felt, linen, leather, wood. Quiet, masculine, minimal.
  - **Anklets:** matte paper only: curls, ribbons, layered cut-out "hills", a white folded card on a
    glossy lacquered surface. Playful, summer, fashion campaign.
- One accent at most, and it echoes the piece: mules and nail polish in the enamel colour (anklets),
  the natural undyed linen lining of the box. Clothing is tone on tone with the ground.

## 4. Gallery sequence (10 frames)

| Slot | For Him | Anklets |
|---|---|---|
| 01 | Grey stone hero (approved reference) | Paper wave hero in the colour world |
| 02 | Worn close-up: hand on wool trousers / wrist below a rolled sleeve / ear above a knit collar | Legs raised against the wall, crossed, pointed feet in mules |
| 03 | Everyday: forearm, rolled linen sleeve, hand on a stained wood table | Bare foot rising from a cylindrical plinth, painted toenails |
| 04 | Sculpture: one hand or wrist rising from a square stone plinth | Legs over a rounded sculptural chair, one mule dangling |
| 05 | Scale: piece next to a fingernail or fingertip | Scale: hand at the ankle, fingertip beside the charm |
| 06 | Macro on the edge of a matte stone block, one crisp highlight | Macro on layered paper hills, one crisp highlight |
| 07 | Still life on a stone slab with one small masculine prop (leather tray, cedar block, river stone, fountain pen) and one long shadow | Anklet draped over a paper ribbon, charm hanging at the low point, one small story prop (shells, cherries, sunglasses) |
| 08 | Gift box in a deeper shade of the ground, natural linen lining, lid leaning beside it | White folded card stand + open linen box + silk ribbon in the polish colour, glossy lacquer surface |
| 09 | Three gold colours side by side (yellow, white, rose), wide gaps | Same |
| 10 | Editorial: hand at a suit lapel / straightening a jacket cuff / ear above an open shirt collar | Standing, knee raised, foot against the other shin |

Video: one 5 to 15 second silent loop per new listing (CLAUDE.md rule, 2026-12-07).

## 5. How the gold is made to shine

- **One key light from the upper left, one clean defined shadow.** Every frame, every section.
- **Contrast does the work, not glare:** gold on a mid grey (thumbnail) or a deep or warm ground
  (gallery). The ground is matte (stone, felt, paper) so the only reflective thing in the frame is
  the piece.
- **Polished surfaces mirror the ground colour** and carry one crisp highlight line (dome band on
  navy, signet face on oxblood). **Brushed or satin surfaces** sit on grey or a dark neutral so the
  grain reads; brushed stays brushed, polished stays polished, never mixed by the model.
- **Macro frames** go a few centimetres from the piece so the surface finish fills the frame and
  the rest falls out of focus.
- True colour: gold is never graded toward orange or green; no gels, no vignettes, no darkened
  bands.
- Camera line used in every prompt: *Canon 50 mm, f/2.8, ISO 400, soft directional studio key light
  from the upper left with one clean defined shadow, fine 35 mm film grain, true colour, no heavy
  retouching.*

## 6. People

- For Him: men's hands, wrists, ears; skin tones rotate per listing (light warm, light cool, medium
  olive, deep brown). Faces cropped above the cheekbone; eyes never shown.
- Anklets: women's legs and feet, rotating skin tones, open-back mules with no ankle strap so the
  chain is never covered, nails short and painted to echo the enamel (or nude).
- Exactly one piece in every worn frame; no other jewelry, no watch, five fingers or toes. Rings on
  one finger with all others bare; scale written as a number plus a known body part.

## 7. Production rules (unchanged, carried from second-brain)

- nano_banana_2, 2k, 1:1, count 1 per prompt, prompt and cost shown before generating.
- The only reference is a tight crop of the approved hero, cut to the piece so its ground, angle
  and framing do not leak.
- No text, numbers, logo, watermark or ruler in any image. Slot 09 is a recolour visualisation.
- Set QA: one contact sheet per listing after the run; frame-by-frame QA misses duplicates and
  framing copies.

## 8. Known drift to avoid

The Open Diamond Ring (2026-12-07, BAS-ODR-R01) was shot on ivory linen and travertine with no
colour world. It follows BRAND.md §8 as written, not the live shop. New ring listings use the grey
stone thumbnail plus a per-listing colour world as above.
