# Changelog

Format: [Keep a Changelog](https://keepachangelog.com/), versioning: [SemVer](https://semver.org/).

## [Unreleased]

### Changed
- Language rules: chat in the user's language with technical terms kept as is; commits, branches, PRs and docs always English

## [0.1.0] - 2026-12-09

### Added
- Frame: `project.config.yaml`, wireframe template, `AGENTS.md` base rules for all agents
- Two-branch model (`main` + `dev`), topic branches `feat/` `bug/` ..., worktrees for parallel work
- One topic = one thread, topic-drift handoff, review gate (Sonnet implements, Opus reviews)
- Modes: new project and adopting an existing repository
- `scripts/topic.sh`, `scripts/init.sh` (hooks), CI checks, PR template
- Claude Code config (`.claude/`), pointer files for Gemini CLI, Copilot, Cursor
