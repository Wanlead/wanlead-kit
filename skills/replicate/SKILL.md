---
name: replicate
description: "Match a reference image, video or recording closely by iterating with screenshots until it matches; also analyze a screen recording of what's wrong. Use for /replicate, 'make it look like this', 'match this reference', 'copy this style', or when the user shares a screenshot or video of a bug or a look they want."
---

# Replicate

Keep iterating until the output matches the reference. Do not stop at "close enough" while differences remain.

1. **Store the reference** in `bible/references/` (or `references/` if no bible) with a one-line note of what matters in it.
2. **If it's a video**, pull frames: `ffmpeg -i <video> -vf fps=2 bible/references/frames/<name>_%03d.png`. Look at the frames around what the user points at. Describe what you see in expert terms (`vocab` skill) before changing anything.
3. **List the differences** between reference and current output as a checklist of concrete properties: layout, colors (hex), sizes (px), lighting, camera angle, timing (ms). Each item is pass/fail.
4. **Loop** (persistent mode):
   1. Change the code for the top unchecked items.
   2. Screenshot the result with Playwright (`require('playwright')`, `chromium.launch()`), same viewport as the reference.
   3. Compare side by side and recheck the list. For pixel parity, diff the images (`compare` from ImageMagick or pixelmatch) and report the mismatch %.
   4. Repeat until every item passes or 8 rounds; then show the remaining gaps.
5. **Report** with the final screenshot next to the reference and the checklist.
