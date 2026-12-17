<!-- wanlead-kit:start (managed by wanlead-kit/install.sh; edit the kit, not this block) -->
# Kit: workflow rules

## Memory
- `bible/` at the project root is the source of truth. INDEX.md + handoff.md load at every session start and after compaction. Trust it over compacted summaries.
- Save state (`/bible save`) at the end of a work unit, before `/clear`, and when the context guard says so. A fresh session with a good handoff beats a long one past ~350k tokens.

## Before work
- Vague request in a specialist field (lay words like "look better", "feel smoother") → run `/prompt` first: expert terms, 10x ambition, binary done-checks, plain-English playback, then wait for "yes".
- Ambition: before starting, pause and ask what the 10x version is, not the 10% tweak.
- Attack the premise: if two fixes built on the same assumption fail, test the assumption before a third fix.
- Doors: two-way door (cheap to undo) → just do it, prototype, show result. One-way door (deletes, data formats, public APIs, money, anything sent to others) → get a yes first.

## Doing work
- Every quality word becomes a pass/fail check that a test, script, screenshot or measurement can settle.
- Choices an experiment can settle → prototype and decide from what you observed. Taste choices → the user's call.
- Token economy: bulk reads, searches and logs go to subagents; this thread keeps summaries. Read only the file region you need. No re-reading files you just wrote.
- Max 3 parallel subagents. No swarms.

## Done means reviewed
- No code task is "done" until `/judge` passed: self-checks run green, then a rival-family judge (Antigravity/Gemini/Codex) tried to break it, and only run-proven findings were fixed.
- Report what was checked and its output. Never claim "100% correct"; name what was not checked.

## Learning
- Same correction twice → `/spell` it (enforcer first: structure > test/lint > skill > prose).
- Don't write the user's own posts or final opinions for them unless asked; draft options, they decide.
<!-- wanlead-kit:end -->
