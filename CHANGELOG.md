# Changelog

Format: [Keep a Changelog](https://keepachangelog.com/), versioning: [SemVer](https://semver.org/).

## [Unreleased]

### Changed
- Language rules: chat in the user's language with technical terms kept as is; commits, branches, PRs and docs always English
- Define normal single-task work, AFK parallel preparation, backlog selection and the end-of-AFK user testing ritual
- Add concise, status-aware backlog overviews on request or occasionally
- Require approval for every merge; clarify assigned AFK work, Mac wake behavior and repeated failed fixes
- Add World of Warcraft addon Developer Options and diagnostic export rules

## [0.1.0] - 2026-12-09

### Added
- Frame: `project.config.yaml`, wireframe template, `AGENTS.md` base rules for all agents
- Two-branch model (`main` + `dev`), topic branches `feat/` `bug/` ..., worktrees for parallel work
- One topic = one thread, topic-drift handoff, review gate (Sonnet implements, Opus reviews)
- Modes: new project and adopting an existing repository
- `scripts/topic.sh`, `scripts/init.sh` (hooks), CI checks, PR template
- Claude Code config (`.claude/`), pointer files for Gemini CLI, Copilot, Cursor
