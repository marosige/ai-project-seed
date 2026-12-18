# Changelog

Format: [Keep a Changelog](https://keepachangelog.com/), versioning: [SemVer](https://semver.org/).

## [Unreleased]

### Added
- AFK keep-awake controls a running Amphetamine: indefinite session with display sleep allowed, restored afterwards (untested on a Mac)

## [0.1.0] - 2026-12-18

### Added
- Frame: `project.config.yaml`, wireframe template, `AGENTS.md` base rules for all agents, pointer files for Claude Code, Gemini CLI, Copilot, Cursor
- `BOARD.md` task board (Testing, In progress, Todo, Backlog, Done), feature request intake, `/board` status with clickable tasks
- Session menu (Dev only / Feature branches, Together / AFK, free text), `/session`, `/afk`; Together = silent capture mode
- AFK mode: task selection, parallel worktrees in Feature branches mode, end-of-AFK ritual, optional keep-awake (`scripts/keep-awake.sh`)
- Review gate (Sonnet implements, Opus reviews), owner approval for every merge
- `docs/rules/`: web app/PWA, Mac app, Android + TV, WoW addon (developer options, diagnostics), input, controller, settings page
- `docs/DEPLOYMENT.md`: live (`main`) vs test (`dev`) versions, hosting and DNS checklist
- Migration of existing or empty repos: scope menu, topic branches, `Migration:` commit footer
- `scripts/topic.sh`, `scripts/init.sh` (hooks, Dev only mode), CI checks, PR template

### Changed
- Everything in the repo is English; chat follows the user's language
- `main` = serious versions, `dev` = free integration branch; release needs no open Todo
- Branch types follow Conventional Commits, names derive from the task title
