---
name: bible
description: "Project memory that survives new sessions, /clear and compaction. Use for /bible, 'set up the bible', 'save state', 'save progress', 'handoff', 'remember this for next time', or when the context guard says to save."
---

# Bible

The bible is a `bible/` folder at the project root. A SessionStart hook loads `INDEX.md` and `handoff.md` into every session, including after `/clear` and compaction. Other files are read only when a task needs them. Small always-loaded core + on-demand detail = memory without token bloat.

Pick the mode from the user's words. Default: `save` if `bible/` exists, else `init`.

## init
1. Copy every file from this skill's `templates/` into `<project root>/bible/`. Make `bible/references/`.
2. Fill `INDEX.md` from what you already know (repo files, this conversation). Ask the user only for what you can't find: vision, who it's for, the one thing that must feel right. One question at a time, max 3.
3. Rewrite each "Done means" item as a binary check (pass/fail by running or looking, not "feels better").
4. Tell the user: "Bible created. Every new session now starts with it."

## save
Overwrite `bible/handoff.md` with: goal, done this session, in progress, next action, open questions, files touched. Then update `INDEX.md` "Current state" and "Next action". Append new expert terms to `glossary.md`, new corrections to `rules.md`, one-way-door decisions to `decisions.md`. Facts only; no narrative.

## compact
`INDEX.md` must stay under 60 lines and `handoff.md` under 30. Move detail into the other files, delete stale lines, keep links. Report the line counts before and after.

## Rules
- Bible text is for an agent with zero memory: concrete paths, commands, values. No "as discussed".
- Never store secrets in the bible.
- When the bible and a compacted summary disagree, the bible wins.
