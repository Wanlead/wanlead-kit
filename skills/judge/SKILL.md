---
name: judge
description: "Hostile cross-model review gate: a model from a different family (Antigravity/Gemini, else Codex) tries to break the change; only findings proven by a run survive; fix and repeat until clean. Use for /judge, 'check this', 'review my code', 'make sure it's correct', and before saying any code task is done."
---

# Judge

Same-family models grade each other generously. The judge must come from a different lab. Spend tokens on checking, not more drafting: most of the value is here.

## 1. Self-check first (cheap)
Run what already exists: tests, type check, lint, build, and every binary done-check from the prompt or `bible/INDEX.md`. Fix failures before calling a judge. Show the actual command output, not a summary.

## 2. Write the intent
Write `.kit-review/intent.md`: the goal in 2-3 plain sentences, the binary done-checks, and the files in scope. This is what the judge measures against, so the judge reviews like a teammate who knows the project, not a stranger reading a diff cold. The script also hands it `bible/INDEX.md` and `bible/rules.md`.

## 3. Call the rival judge
Run `bash <this skill dir>/scripts/cross_review.sh .kit-review/intent.md [base-ref]`.
- Order: Antigravity CLI `agy` → Gemini CLI `gemini` → Codex CLI `codex`. Force one with `KIT_JUDGE=agy`.
- Exit 4 (judge failed or printed nothing): NOT a pass. Show the user the error, fix the judge setup, rerun.
- Exit 3 (none installed): spawn a fresh `general-purpose` subagent with `.kit-review/brief.md` as its whole brief, and tell the user once: "Reviewed by Claude only (same family, more lenient). Install Antigravity CLI for a rival judge."

## 4. Verify every finding (only proven ones survive)
For each finding, run its repro yourself. Keep it only if the output shows the failure and the failure breaks the intent. Drop the rest and count why. Merge findings with the same root cause. For a kept finding, first write a failing test that captures it when the project has tests.

## 5. Fix and repeat
Fix kept findings at the root cause. Rerun step 1, then step 3. Stop when the judge reports NO FINDINGS or nothing it reports survives verification. Max 3 rounds; if round 3 still has kept findings, stop and show them to the user.

## 6. Report
- **Verdict:** CLEAN (judge: name, rounds: n) or NOT CLEAN (list).
- **Proof:** the commands run and their pass output (tests, done-checks).
- **Fixed:** one line per verified finding.
- **Dropped:** count per reason.

Never write "100% correct". Write what was checked and passed. Unchecked areas are named as unchecked.
