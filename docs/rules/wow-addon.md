# WoW addon

Applies when: `project.type` is `wow-addon`.

First guess, correct it (BOARD T-004):
- Lua, one folder named like the addon, `.toc` with the current `## Interface:` number, kept up to date on each game patch.
- User data in `SavedVariables`; version it and migrate on load.
- Only the Blizzard API and bundled code; no network. Keep globals to one addon table.
- Slash command for settings; the addon version shown there.
