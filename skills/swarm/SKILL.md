---
name: swarm
description: "Disabled in this setup. Use for /swarm."
disable-model-invocation: true
---

# Swarm (disabled)

Swarm is turned off on purpose. When a skill or playbook says to fan out with swarm:

1. Do the slices one after another in this thread, or
2. Use at most 3 subagents, one per independent slice, then merge their reports yourself.

Tell the user in one line: "Swarm is off; ran <n> slices sequentially / with <n> subagents."
