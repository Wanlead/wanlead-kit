#!/usr/bin/env python3
"""SessionStart hook: load the project bible into context.

Fires on startup, resume, /clear and after compaction, so a fresh or
compacted session starts with the same memory. Loads only the two small
files (INDEX.md, handoff.md). Everything else in bible/ is read on demand.
"""
import json
import os
import sys

MAX_CHARS = 12000  # hard cap so a bloated bible cannot eat the context


def find_bible(start):
    d = os.path.abspath(start)
    while True:
        cand = os.path.join(d, "bible")
        if os.path.isfile(os.path.join(cand, "INDEX.md")):
            return cand
        parent = os.path.dirname(d)
        if parent == d:
            return None
        d = parent


def read(path):
    try:
        with open(path, encoding="utf-8", errors="replace") as f:
            return f.read().strip()
    except OSError:
        return ""


def main():
    try:
        data = json.load(sys.stdin)
    except Exception:
        data = {}
    if not isinstance(data, dict):
        data = {}
    cwd = data.get("cwd")
    if not isinstance(cwd, str) or not cwd:
        cwd = os.environ.get("CLAUDE_PROJECT_DIR") or os.getcwd()
    source = str(data.get("source") or "startup")
    bible = find_bible(cwd)

    if not bible:
        msg = (
            "[kit] No bible/ in this project. If this is ongoing work (not a one-off question), "
            "offer once: 'Run /bible to set up project memory?'"
        )
    else:
        index = read(os.path.join(bible, "INDEX.md"))
        handoff = read(os.path.join(bible, "handoff.md"))
        body = f"## bible/INDEX.md\n{index}"
        if handoff:
            body += f"\n\n## bible/handoff.md (last session's state)\n{handoff}"
        if len(body) > MAX_CHARS:
            body = body[:MAX_CHARS] + "\n[kit] bible truncated: INDEX.md + handoff.md exceed the cap. Run /bible compact."
        why = {
            "compact": "Context was just compacted. Trust the bible over your compacted summary where they differ.",
            "clear": "Context was cleared. Resume from handoff.md.",
        }.get(source, "Session start.")
        msg = (
            f"[kit] Project bible loaded from {bible} ({why})\n"
            "Other bible files (glossary.md, rules.md, decisions.md, references/) are read only when needed.\n\n"
            + body
        )

    print(json.dumps({"hookSpecificOutput": {"hookEventName": "SessionStart", "additionalContext": msg}}))


if __name__ == "__main__":
    try:
        main()
    except Exception:
        pass  # never break session start
