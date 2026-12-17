#!/usr/bin/env python3
"""UserPromptSubmit hook: watch context size and force a handoff before quality drops.

Reads the live context size from the transcript (the last main-thread
assistant turn's input + cache tokens). Thresholds come from env vars:
  KIT_CTX_WARN   default 250000  -> finish the current unit, then save
  KIT_CTX_LIMIT  default 350000  -> save handoff to the bible now, tell the user to /clear
Silent below WARN, so it costs zero tokens most of the time.
"""
import json
import os
import sys

TAIL_BYTES = 4 * 1024 * 1024  # the last assistant turn is near the end; skip the rest


def context_tokens(path):
    try:
        with open(path, "rb") as fb:
            fb.seek(0, os.SEEK_END)
            size = fb.tell()
            fb.seek(max(0, size - TAIL_BYTES))
            if size > TAIL_BYTES:
                fb.readline()  # drop the partial first line
            lines = fb.read().decode("utf-8", "replace").splitlines()
    except OSError:
        return 0
    last = None
    for line in lines:
        if '"assistant"' not in line:
            continue
        try:
            d = json.loads(line)
        except ValueError:
            continue
        if not isinstance(d, dict) or d.get("type") != "assistant" or d.get("isSidechain"):
            continue
        msg = d.get("message")
        u = msg.get("usage") if isinstance(msg, dict) else None
        if isinstance(u, dict):
            last = u
    if not last:
        return 0
    return sum(as_int(last.get(k), 0) for k in (
        "input_tokens", "cache_creation_input_tokens", "cache_read_input_tokens"))


def as_int(v, default):
    try:
        return int(float(str(v).lower().replace("k", "e3")))
    except (TypeError, ValueError):
        return default


def main():
    data = json.load(sys.stdin)
    path = data.get("transcript_path") if isinstance(data, dict) else None
    if not isinstance(path, str) or not path:
        return
    warn = as_int(os.environ.get("KIT_CTX_WARN"), 250000)
    limit = as_int(os.environ.get("KIT_CTX_LIMIT"), 350000)
    used = context_tokens(path)
    if used < min(warn, limit):  # a WARN set above LIMIT must not silence the limit
        return
    k = used // 1000
    if used >= limit:
        msg = (
            f"[kit] CONTEXT {k}k tokens (limit {limit // 1000}k). Output quality degrades from here. "
            "Before anything else: run the /bible save step (write bible/handoff.md: goal, done, in progress, "
            "next action, open questions, files touched). Then answer the user's message briefly and end with: "
            "'Context is full. Run /clear — the bible reloads automatically.'"
        )
    else:
        msg = (
            f"[kit] Context {k}k tokens (warn {warn // 1000}k, limit {limit // 1000}k). Finish the current unit "
            "of work, then save state with /bible save. Send bulk reads/searches to subagents, not this thread."
        )
    print(json.dumps({"hookSpecificOutput": {"hookEventName": "UserPromptSubmit", "additionalContext": msg}}))


if __name__ == "__main__":
    try:
        main()
    except Exception:
        pass  # a broken guard must never block the user's prompt
