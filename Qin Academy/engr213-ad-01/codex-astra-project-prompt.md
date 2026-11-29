# Prompt for Codex Astra: set up the ENGR 213 ad project

Paste everything inside the block into Codex Astra, opened in the `video` repo.

```
You are setting up and running a new video project in this repo. Read everything listed under READ FIRST before you write anything. Work step by step and stop at each GATE for my approval.

=== THE PROJECT ===
Name: qin-engr213 ("Death by Separation of Variables"), Qin Academy ad #1 for the ENGR 213 final exam crash course.
Format: 9:16 vertical reel, 1080x1920, 30 fps, about 80 s, English.
Type: LIVE ACTION, ALREADY SHOT. The real tutor Chet and a real student act it out in the Qin Academy classroom at night. Higgsfield is used only to REPLACE THE BACKGROUND and DRESS THE SET (coffee cups, Kraft Dinner, notes) around the real people. We do NOT generate the people, their faces, their voices or their performance.
The story is my script, word for word: Qin Academy/engr213-ad-01/script.md. Do not rewrite, add or cut lines. Scenes: 1 Hook (0–10 s) · 2 Investigation (10–20 s) · 3 Solution (20–65 s) · 4 Punchline (65–75 s) · 5 CTA (75–80 s).

=== READ FIRST ===
1. video-projects/chet-gta/ — THE STRUCTURE TO COPY (not its content): AGENTS.md, PIPELINE.md, brainstorming.md (how §1 Canon, §2 Open questions and §3 Iteration log work), project.json, build_viewer.py + viewer_template.html, and the step README checklists.
   Take the method: living memory file, gated steps, one folder per step, prompts saved next to their outputs, nothing overwritten, iPad viewer.
   DO NOT take: anything GTA (style, HUD, wanted stars, game layer), Sobhi, the bubble, the cashier, the grocery store, the KD-aisle story, Montreal streets, French lines, the manga storyboard style, or voice cloning.
2. Qin Academy/engr213-ad-01/ — everything made so far: script.md, sheets.md (characters, locations, props, continuity), codex-sheet-prompts.md, chatgpt-location-prompts.md, location-plates.md, product-sheet-prompts.md, refs/*.jpg (stills from the real footage).
3. Footage (raw, never modify): Qin Academy/ENGR213.MOV (33 s) and Qin Academy/Engr 213.MOV (16 s) are the takes for this ad. Qin Academy/CCEI1622.MOV, CNCI7970.MOV (grey room, handheld mic) look like a different skit: list them as "unassigned — ask the user". ICBE0772.MOV and MPIC1411.MOV look like the same takes as ENGR213.MOV and Engr 213.MOV: confirm by duration and frames.
4. Base character sheet: Qin Academy/Chet/Chet - Character Sheet.png (Chet's face and body, plain black outfit, 3 panels). The Hawaiian-shirt "CHET SONI" sheet in the same folder is the GTA campaign look: do not use it.
5. docs/MASTER-ROUTER.md and AGENTS.md (workspace rules: security gate before running any outside code, free/local tools first, never overwrite user files).

=== WHAT TO BUILD ===
Create video-projects/qin-engr213/ with the same skeleton as chet-gta, adapted to a live-action background-swap job:

  brainstorming.md          living memory. §1 Canon (concept, characters, locations, props, format, storyline, guardrails), §2 Open questions, §3 Iteration log. Write I-001 as a summary of everything decided so far (from the files in Qin Academy/engr213-ad-01/), then append one iteration per future prompt: my prompt verbatim, how it was read, output, decisions, open questions, next step. Never delete an iteration; strike changed Canon values with a pointer (→ I-00N).
  AGENTS.md                 project rules (same four rules as chet-gta, plus: no AI faces or voices for Chet or the student; the script is locked).
  PIPELINE.md               the steps below, each with deliverables, tools and a GATE.
  project.json
  story/script.md           copy of the script, verbatim.
  story/shot-list.md        every script line mapped to a real clip and timecode (see Step 00).
  01-assets/                characters/ locations/ objects/ style/  — each item: prompt.md (exact prompt, model, settings, attached refs) + takes + LOCKED.png once I approve.
  02-sound/                 dialogue clean-up of the live recording, room tone, SFX list, music bed. (No voice cloning; only if a line is unusable, flag it and ask.)
  03-shot-board/            one board frame per shot, taken FROM THE REAL FOOTAGE (contact sheets), with the new background noted. No drawn manga.
  04-higgsfield/            one folder per shot that gets a background swap: prompts.md, takes/, selects/.
  05-edit/                  assembly, the Newton's-law maths screen, captions, end card, QA, exports/ (versioned, never overwritten).
  input/README.md           points to the raw files in Qin Academy/ (do not move or copy the .MOV files; reference them).
  build_viewer.py + viewer_template.html   same idea as chet-gta: one tabbed page of all project files, retitled "ENGR 213 Files", no GTA styling.
Copy (do not move) the useful files from Qin Academy/engr213-ad-01/ into the right folders; leave the originals in place.
Add one routing line for this project to docs/MASTER-ROUTER.md and to the root AGENTS.md, like the Chet GTA line.

=== STEPS ===
Step 00 — Plan and shot map
- Transcribe ENGR213.MOV and Engr 213.MOV with the repo's local Whisper route (see vs-voice-captions / MASTER-ROUTER; if none is installed, tell me, don't install anything without the security gate).
- story/shot-list.md: for every line and action in the script → clip, in/out timecode, framing (presenter spot or desk spot), what's missing. Mark lines that are not in the footage (likely: pulse check, thermometer, the maths screen, the student waking up, the CTA) as PICKUP NEEDED.
- GATE: I approve the shot list.

Step 01 — Assets (prompts first, images only when I say go)
Use @kaye_creatives' method ("The Floating House", Higgsfield blog):
- ONE LOCATION = ONE PHOTOGRAPH. Never a multi-panel location sheet; the AI redraws the room in every panel.
- The second angle is made FROM the first: attach the approved plate as "THE ONLY SOURCE OF THE ROOM AND THE LIGHT"; only the camera moves.
- Every attached image gets one job, followed by "TAKE NOTHING ELSE".
- Prompt order: format → inputs → 4 HARD REQUIREMENTS → camera → the frame part by part (left/back/right/top/bottom) → light (the place's own light only) → realism from materials, not dirt → long NEGATIVE list.
- Fixing a take: name only the one wrong thing, "leave everything else as is". Never rewrite the whole prompt.
- Test in draft/low resolution first; upscale only the take I approve.
Deliverables:
  a. Location plate A — presenter spot (camera angle of refs/chet-front.jpg). Plate B — desk spot (angle of refs/student-desk.jpg), made with plate A attached. Both 9:16, empty of people, tables empty. Start from location-plates.md.
  b. Object plates — coffee cups (the red cup in refs/student-desk.jpg + white holiday cup) and Kraft Dinner (box front/back/open + bowl of cold mac and cheese). Real-brand route: I photograph the real items; AI only cleans them up. Start from product-sheet-prompts.md.
  c. Character sheets — wardrobe continuity only, for the background swap: Chet from the base sheet dressed in the ad wardrobe (codex-sheet-prompts.md §1b), and the student (§2). Faces must match the real people exactly.
  d. Style bible (01-assets/style/style.md): real phone footage at night, cool fluorescent light, black laminate tables, off-white walls, grey carpet, no stylisation.
- GATE: I approve every plate and sheet; LOCKED.png is the only reference used afterwards.

Step 02 — Sound: clean the live dialogue, list SFX (pulse "thump", thermometer beep, marker/pencil, the head lift, the collapse), pick a music bed. GATE.
Step 03 — Shot board from real frames + an animatic cut on the shot list with the live audio. GATE.
Step 04 — Higgsfield background swap per shot: keep the real people and their motion exactly; replace the room with plate A or B; dress the desk with the locked object plates. If a face or hand drifts, keep the original person layer and composite over the new plate in the edit. Ask before spending credits: total the credits for the whole list first. GATE per shot.
Step 05 — Edit: assemble, the maths screen (iPad screen recording, or a clean motion-graphics version of the same working), captions, the end card (logo, crash-course date, registration info — I will supply these), mix, QA (black/flash/silence/loudness, safe zones), export 1080x1920. GATE before publishing.

=== GUARDRAILS (put these in Canon) ===
- No visible text from the real room: the Chinese character (院) on the window blind and the street/neon outside must not appear in any plate or final shot. The blind is closed and blank.
- No AI-generated or altered faces or voices for Chet or the student. Their likeness is used with their consent.
- Brands: Tim Hortons and Kraft Dinner are real trademarks in a paid ad → the client's OK is needed; keep a generic no-logo version of each plate as a backup.
- Never modify or overwrite anything in Qin Academy/ (raw footage, Chet/ sheets) or any earlier export. New versions get -v2, -v3.
- Free/local tools first; run python tools/security_gate.py on any outside resource before running it.

=== KNOWN FIXES TO CARRY INTO CANON ===
1. The answer "2 hours 23 minutes ago" is correct only counted from the FIRST reading (30 °C). Working: T(t) = 20 + 10e^(−kt), T(1) = 28 → k = ln 1.25 ≈ 0.2231 /h; T = 37 → t = −ln 1.7 / k ≈ −2.378 h = 2 h 23 min before the first reading. Said after the second reading, it would be 3 h 23 min. On screen, label t = 0 as the first reading. Open question for me: keep the line as is, or reword?
2. "An hour later" needs a visual: a time card, a clock insert or more empty cups.
3. Write °C on screen.
4. Chet's glasses stay on in every shot; the student's death pose must match in S1, S2 and the end of S4.

=== OPEN QUESTIONS (put in §2) ===
Q1 S3 writing surface: iPad (recommended) or whiteboard? · Q2 end-card details (logo file, date, registration link) · Q3 the student's name, if any · Q4 brand approval (Tim Hortons, KD) · Q5 what CCEI1622 / CNCI7970 are for · Q6 Higgsfield plan and credit budget · Q7 the "2 h 23 min" line.

=== HOW TO REPORT BACK ===
After Step 00, stop. Show me: the folder tree, brainstorming.md §1–§2, story/shot-list.md, and a list of PICKUP NEEDED shots. Do not generate any images or spend any credits until I say "go Step 01".
```
