# Controller support

Applies when: `project.controller: true` in `project.config.yaml` (web app, Mac app, Android app).

- **On-screen hints:** a group of pills placed where it fits the design (usually a bottom bar). Each pill = universal glyph + one-word action, in order of importance (e.g. `[confirm] Select  [back] Back  [menu] Menu`).
- **Universal:** Xbox, PlayStation and Nintendo layouts are all supported. Glyphs follow the connected controller (detect it, fall back to neutral position-based glyphs).
- **Confirm button setting:** the user chooses `Nintendo style` (east button confirms) or `Sony/Xbox style` (south button confirms). Back/cancel is the opposite button. Default from the detected controller type. The hints must reflect the setting.
- Hints show only while the last used input is a controller (see `input.md`).
- Mac app pairing: see `mac-app.md`. Android TV also takes the remote: see `android.md`.
