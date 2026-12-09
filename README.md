# ai-project-seed

A git repository template that turns an idea into a running software project with an AI coding agent.
You fill in **one config file** and **one wireframe**, the agent builds the rest, following fixed git rules.

## How it works

```
 project.config.yaml  ─┐
 docs/WIREFRAME.md    ─┼──►  AI agent (reads AGENTS.md)  ──►  src/, tests/, CI, docs  ──►  tagged releases
 docs/GIT_WORKFLOW.md ─┘
```

1. **Use this template** (GitHub: *Use this template*) or clone it and change the remote.
2. Run `./scripts/init.sh` – installs the commit template and the commit-message hook.
3. Edit [`project.config.yaml`](project.config.yaml): name, type, stack, features, constraints.
4. Sketch the UI/flows in [`docs/WIREFRAME.md`](docs/WIREFRAME.md) (ASCII boxes are enough).
5. Start your agent (Claude Code, Cursor, Copilot, ...) and say:
   > Read AGENTS.md and bootstrap the project.
6. Review the PRs the agent opens. Merge. Release by tagging (see below).

## Repository layout

| Path | Purpose |
|---|---|
| `project.config.yaml` | Single source of truth about *what* to build |
| `docs/WIREFRAME.md` | Screens, flows, data model sketch |
| `docs/GIT_WORKFLOW.md` | Branching, commits, versioning, release rules |
| `AGENTS.md` / `CLAUDE.md` | Instructions for AI agents (CLAUDE.md just points to AGENTS.md) |
| `CONTRIBUTING.md` | Short human-facing summary of the rules |
| `CHANGELOG.md`, `VERSION` | Release history and current version |
| `scripts/init.sh` | One-time local setup (git hooks, commit template) |
| `.github/` | PR/issue templates and CI |
| `src/`, `tests/` | Created by the agent according to the config |

## Quick git rules (details in docs/GIT_WORKFLOW.md)

- Branching: trunk-based. `main` is always releasable. Short-lived branches `feat/…`, `fix/…`, `chore/…`, `docs/…`.
- Commits: [Conventional Commits](https://www.conventionalcommits.org/) (`feat(auth): add login`).
- Versioning: [SemVer](https://semver.org/) `MAJOR.MINOR.PATCH`, tags `vX.Y.Z`.
- Merge: squash merge via PR, CI must be green, no direct pushes to `main`.

## License

Choose one (MIT recommended for most cases) and add a `LICENSE` file.
