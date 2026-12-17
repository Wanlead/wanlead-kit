# wanlead-kit

Memory that survives sessions, expert-grade prompts, and a rival-model judge, for Claude Code.

## Install (2 min)

```bash
bash install.sh                  # every project, on this computer (~/.claude)
```

```bash
bash install.sh --project ~/my-game   # one repo; commit .claude/ and CLAUDE.md so cloud sessions get it too
```

Then open a new Claude Code session in your project and type `/bible`.

For the rival judge, install one of these on the same machine (first found wins: agy → gemini → codex):
- Antigravity CLI `agy` (Google, Gemini models). macOS/Linux: `curl -fsSL https://antigravity.google/install.sh | bash`. Windows: `winget install Google.AntigravityCLI`. Run `agy` once to sign in with Google.
- Gemini CLI: `npm i -g @google/gemini-cli`
- Codex CLI: `npm i -g @openai/codex`

## What you get

| Type | What it does |
|---|---|
| `/bible` | Creates `bible/` in the project. INDEX.md + handoff.md load into every session, after `/clear`, and after compaction. |
| context guard (auto) | Warns at 250k tokens, forces a handoff save at 350k and tells you to `/clear`. Change with `KIT_CTX_WARN` / `KIT_CTX_LIMIT` in settings.json `env`. |
| `/prompt` | Rough idea → interview → expert terms → 10x version → pass/fail checks → attack the premise → plain-English playback → you say yes. |
| `/vocab` | The expert words for a field (game dev, web UI, video/photo/music/writing built in). |
| `/judge` | Tests run, then a different model family tries to break the change. Only findings it proves by a run get fixed. Loops until clean (max 3 rounds). |
| `/spell` | Saves a repeated correction or workflow as a skill, with a trust level. |
| `/prototypes` | 2-3 scrappy versions, compared, you pick. |
| `/replicate` | Match a reference image or video by screenshot loop until it matches. |
| `/debug-panel` | Live sliders for physics, controls, camera. |
| pstack | All pstack skills except `swarm`, typed by name: `/reframe`, `/sharpen`, `/in-your-own-words`, `/interrogate`, `/poteto-mode`, `/correct`, `/reflect`, `/recall`, ... They cost 0 tokens until you type them. |

## Typical loop

1. `/prompt make the car feel better when it lands`
2. Say yes to the rewritten prompt.
3. `/debug-panel` and tune by hand.
4. `/judge` before calling it done.
5. `/bible save` (or let the context guard tell you).

## Update or remove
- Update: pull this folder, run `bash install.sh` again (idempotent).
- Remove: delete the `wanlead-kit:start … wanlead-kit:end` block from CLAUDE.md, the two `/hooks/kit/` entries from settings.json, and the skill folders.
