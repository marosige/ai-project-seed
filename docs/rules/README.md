# Rules by project type

Read only the files whose **Applies when** matches `project.config.yaml → project.type` and `project.platforms`.
Each rule file starts with an `Applies when:` line. Add new categories here.

| Category | `type` / platform | Rule files |
|---|---|---|
| Web app / PWA | `web-app`, `pwa` | `web-app.md`, `input.md`, `controller.md`, `settings-page.md` |
| Mac app | `mac-app` | `mac-app.md`, `input.md`, `controller.md`, `settings-page.md` |
| Android app (phone, tablet, Android TV) | `android-app` | `android.md`, `input.md`, `controller.md`, `settings-page.md` |
| WoW addon | `wow-addon` | `wow-addon.md` |
| API, CLI, library, bot, other | anything else | none (base rules only) |

Mac power: AFK keep-awake knows Amphetamine (see `docs/AGENT_WORKFLOW.md` AFK step 3).

`controller.md` applies only if the software supports controllers (`project.controller: true`).
Where a rule file is missing or marked `TODO(owner)`, follow the base rules and add a task to `BOARD.md`.
