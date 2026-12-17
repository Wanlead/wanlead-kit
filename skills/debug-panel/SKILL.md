---
name: debug-panel
description: "Add a live tweak panel and debug overlay so feel parameters (physics, controls, camera, timings) can be tuned while the app runs instead of by re-prompting. Use for /debug-panel, 'let me tweak', 'add sliders', 'debug menu', 'tuning', or when the user keeps asking for small number changes."
---

# Debug panel

Tuning by prompt is slow and costs tokens. Give the user sliders.

1. **Collect the parameters** that control feel (gravity, speed, friction, torque, jump height, camera damping, FOV, colors, timings) into one config object/file. No magic numbers left in logic.
2. **Add a panel** with the project's stack: web → `lil-gui`; Unity → an in-game IMGUI/UI Toolkit panel; Godot → an editor-exported vars + in-game Control panel; native/C++ → Dear ImGui. Toggle with a key (default `` ` ``), hidden in release builds.
3. **Add an overlay**: FPS, frame time, key state values (velocity, grounded, angle), and toggles for slow-mo, frame step, collider gizmos.
4. **Add "Copy values"** that outputs the current config as JSON so the user can paste the tuned numbers back; save the chosen values as the new defaults.
5. **Done when:** every listed parameter changes the running app live, and Copy values round-trips (paste → same behavior).
