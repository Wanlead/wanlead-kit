---
name: prototypes
description: "Build 2-3 scrappy competing prototypes fast to find what works or feels fun before polishing. Use for /prototypes, 'try a few versions', 'which approach', 'explore directions', 'is this fun', or before a big build when the direction is unclear."
---

# Prototypes

Find the direction cheaply. Polish comes later, only for the winner.

1. **Vision check.** One sentence: what experience are we testing? If the user can't answer, help them narrow it first (2-3 options, pick one).
2. **Pick 2-3 directions** that differ in a way that matters (mechanic, art style, architecture), not cosmetics. For visuals, prefer styles models do well (scenery, voxel, low-poly, stylized) over realistic faces. Use an existing engine or template when one fits.
3. **Build each as scrappy as possible**: one file or folder each under `prototypes/<name>/`, greybox art, hardcoded values, no tests. Time-box: smallest thing that answers the question. Build them one after another in this thread, or one subagent each (max 3) when they are independent. No swarms.
4. **Make each runnable in one command** and add a tweak panel for the main feel parameters (see `debug-panel` skill).
5. **Compare** in a table: what each answers, what felt right, what broke, screenshot or recording path. Use binary observations where possible ("car flips on landing: yes/no").
6. **Recommend one** with the reason from what you observed. The user picks. Log the pick in `bible/decisions.md` if it is a one-way door; delete the losers or move them to `prototypes/_archive/`.
