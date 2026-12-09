# Contributing

Full rules: [docs/GIT_WORKFLOW.md](docs/GIT_WORKFLOW.md). Short version:

1. Branch from `main`: `feat/short-description`
2. Commit with Conventional Commits: `feat(scope): summary`
3. Run lint + tests locally
4. Open a PR with a Conventional-Commit title, fill the template
5. Wait for green CI and 1 approval, then squash-merge

Run `./scripts/init.sh` once after cloning.
