# Contributing

Rules: [docs/GIT_WORKFLOW.md](docs/GIT_WORKFLOW.md) and [docs/AGENT_WORKFLOW.md](docs/AGENT_WORKFLOW.md). Short version:

1. `./scripts/init.sh` once after cloning.
2. Open the session menu (AGENTS.md §2): Dev only or Feature branches, Together or AFK.
3. Feature branches: `./scripts/topic.sh feat short-name` (`--worktree` for parallel work). Dev only: commit on `dev`.
4. Conventional Commits, small and often. Track work on `BOARD.md`.
5. Independent review (strongest model) before merging into `dev` / releasing.
6. Releases: `dev` → `main` via PR when no Todo is open; tag optional.
