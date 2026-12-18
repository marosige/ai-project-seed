# Adopt an existing repository

Goal: make an existing project work like this frame without breaking it. Mode ADOPT. Work on `chore/adopt-ai-frame`.
**Show the plan and wait for a yes before changing files.** Never rewrite history, never delete user content.

## 1. Discover (read-only)

- Language/stack, package manager, build/test/lint commands (try them; note what fails).
- Existing docs: README, CONTRIBUTING, CLAUDE.md/AGENTS.md/.cursorrules/copilot instructions, ADRs, wiki links.
- Git: default branch, other long-lived branches, tags and versioning scheme, commit message style (`git log --oneline | head -50`), open PRs, branch protection (if `gh` is available).
- CI: workflows, required checks, deploy/release automation.
- Size and risk: monorepo? generated code? secrets in tree? big binaries?
- Existing agent rules: **merge, don't overwrite** (keep still-valid rules, move them into `AGENTS.md`).

## 2. Plan (write it down, show the user)

A short table: *what the frame wants* | *what the repo has* | *action* (add / merge / keep / skip) | *risk*.
Decide explicitly:
- Branching: add `dev` from the current default branch (free integration branch, see GIT_WORKFLOW)? If the repo already uses another model (gitflow, `master`, release branches), adapt the names in `docs/GIT_WORKFLOW.md` instead of forcing a rename, and say so.
- **Version number: ask, but propose.** Work out the current version (latest tag, manifest, changelog) and suggest the next one with a reason, e.g.
  "Latest tag is `v1.4.2`; adopting the frame changes no behaviour, so I suggest `v1.4.3` (or no release until the next feature). Which one?"
  No tags and no manifest version → suggest `0.1.0`. Continue the existing scheme unless the user wants to change it. The user decides; never tag on your own.
- Commit convention: adopt Conventional Commits from now on; do not rewrite old history.

## 3. Add the frame (smallest set that makes it work)

1. `AGENTS.md` (adapted: real commands for build/test/lint, real map of the repo), `CLAUDE.md` (`@AGENTS.md`), and the other tool pointer files.
2. `project.config.yaml` **describing what already exists** (name, type, stack, existing features as `done`, planned ones as `todo`), plus `template:` origin.
3. `docs/GIT_WORKFLOW.md`, `docs/AGENT_WORKFLOW.md` (tailored), `docs/WIREFRAME.md` (only if the project has a UI/flows worth sketching; reverse-engineer from the code).
4. `BOARD.md` (seed it with known open work), the matching `docs/rules/` files, `scripts/` (`topic.sh`, `init.sh`, `keep-awake.sh`), `.claude/` (settings, reviewer, commands), `.github/` templates and CI (extend existing workflows, do not replace them).
5. `CHANGELOG.md` and `VERSION` if missing (seed the changelog from the tags/log in a few lines).
6. Fix the Definition of done to the project's real checks.

### Asking questions during adoption

Ask when a wrong guess is expensive or the answer is a real preference: the version number, renaming/removing branches, replacing an existing branch model,
dropping old rules that conflict. Bundle them into one message with a proposed answer for each.
Do **not** ask what the repo already tells you (language, test command, default branch) or things with an obvious answer.

## 4. Land it

- PR `chore/adopt-ai-frame` → default branch (the only time a PR goes to the default branch before `dev` exists), review gate, merge.
- Create `dev` from it and push. Tell the owner to protect `main` and `dev`.
- Final message: what was added, what was deliberately left alone, what the owner must do by hand (branch protection, secrets).

## Judgment calls the agent must make itself

Which rules of the old repo stay, which commands are the real test command, whether the existing branch model is good enough to keep,
how much of the wireframe is worth writing. Decide, record the reasoning in the PR, ask only when a wrong guess is expensive.
