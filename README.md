# ai-project-seed

A git repository **frame** for AI-assisted software projects: one config file, one wireframe, and a fixed set of rules
that any AI coding agent (Claude Code, Codex, Gemini CLI, Cursor, Copilot, ...) follows.
Use it to start a new project, or to convert an existing repository to the same way of working.

```
project.config.yaml ─┐
docs/WIREFRAME.md   ─┼─►  AGENTS.md (base rules)  ─►  agent builds / maintains the project
docs/*.md (rules)   ─┘        ▲ CLAUDE.md · GEMINI.md · copilot · cursor point here
```

## Two ways to use it

**New project**
1. GitHub → *Use this template* → create your repo, clone it.
2. `./scripts/init.sh`, then `git switch -c dev && git push -u origin dev`.
3. Tell your agent: *"Read AGENTS.md and bootstrap this project: <your idea>."*
   Details: [docs/NEW_PROJECT.md](docs/NEW_PROJECT.md)

**Existing project**
1. Open your repo in your agent and point it at this one: *"Convert this repo to the ai-project-seed frame: https://github.com/marosige/ai-project-seed"*
   (or copy `AGENTS.md` + `docs/` in and say *"Follow docs/ADOPT_EXISTING_REPO.md"*; Claude Code: `/adopt`).
2. The agent inspects the repo, shows a plan, asks the few questions that matter (including the next version number, with a proposal), and opens one PR.
   Details: [docs/ADOPT_EXISTING_REPO.md](docs/ADOPT_EXISTING_REPO.md)

## The rules in one screen

| Topic | Rule |
|---|---|
| Branches | `main` (released, tagged) + `dev` (integration). Nobody commits to them directly. |
| Topics | One topic = one chat thread = one branch: `feat/<short-name>`, `bug/<short-name>` (+ `chore/ docs/ refactor/ ...`), always from fresh `dev`. |
| New requests | Add them to the matching backlog item or a new one; select the next task from a menu when idle. |
| Normal work | One active task through user testing, review and merge before starting the next. |
| AFK work | When explicitly enabled, prepare tasks in parallel on separate branches and worktrees through initial agent testing; they wait for your return. |
| End of AFK | Review the task statuses and test one at a time; finish and merge it before moving to another. |
| Git rights | Agents run routine git themselves; every merge requires user approval, with the review gate where applicable. They also ask before tagging, rewriting pushed history, or deleting others' branches. |
| Finished topic | PR → squash into `dev`. |
| Release | Enough on `dev` → release PR `dev` → `main` (merge commit), tag `vX.Y.Z`. Version proposed by the agent, confirmed by you. |
| Commits / versions | [Conventional Commits](https://www.conventionalcommits.org/), [SemVer](https://semver.org/). |
| Models | Implement with Sonnet (medium effort), **review with Opus (extra-high) in a fresh context before every merge**. Pinned via `.claude/` config, see [docs/AGENT_WORKFLOW.md](docs/AGENT_WORKFLOW.md#model-roles). |
| Questions | Agents may ask, but only what matters, bundled, each with a proposed answer. |

Full text: [docs/GIT_WORKFLOW.md](docs/GIT_WORKFLOW.md) · [docs/AGENT_WORKFLOW.md](docs/AGENT_WORKFLOW.md)

## Agent support

| Agent | Entry file | Notes |
|---|---|---|
| Claude Code | `CLAUDE.md` → `@AGENTS.md` | `.claude/` has settings, `reviewer` subagent (Opus, xhigh), commands `/topic /review-branch /release /adopt` |
| OpenAI Codex, Cursor, Amp, others reading `AGENTS.md` | `AGENTS.md` | base file |
| Gemini CLI | `GEMINI.md` → `AGENTS.md` | |
| GitHub Copilot | `.github/copilot-instructions.md` → `AGENTS.md` | |
| Cursor | `.cursor/rules/project.mdc` → `AGENTS.md` | |

All rules live in `AGENTS.md` and `docs/`; tool files stay tiny so nothing drifts.

## Layout

| Path | Purpose |
|---|---|
| `project.config.yaml` | What to build, stack, quality, git + agent settings |
| `docs/WIREFRAME.md` | Screens, flows, data model (ASCII is fine) |
| `docs/GIT_WORKFLOW.md` | Branching, commits, versioning, releases |
| `docs/AGENT_WORKFLOW.md` | Threads, worktrees, handoff, model roles, review gate |
| `docs/WOW_ADDON.md` | Developer Options rules for World of Warcraft addon projects |
| `docs/NEW_PROJECT.md`, `docs/ADOPT_EXISTING_REPO.md` | The two entry procedures |
| `scripts/topic.sh` | `topic.sh feat my-thing [--worktree]`, `clean`, `list` |
| `scripts/init.sh` | Local git setup: commit template, hooks that block direct commits to `main`/`dev` |
| `.github/` | PR/issue templates, CI (branch names, PR title, version) |

## License

Add a `LICENSE` (MIT recommended).
