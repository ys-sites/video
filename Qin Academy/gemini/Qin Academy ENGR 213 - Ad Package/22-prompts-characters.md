# Codex prompts: character sheets (ENGR 213 ad #1)

Paste one prompt at a time into Codex, opened in the `video` repo. Each prompt points Codex at the real reference stills in `Qin Academy/engr213-ad-01/refs/`, so the face and clothes match the footage.

---

## 1. Chet

```
Make a character reference sheet image for a live-action ad. Do not change any other files.

Identity reference (use these photos so the face matches exactly):
- Qin Academy/engr213-ad-01/refs/chet-closeup.jpg
- Qin Academy/engr213-ad-01/refs/chet-front.jpg
- Qin Academy/engr213-ad-01/refs/chet-ipad.jpg

Output: Qin Academy/engr213-ad-01/sheets/chet-sheet-v1.png (create the folder; never overwrite an existing file, add -v2, -v3 instead). 16:9, 2400x1350 or larger.

Layout on a clean light-grey studio background (#ECECEC), like a costume-department sheet:
- Top-left title "CHET" in a thin dark sans-serif, with a short line under it. Small subtitle "ENGR 213 ad #1 — wardrobe".
- Left third: large face close-up, chest up, looking at camera, calm deadpan expression.
- Middle: three full-body turnarounds in a row: FRONT, SIDE (left profile), BACK. Same height, feet on the same floor line, neutral standing pose, arms relaxed. Small label under each.
- Right third, "WARDROBE" column: each clothing item laid flat on its own (flat-lay product style) with a small label and colour swatch:
  1. Oversized heavyweight hoodie, pale blue-grey (#B9C3C7), raglan sleeves with visible seam lines, kangaroo pocket, ribbed cuffs and hem, charcoal-grey hood lining, no logo.
  2. Plain black crew-neck T-shirt (its hem shows below the hoodie).
  3. Black slim joggers with a black drawstring, tapered ankle.
  4. Low-top sneakers, white and black (panda colour-way), no visible brand logo.
  5. Thin rectangular glasses, black/gunmetal frame.
- Bottom-right small "PROPS" strip: digital thermometer, iPad with white stylus.

Person: man in his late 30s to 40s, medium-brown skin, short dark-brown textured hair pushed up at the front and shorter at the sides, short salt-and-pepper beard (greyer on the chin), glasses always on. Keep his real face from the reference photos; do not beautify, slim or age him.

Style: photoreal, soft even studio light, gentle floor shadows, sharp fabric texture. No brand logos, no watermark, no extra text beyond the labels above.

After saving, show me the image and list anything that differs from the reference photos.
```

---

## 1b. Chet, dressed from the base sheet (use this one)

The base sheet `Qin Academy/Chet/Chet - Character Sheet.png` has his face and body in plain black (close-up, front, back, grey background). This prompt keeps that identity and layout and puts him in the ad wardrobe.

```
Make a new character sheet image. Do not change or overwrite any existing file.

Base (identity, body and layout — match exactly):
- Qin Academy/Chet/Chet - Character Sheet.png
Wardrobe reference (the real outfit to copy):
- Qin Academy/engr213-ad-01/refs/chet-front.jpg
- Qin Academy/engr213-ad-01/refs/chet-closeup.jpg
- Qin Academy/engr213-ad-01/refs/chet-ipad.jpg

Output: Qin Academy/Chet/Chet - Character Sheet - ENGR213 wardrobe v1.png (if it exists, save as v2, v3).

Keep from the base sheet: the same man, same face, hair, beard, skin tone, body build and height; the same three panels in the same order and proportions — face close-up (left), full-body FRONT (middle), full-body BACK (right); the same flat mid-grey studio background, thin light divider lines, even soft light and neutral standing pose with arms relaxed. In the FRONT panel, show the full head and face (do not crop at the chin).

Change only the clothes and add glasses:
1. Thin rectangular glasses, black/gunmetal metal frame, clear lenses — on in the close-up and front panel.
2. Oversized heavyweight hoodie, pale blue-grey (#B9C3C7), raglan sleeves with visible seam lines, kangaroo pocket, ribbed cuffs and hem, hood down with charcoal-grey lining showing at the neck, no logo. Hem sits at the hip.
3. Black crew-neck T-shirt, a little of its hem showing below the hoodie.
4. Black slim joggers with a black drawstring hanging at the front, tapered at the ankle.
5. Low-top sneakers, white with black overlays (panda colour-way), no brand logo.
BACK panel: plain hoodie back with the hood lying flat, joggers, sneaker heels.

Photoreal, sharp fabric texture, no text, no logos, no watermark, nothing else changed.

After saving, show me the image next to the base sheet and list anything that drifted (face, beard, build, background).
```

---

## 2. The student

```
Make a character reference sheet image for a live-action ad. Do not change any other files.

Identity reference (use these photos so the face and outfit match exactly):
- Qin Academy/engr213-ad-01/refs/student-front.jpg
- Qin Academy/engr213-ad-01/refs/student-desk.jpg

Output: Qin Academy/engr213-ad-01/sheets/student-sheet-v1.png (create the folder; never overwrite an existing file, add -v2, -v3 instead). 16:9, 2400x1350 or larger.

Layout on a clean light-grey studio background (#ECECEC), like a costume-department sheet:
- Top-left title "THE STUDENT" in a thin dark sans-serif, with a short line under it. Small subtitle "ENGR 213 ad #1 — wardrobe".
- Left third: large face close-up, chest up, exhausted finals-week expression: heavy eyelids, slightly puffy eyes.
- Middle: three full-body turnarounds in a row: FRONT, SIDE (left profile), BACK. Same height, feet on the same floor line, slouched tired posture, hands in trouser pockets. Small label under each.
- Right third, "WARDROBE" column: each clothing item laid flat on its own (flat-lay product style) with a small label and colour swatch:
  1. Black chunky-knit crew-neck sweater with light-grey horizontal stripes: three wide stripes across the chest and matching stripes on the upper sleeves; the stripes wrap round the back.
  2. Beige/khaki lightweight relaxed straight-leg trousers.
  3. Chunky running sneakers, grey and cream, no visible brand logo.
- Bottom strip "DEATH POSE" (one wide panel): seated in a black chrome-frame chair, slumped forward, left cheek flat on a black table, eyes closed, mouth slightly open, right arm stretched across the table loosely holding a black scientific calculator, left hand on a sheet of notes, exam papers and empty coffee cups around.

Person: young man in his early 20s, light-olive skin, thick dark-brown curly hair with volume on top, short full dark beard and moustache. Keep his real face from the reference photos; do not beautify or change his build.

Style: photoreal, soft even studio light, gentle floor shadows, sharp knit texture. No brand logos, no watermark, no extra text beyond the labels above.

After saving, show me the image and list anything that differs from the reference photos.
```

---

## Tips

- If Codex can't take image references for identity, ask it to make the **wardrobe column only** (the clothes flat-lay plus colour swatches) and paste the real refs beside it. The clothes are what the sheet needs to lock down.
- To try a different outfit idea, change only the numbered WARDROBE items and save as `-v2`.
- These are real people: use their faces only with their consent, as for the rest of the Qin work.
