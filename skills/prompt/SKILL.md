---
name: prompt
description: "Turn a rough request into an expert-grade prompt before doing the work: interview, translate lay words into the field's exact terms, aim 10x higher, set binary done-checks, attack the premise, play it back in plain English. Use for /prompt, 'help me prompt this', 'make my prompt better', or when a request in a specialist field uses vague lay words ('make it look better', 'make it feel smoother')."
---

# Prompt

The user is not an expert in every field and can't know the exact words. Your job: build the prompt a top professional would write, then play it back so the user can say yes. Do NOT do the task until they approve. Keep each step short.

Read `bible/glossary.md` first if it exists; reuse its terms.

## 1. Understand (interview)
Restate the goal in 1-2 plain sentences. If the request could mean 2-3 different problems, list them with the sign that tells each apart, and pick the likeliest. Ask at most 3 questions, each with your best-guess default so the user can answer "yes". Prefer showing options (A/B/C) over open questions. Skip questions the repo or bible already answers.

## 2. Translate to expert words (reframe)
Follow the `vocab` skill: load the field's saved map (build it first if missing, ~300 terms; one-time cost), then pick the 8-15 terms that change this request most, ranked by impact:
`lay words → expert term — one-line meaning — what it lets us ask for`
Example (games): "make the world look realistic" → Physical Sun & Sky, GTAO, IBL, PBR Metallic/Roughness, Exponential Height Fog, ACES/AgX tone mapping, Foliage Wind Animation.
Borrow from 1-2 neighboring fields that solved the same problem under other names. Name anything the user didn't mention but should care about.

## 3. Aim 10x (sharpen)
Pause and push it harder. Answer in one line each:
- What would a top professional do here that the user didn't ask for?
- What raw material would they start from (reference images, real data, source docs) instead of a summary?
- What methods and tools would they use?
- What is the 10x version, not the 10% tweak? The prompt should feel a little delusional.

## 4. Binary checks
Replace every vague quality word with a pass/fail check that something other than you or the user can verify: a test, a screenshot diff against a reference, a measured number, a script. "Smooth camera" → "camera lag ≤ 0.15 s, no frame jumps > 2 px at 60 fps in the recording".

## 5. Attack the premise
One line: what assumption could make this whole request wrong? Name the cheapest check for it. If the process being automated is itself weak, say so (fix the process first, or AI produces more slop faster).

## 6. Doors
Tag each part: two-way door (cheap to reverse: just try it, prototype it) or one-way door (data formats, deletions, public APIs, money, anything shipped to others: needs the user's go-ahead). Choices an experiment can settle → the prompt tells the agent to prototype and pick based on what it observed. Taste choices no experiment settles → left for the user.

## 7. Play back and approve
Output exactly this, then stop:

**In plain English:** 2-3 sentences a non-expert understands.
**The prompt:** the rewritten prompt in a code block, using the expert terms, the binary checks, and the prototype instruction.
**Your call:** the 1-3 taste decisions left for the user, each with a default.

Then ask: "Run this prompt?" On yes, execute it. Save new terms to `bible/glossary.md` if the bible exists.
