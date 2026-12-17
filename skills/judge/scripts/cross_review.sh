#!/usr/bin/env bash
# Cross-family review: hand the change to a model from a DIFFERENT family than Claude.
# Same-family models grade each other generously; a rival family is a harsher judge.
#
# Usage: cross_review.sh <intent-file> [base-ref]
#   intent-file  plain-English goal + binary done-checks (written by the review skill)
#   base-ref     git ref to diff against (default: merge-base with origin/HEAD, else HEAD)
# Env:
#   KIT_JUDGE       force one of: agy | gemini | codex   (default: first one installed)
#   KIT_JUDGE_ARGS  extra flags for the judge CLI, e.g. "--model gemini-3-pro"
# Exit: 0 report written | 2 bad usage | 3 no cross-family judge installed | 4 judge failed
set -euo pipefail

intent_file="${1:-}"
[[ -n "$intent_file" && -f "$intent_file" ]] || { echo "usage: cross_review.sh <intent-file> [base-ref]" >&2; exit 2; }
intent_file="$(cd "$(dirname "$intent_file")" && pwd)/$(basename "$intent_file")"   # survive the cd below

root="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
cd "$root"
out_dir="$root/.kit-review"
mkdir -p "$out_dir"
if [[ -d .git ]] && ! grep -qx '.kit-review/' .git/info/exclude 2>/dev/null; then
  echo '.kit-review/' >> .git/info/exclude
fi

base="${2:-}"
if [[ -z "$base" ]] && git rev-parse --git-dir >/dev/null 2>&1; then
  base="$(git merge-base HEAD origin/HEAD 2>/dev/null || git rev-parse --verify -q HEAD 2>/dev/null || true)"
fi

brief="$out_dir/brief.md"
{
  echo "# Review brief"
  echo
  echo "You are a hostile reviewer from a different AI lab than the author. Your job is to BREAK this change."
  echo "Do NOT edit any project file. Do NOT fix anything. Only report."
  echo
  echo "## Intent and done-checks (what the change must do)"
  cat "$intent_file"
  echo
  if [[ -f bible/INDEX.md ]]; then
    echo "## Project context (bible/INDEX.md)"; cat bible/INDEX.md; echo
  fi
  if [[ -f bible/rules.md ]]; then
    echo "## Project rules (bible/rules.md)"; cat bible/rules.md; echo
  fi
  echo "## The change"
  if git rev-parse --git-dir >/dev/null 2>&1; then
    if [[ -n "$base" ]]; then
      echo "Diff against $base (committed + uncommitted):"
      echo '```diff'
      git diff "$base" -- . ':(exclude).kit-review' || true
      echo '```'
    else
      echo "Repo has no commits yet: every file below is new."
    fi
    new_flags=(--others --exclude-standard)
    [[ -z "$base" ]] && new_flags+=(--cached)   # no commits: staged files are new too
    git ls-files -z "${new_flags[@]}" -- . ':(exclude).kit-review' | sort -zu \
      | while IFS= read -r -d '' f; do printf 'NEW FILE (read it): "%s"\n' "${f//$'\n'/\\n}"; done
  else
    echo "Not a git repo. Review the files listed in the intent."
  fi
  cat <<'EOF'

## What to report
Read any project file you need. For each finding give:
1. Title (one line)
2. File and line
3. Exact command or steps that reproduce it (a test, a script, an input)
4. What happens vs what the intent requires
5. Severity: blocker | bug | risk

Look hardest at: logic errors, unhandled edge cases (empty, zero, negative, huge, concurrent, offline),
off-by-one, wrong units, race conditions, security (injection, secrets, unsafe input), done-checks that
are not actually met, and claims in the intent the code does not back up.
Skip style, naming and taste. "No findings" is a valid answer: say exactly "NO FINDINGS".
EOF
} > "$brief"

judge="${KIT_JUDGE:-}"
if [[ -z "$judge" ]]; then
  for j in agy gemini codex; do
    if command -v "$j" >/dev/null 2>&1; then judge="$j"; break; fi
  done
fi
if [[ -n "$judge" ]] && ! command -v "$judge" >/dev/null 2>&1; then
  echo "NO_CROSS_FAMILY_JUDGE: KIT_JUDGE=$judge is not installed" >&2; exit 3
fi
[[ -n "$judge" ]] || { echo "NO_CROSS_FAMILY_JUDGE: install Antigravity CLI (agy), Gemini CLI (gemini) or Codex CLI (codex)" >&2; exit 3; }

n=1; while [[ -e "$out_dir/report-$n.md" ]]; do n=$((n + 1)); done
report="$out_dir/report-$n.md"
ask="Read the file .kit-review/brief.md in the current directory and do exactly what it says. Output only the findings."

# shellcheck disable=SC2086
case "$judge" in
  agy)    agy -p "$ask" ${KIT_JUDGE_ARGS:-} > "$report" ;;
  gemini) gemini -p "$ask" ${KIT_JUDGE_ARGS:-} > "$report" ;;
  codex)  codex exec ${KIT_JUDGE_ARGS:-} "$ask" > "$report" ;;
  *) echo "unknown KIT_JUDGE=$judge (use agy, gemini or codex)" >&2; exit 2 ;;
esac || { echo "judge $judge failed; partial output in $report" >&2; exit 4; }

# Some agent CLIs (reported for agy) print nothing when stdout is not a terminal.
# Retry once inside a pseudo-terminal before giving up. Empty output is NEVER a clean review.
if [[ ! -s "$report" ]] && command -v script >/dev/null 2>&1; then
  cmd="$(printf '%q ' "$judge")"
  case "$judge" in
    codex) cmd+="exec ${KIT_JUDGE_ARGS:-} $(printf '%q' "$ask")" ;;
    *)     cmd+="-p $(printf '%q' "$ask") ${KIT_JUDGE_ARGS:-}" ;;
  esac
  rc=0
  if script -qec true /dev/null >/dev/null 2>&1; then
    script -qec "$cmd" /dev/null > "$report" 2>&1 || rc=$?        # util-linux (Linux); -e passes the judge's exit code
  else
    script -q /dev/null bash -c "$cmd" > "$report" 2>&1 || rc=$?  # BSD (macOS)
  fi
  tr -d '\r' < "$report" > "$report.tmp" && mv "$report.tmp" "$report"
  if [[ $rc -ne 0 ]]; then
    echo "judge $judge failed in terminal retry (exit $rc); its output is in $report. Not a clean review." >&2
    exit 4
  fi
fi
if [[ ! -s "$report" ]] || ! grep -q '[^[:space:]]' "$report"; then
  echo "judge $judge returned no output; not a clean review. Run it by hand: $judge -p \"...\"" >&2
  exit 4
fi

echo "judge=$judge report=$report"
