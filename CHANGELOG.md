# Changelog

Format: [Keep a Changelog](https://keepachangelog.com/), versioning: [SemVer](https://semver.org/).

## [Unreleased]

### Added
- `BOARD.md` task board (Backlog, Todo, In progress, Testing, Done), feature request intake
- Session menu: Dev only / Feature branches, Together / AFK, free text; `/session` and `/afk` commands
- `/board` status command: work + board TLDR, short backlog, clickable tasks with detail, answer and back-to-board
- AFK mode with task selection and optional keep-awake (`scripts/keep-awake.sh`)
- `docs/rules/`: per project type rules (web app/PWA, Mac app, Android + TV, WoW addon, input, controller, settings page)
- Migration of existing repos: scope menu (from now on / convert the past / preview), always on topic branches, migration commits marked with `Migration:` footer
- `docs/DEPLOYMENT.md`: live (`main`) vs test (`dev`) versions, hosting and DNS checklist
- Together mode is now silent capture mode: agent notes tasks and builds in the background
- Owner override and "serious project" goal in `AGENTS.md`; where-to-work guidance (mobile ok, computer recommended)

### Changed
- Branch types follow Conventional Commits (`fix/` replaces `bug/`); branch names derive from the task title
- Language rules: chat in the user's language; everything in the repo English (files, code, commits, docs)
- `main` = serious versions, tags optional; `dev` is free; release needs no open Todo
- Commit hook allows `dev` in Dev only mode (`git config ai.branchMode dev-only`)
- READMEs and workflow docs shortened

## [0.1.0] - 2026-12-09

### Added
- Frame: `project.config.yaml`, wireframe template, `AGENTS.md` base rules for all agents
- Two-branch model (`main` + `dev`), topic branches `feat/` `bug/` ..., worktrees for parallel work
- One topic = one thread, topic-drift handoff, review gate (Sonnet implements, Opus reviews)
- Modes: new project and adopting an existing repository
- `scripts/topic.sh`, `scripts/init.sh` (hooks), CI checks, PR template
- Claude Code config (`.claude/`), pointer files for Gemini CLI, Copilot, Cursor
