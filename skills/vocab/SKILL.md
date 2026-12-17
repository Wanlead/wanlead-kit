---
name: vocab
description: "Expert vocabulary for ANY field, at full depth: builds a saved map of ~300 terms in 15-20 groups once per topic, then picks the terms that matter for each prompt. Use for /vocab, 'what's the word for', 'what are the technical terms for', 'give my agent the vocabulary', 'teach me the terms', or when a request uses lay words in a specialist field."
---

# Vocab

Precise words get precise results. The user can't know every field's words, so this skill supplies them.
Maps live in `references/<topic>.md` next to this file. `references/gamedev.md` is the depth standard: every map must match it.

## Mode A: map (once per topic)
Run when no map for the topic exists in `references/`, or the user asks for a full vocabulary.

1. **Name the field precisely.** "Make my YouTube videos better" → video production + YouTube growth (two maps if needed).
2. **List 15-20 groups** that cover the whole craft, in this order: core concepts → techniques by area → materials/inputs → tools and named methods → style/aesthetics → structure/workflow → performance/quality measures. Use `gamedev.md` headings as the pattern.
3. **Fill each group with 10-40 terms**, ~300 total. Comma-separated, one line per group, abbreviation in parentheses. Include fundamentals AND advanced/named techniques a top professional would say.
4. **Tag tool-specific terms** with `[tool]` (e.g. `[UE]`, `[Premiere]`, `[Figma]`) and add a 2-4 line "fit" note at the top: which terms need which tools, and which the user's setup can't do.
5. **Always include a "Quality Checks" group**: how professionals measure good (numbers, tests, standards). These become binary checks in prompts.
6. **No invented terms.** Drop any term you can't define in one sentence. For a niche or fast-moving field, web-search the uncertain ones; cut what you can't confirm.
7. **Save** to `references/<topic-kebab>.md` with the header `# Vocabulary map: <Field>`. Tell the user: "Saved: <n> terms in <g> groups. Reused from now on, so this cost is one-time."

## Mode B: pick (every prompt)
1. Read only the matching map (build it first with Mode A if missing).
2. Pick the 8-15 terms that would change THIS request most. Table:
   `What you said / meant | Expert term | One-line meaning | Example prompt line`
3. Rewrite the user's request in one paragraph using the terms.
4. If `bible/` exists, append accepted terms to `bible/glossary.md`.

## Rules
- Map files are reference material: never paste a whole map into a prompt. Pick.
- Update a map when a session finds a missing term; keep groups sorted by importance.
- If the `wanlead-kit` repo is checked out, also copy a new map into its `skills/vocab/references/` and commit it, so every machine and cloud session gets it.
