---
name: spell
description: "Save a repeated correction or workflow as a reusable skill ('spell') so no future session repeats the mistake. Use for /spell, 'save this as a skill', 'remember to always', 'don't do that again', 'make this repeatable', or when the user corrects the same thing a second time."
---

# Spell

Turn a correction or a workflow that worked into something a future session follows without being told.

1. **Restate in plain English.** In 2-3 sentences: what triggers it, what to do, what "done" looks like. Ask: "Save this?" Do not save until the user confirms.
2. **Pick the strongest enforcer, highest first:**
   1. Code structure that makes the mistake impossible (one config file, one function to call).
   2. A test, lint or script that fails with a message naming the fix.
   3. A skill (steps + binary checks) for workflows.
   4. One line in `bible/rules.md` for judgment calls only.
3. **Write a skill** (when 3 is the pick) to `.claude/skills/<name>/SKILL.md` for this project, or `~/.claude/skills/<name>/SKILL.md` for every project (ask which; default project). Format:
   - frontmatter `name`, and `description` that names the exact trigger words the user says
   - numbered steps, each one action
   - "Done when:" binary checks only
   - under 40 lines
4. **Log it** as a row in `bible/rules.md`: rule | enforced by | date.
5. **Trust ladder.** New spells start at level 1 (you run it while the user watches). Say which level it's at:
   1. Paired: runs only when asked, user checks output.
   2. Narrow + checked: auto-triggers, but its binary checks must pass.
   3. Guarded automation: runs unattended (hook or schedule) on two-way-door work only.
   Move up a level only after it passes its checks on real work several times.

When the model changes (new Claude version), offer to retire spells that only patched old model mistakes: test without each, keep the ones still needed.
