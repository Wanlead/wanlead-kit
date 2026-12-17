#!/usr/bin/env bash
# wanlead-kit installer. Idempotent: run it again to update.
#
#   bash install.sh                    # install for every project (~/.claude)
#   bash install.sh --project <dir>    # install into one repo (<dir>/.claude + <dir>/CLAUDE.md), commit it
#   add --no-pstack to skip the pstack skills
set -euo pipefail

KIT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PSTACK_REPO="https://github.com/backnotprop/pstack"
PSTACK_REF="6bece8d512647b86e9767a82d5ce79814c8fcd32"
# pstack's swarm is replaced by the kit's "disabled" stub (kit skills win on a name clash).

mode=user; project=""; with_pstack=1
while [[ $# -gt 0 ]]; do
  case "$1" in
    --project) mode=project; project="$(cd "${2:?--project needs a dir}" && pwd)"; shift 2 ;;
    --no-pstack) with_pstack=0; shift ;;
    -h|--help) sed -n '2,7p' "$0"; exit 0 ;;
    *) echo "unknown option: $1" >&2; exit 2 ;;
  esac
done

if [[ $mode == user ]]; then
  target="$HOME/.claude"; claude_md="$target/CLAUDE.md"
  hook_dir_expr='$HOME/.claude/hooks/kit'
else
  target="$project/.claude"; claude_md="$project/CLAUDE.md"
  hook_dir_expr='$CLAUDE_PROJECT_DIR/.claude/hooks/kit'
fi
settings="$target/settings.json"

# Check settings.json BEFORE touching anything, so a bad file never leaves a half install.
python3 - "$settings" <<'PY'
import json, os, sys
p = sys.argv[1]
if not os.path.exists(p):
    sys.exit(0)
try:
    with open(p, encoding="utf-8") as f:
        s = json.load(f)
except ValueError as e:
    sys.exit(f"STOP: {p} is not valid JSON ({e}). Fix or move it, then rerun. Nothing was installed.")
if not isinstance(s, dict):
    sys.exit(f"STOP: {p} must be a JSON object. Nothing was installed.")
for key in ("hooks", "env"):
    if s.get(key) is not None and not isinstance(s[key], dict):
        sys.exit(f'STOP: "{key}" in {p} must be an object. Nothing was installed.')
for event, groups in (s.get("hooks") or {}).items():
    if not isinstance(groups, list):
        sys.exit(f'STOP: hooks.{event} in {p} must be a list. Nothing was installed.')
PY

mkdir -p "$target/skills" "$target/hooks/kit"

echo "1/4 skills -> $target/skills"
keep="$(mktemp -d)"
# Vocab maps the user built are theirs: carry them across the reinstall (kit-shipped maps are updated).
[[ -d "$target/skills/vocab/references" ]] && cp -R "$target/skills/vocab/references" "$keep/"
for s in "$KIT"/skills/*/; do
  name="$(basename "$s")"
  rm -rf "$target/skills/$name"
  cp -R "$s" "$target/skills/$name"
done
if [[ -d "$keep/references" ]]; then
  cp -Rn "$keep/references/." "$target/skills/vocab/references/" 2>/dev/null || true
fi
rm -rf "$keep"
chmod +x "$target"/skills/judge/scripts/*.sh

echo "2/4 hooks -> $target/hooks/kit"
cp "$KIT"/hooks/*.py "$target/hooks/kit/"
chmod +x "$target"/hooks/kit/*.py

echo "3/4 settings + CLAUDE.md"
python3 - "$settings" "$hook_dir_expr" "$claude_md" "$KIT/CLAUDE.kit.md" <<'PY'
import json, os, re, sys
settings_path, hook_dir, claude_md, block_path = sys.argv[1:5]
KIT_SCRIPTS = ("bible_load.py", "context_guard.py")

s = {}
if os.path.exists(settings_path):
    with open(settings_path, encoding="utf-8") as f:
        s = json.load(f)
if not isinstance(s.get("hooks"), dict):
    s["hooks"] = {}
if not isinstance(s.get("env"), dict):
    s["env"] = {}
hooks = s["hooks"]

def is_kit(h):
    cmd = h.get("command", "") if isinstance(h, dict) else ""
    return any(cmd == f'python3 "{d}/{n}"' for n in KIT_SCRIPTS
               for d in ("$HOME/.claude/hooks/kit", "$CLAUDE_PROJECT_DIR/.claude/hooks/kit"))

def put(event, script, timeout):
    groups = hooks.setdefault(event, [])
    kept = []
    for g in groups:
        if isinstance(g, dict) and isinstance(g.get("hooks"), list) and any(map(is_kit, g["hooks"])):
            g["hooks"] = [h for h in g["hooks"] if not is_kit(h)]
            if not g["hooks"]:
                continue  # group held only our old entry
        kept.append(g)
    kept.append({"hooks": [{"type": "command", "command": f'python3 "{hook_dir}/{script}"', "timeout": timeout}]})
    groups[:] = kept

put("SessionStart", "bible_load.py", 10)
put("UserPromptSubmit", "context_guard.py", 10)
s["env"].setdefault("KIT_CTX_WARN", "250000")
s["env"].setdefault("KIT_CTX_LIMIT", "350000")
os.makedirs(os.path.dirname(settings_path), exist_ok=True)
with open(settings_path, "w", encoding="utf-8") as f:
    json.dump(s, f, indent=2)
    f.write("\n")

with open(block_path, encoding="utf-8") as f:
    block = f.read().strip()
old = ""
if os.path.exists(claude_md):
    with open(claude_md, encoding="utf-8") as f:
        old = f.read()
pat = re.compile(r"<!-- (?:claude|wanlead)-kit:start.*?<!-- (?:claude|wanlead)-kit:end -->", re.S)  # old name too
new = pat.sub(lambda _: block, old, count=1) if pat.search(old) else (old.rstrip() + "\n\n" + block + "\n").lstrip()
with open(claude_md, "w", encoding="utf-8") as f:
    f.write(new)
PY

if [[ $with_pstack == 1 ]]; then
  echo "4/4 pstack (pinned ${PSTACK_REF:0:7}; swarm disabled)"
  tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
  git -C "$tmp" init -q && git -C "$tmp" remote add origin "$PSTACK_REPO"
  git -C "$tmp" fetch -q --depth 1 origin "$PSTACK_REF" && git -C "$tmp" checkout -q FETCH_HEAD
  for s in "$tmp"/skills/*/; do
    name="$(basename "$s")"
    [[ -e "$KIT/skills/$name" ]] && continue   # kit skill wins on a name clash
    rm -rf "$target/skills/$name"
    cp -R "$s" "$target/skills/$name"
  done
  # pstack skills link ../../README.md and ../../docs/ from skills/<name>/, so put them there.
  rm -rf "$target/docs/guide" "$target/docs/harness"; mkdir -p "$target/docs"
  cp -R "$tmp/docs/guide" "$tmp/docs/harness" "$target/docs/"
  cp "$tmp/README.md" "$target/README.md"
  # Subagents poteto-mode spawns. Cursor model slug -> Claude Code alias; point at the installed skill.
  mkdir -p "$target/agents"
  cp "$tmp/agents/comment-sicko.md" "$target/agents/"
  sed -e 's/^model: .*/model: opus/' -e '/^is_background:/d' "$tmp/agents/poteto-agent.md" > "$target/agents/poteto-agent.md"
  printf '\nIn Claude Code the skill is at `~/.claude/skills/poteto-mode/SKILL.md` or `.claude/skills/poteto-mode/SKILL.md` in the project. Swarm is disabled: see the swarm skill.\n' >> "$target/agents/poteto-agent.md"
else
  echo "4/4 pstack skipped"
fi

echo
echo "Installed. Start a new Claude Code session, then in your project type: /bible"
