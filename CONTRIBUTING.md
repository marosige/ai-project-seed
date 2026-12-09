# Contributing

Rules: [docs/GIT_WORKFLOW.md](docs/GIT_WORKFLOW.md) and [docs/AGENT_WORKFLOW.md](docs/AGENT_WORKFLOW.md). Short version:

1. `./scripts/init.sh` once after cloning.
2. `./scripts/topic.sh feat short-name` (branch from fresh `dev`; add `--worktree` for parallel work)
3. Conventional Commits, small and often.
4. Independent review (strongest model), then PR into `dev` (squash).
5. Releases: `dev` → `main` via PR, tag `vX.Y.Z`.
