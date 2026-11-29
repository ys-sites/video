# Location plates: two angles, one room (ENGR 213 ad #1)

Method taken from @kaye_creatives, "The Floating House" masterclass (Higgsfield blog, 2026-11-23):
- **One location = one photograph.** No sheets, panels or collages. A sheet makes the AI shrink and re-invent the room in every panel.
- **The second angle is made from the first.** Attach plate A as "THE ONLY SOURCE OF THE ROOM"; only the camera moves.
- **Every input gets a job.** Say what to take from each reference and add "TAKE NOTHING ELSE".
- **Fixed prompt order:** format → inputs → hard requirements → camera → the frame part by part → light (the place's own light only) → realism from materials, not dirt → a long NEGATIVE list.
- **To fix a bad take,** name only the one thing that's wrong and leave the rest of the prompt as it is.
- Her models: Seedream 5.5 or Soul Cinematic for stills, Seedance 2.5 for video. She tests at 480p draft first.

Order: make **Plate A**, approve it, then make **Plate B** with Plate A attached.

---

## Plate A: presenter spot (Chet's to-camera lines)

Attach: `@room` = the room image you already like (e.g. the wide panel from your first sheet) · `@angle` = `refs/chet-front.jpg`

```
9:16 VERTICAL. ONE ORDINARY, ULTRA-REALISTIC PHOTOGRAPH OF A REAL ROOM AT NIGHT, taken on a phone, empty of people. THE ONLY LIGHT IS THE ROOM'S OWN FLUORESCENT CEILING PANELS.

INPUTS:
@room — THE ONLY SOURCE OF THE ROOM: its off-white walls, its plain light-grey roller blind, its long black laminate tables with white X-frame legs, its black chrome cantilever chairs, its dark grey patterned carpet tiles, its fluorescent ceiling panels. TAKE NOTHING ELSE — not its layout, not its framing, not its panels.
@angle — ONLY THE CAMERA POSITION AND FRAMING. TAKE NOTHING ELSE — not the person, not the clothes, not the window, not anything outside it.

=== 4 HARD REQUIREMENTS ===
1. ONE SINGLE PHOTOGRAPH. Not a sheet, not panels, not a collage.
2. THE BLIND IS CLOSED AND COMPLETELY BLANK: plain light-grey fabric from the top of the window to the sill, nothing printed on it, no light and no view coming through it.
3. THE SPOT IS EMPTY: the carpet in the middle of the frame, where a man will stand, is clear.
4. THE TABLES ARE EMPTY: no papers, cups, bottles or bags.

CAMERA: a phone held by a person standing in the aisle between two rows of tables, at chest height, tilted very slightly down, normal phone lens, verticals almost straight, about three metres from the back wall.

THE FRAME, PART BY PART:
— BACK LEFT: the bare off-white wall with a white skirting board. Nothing on it.
— BACK RIGHT: one tall window in a white painted wooden frame with a deep white sill at table height, covered by the closed blank grey blind.
— LEFT EDGE: the end of a black table and two black chrome chairs tucked in, seen from behind.
— RIGHT EDGE: a black table running from under the window towards the camera.
— BOTTOM: the dark grey carpet tiles with thin lighter lines, empty in the centre.
— TOP: a strip of white ceiling with the edge of one fluorescent panel.

LIGHT — THE ROOM'S OWN LIGHT ONLY: cool white fluorescent light from overhead. Soft shadows under the tables and chairs, a soft long reflection of the ceiling panel on the black table tops. The blind is lit only by the room. No lamps, no film lighting added.

REALISM: a real after-hours classroom, photographed on a phone: true colour, slight noise in the shadows, small scuffs on the table edges, a worn path on the carpet in the aisle, faint smudges on the black laminate. Clean, used, not a showroom.

NEGATIVE: no people; no text, no letters, no Chinese characters, no logos, no posters, no signs; no window view, no street, no neon, no light through the blind, no printed blind; no papers, cups, bottles, bags; no panels, no collage, no split screen, no multiple views; no fisheye, no wide-angle distortion; no warm lamps, no studio lighting, no glow, no bloom, no HDR; no CGI look, no render.
```

---

## Plate B: desk spot (the student's "crime scene"). Make it after Plate A.

Attach: `@plateA` = the approved Plate A · `@angle` = `refs/student-desk.jpg`

```
9:16 VERTICAL. ONE ORDINARY, ULTRA-REALISTIC PHOTOGRAPH, taken on a phone, empty of people. THE SAME ROOM, THE SAME NIGHT AND THE SAME LIGHT AS @plateA — ONLY THE CAMERA HAS MOVED.

INPUTS:
@plateA — THE ONLY SOURCE OF THE ROOM AND OF THE LIGHT: this exact room — the same black laminate tables with white X-frame legs, the same black chrome chairs, the same dark grey patterned carpet, the same off-white walls, the same blank grey blind, the same cool fluorescent light. Nothing is invented, added or moved. THE REFERENCE DEFINES THE ROOM, NOT THE FRAMING.
@angle — ONLY THE CAMERA POSITION AND FRAMING. TAKE NOTHING ELSE — not the person, not the cups, not the papers, not the calculator.

=== 4 HARD REQUIREMENTS ===
1. IT IS THE ROOM OF @plateA. A viewer must believe it was taken one minute later from a different spot.
2. ONE SINGLE PHOTOGRAPH. Not a sheet, not panels, not a collage.
3. THE TABLE IS COMPLETELY EMPTY AND CLEAN. Props are added later.
4. ONE EMPTY CHAIR WAITS at the far end of the table, pulled in, for a person who will slump there.

CAMERA: a phone held by a person standing beside the table, above head height of a seated person, looking steeply down at about 45 degrees along the length of the table.

THE FRAME, PART BY PART:
— LOWER TWO-THIRDS: the black laminate table top running diagonally from the bottom-left corner towards the top-right, with the thin seam where two tables meet, and the soft streak of the ceiling panel reflected in it.
— TOP LEFT: the far end of the table and ONE black chrome cantilever chair pulled in to its edge, empty.
— TOP RIGHT: the dark grey carpet, the chrome legs of the next row of chairs, and a strip of the bare off-white wall with its white skirting board.

LIGHT — THE ROOM'S OWN LIGHT ONLY: the same cool overhead fluorescent light as @plateA, the same colour and brightness. Soft shadows under the chair and table edge. No lamps, no film lighting.

REALISM: the same phone-photo look as @plateA: true colour, slight shadow noise, faint smudges and small scuffs on the black laminate, worn carpet.

NEGATIVE: no people; no papers, cups, bottles, calculators, bags, food; no text, no letters, no Chinese characters, no logos, no posters; no window view, no neon; no different room, no different furniture, no different carpet, no warmer or brighter light than @plateA; no panels, no collage, no split screen, no multiple views; no fisheye; no studio lighting, no glow, no HDR; no CGI look, no render.
```

### If Plate B drifts
Don't rewrite it. Reply with only the one thing that's off, for example: *"The carpet is a different pattern from @plateA. Use the exact carpet of @plateA. Leave everything else as is."*
