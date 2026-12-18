# Migrate an existing repository

Goal: make an existing project (or an empty one) work like this frame, without breaking it. Mode ADOPT.
Never rewrite git history, never delete user content, **show the plan and a preview, then wait for a yes**.
Works on an empty repo too (then it is the same as NEW). Best done on the computer, in a local clone; a cloud or mobile session works for small repos, say so and recommend local.

## 1. Discover (read-only)

- Stack, package manager, build/test/lint commands (try them, note what fails). Size and risk: monorepo, generated code, secrets, big binaries.
- Existing docs and agent rules (README, CONTRIBUTING, CLAUDE.md, AGENTS.md, .cursorrules, copilot instructions): **merge, don't overwrite**.
- Git: default branch, other long-lived branches, tags and versioning, commit style, open PRs, branch protection (if `gh` works). CI and deploy automation.
- Project type → which `docs/rules/` files apply. Where it is deployed (see [DEPLOYMENT.md](DEPLOYMENT.md)).

## 2. Ask: scope (one short menu)

| Scope | What it does |
|---|---|
| **A. From now on** | Adds the frame (rules, board, scripts, CI). Existing code stays as is. |
| **B. Frame + convert the past** | A, plus readability work on existing code and files: English names, structure, comments, tests, docs. Easier to search, easier to review. |
| **C. Preview only** | Builds the migration on a branch, changes nothing on `dev`/`main`, so the owner can look at it first. |

Recommend C first for a big repo, A for a small clean one. The owner's choice wins.

## 3. Plan and preview

A short table: *frame wants* | *repo has* | *action* (add / merge / keep / skip) | *risk*. Decide and record:
- **Branching:** add `dev` from the default branch. Another model (gitflow, `master`)? adapt the names in `GIT_WORKFLOW.md` instead of forcing a rename.
- **Version number:** ask, but propose (latest tag + reason; no tag/manifest → `0.1.0`). Never tag on your own.
- **Commit convention:** Conventional Commits from now on; old history untouched.
- For scope B list the conversions by area (`rename`, `translate to English`, `split`, `delete dead code`) so the owner can strike items.

## 4. Do it, on branches

Migration **always uses topic branches**, even in Dev only mode (it is bulk and risky and must be previewable):
`chore/migrate-frame` first (frame files), then one branch per area, `refactor/migrate-<area>`, `docs/migrate-docs`. Merge into `dev` area by area after the review gate and the owner's OK.

Frame files (smallest set that works): `AGENTS.md` (real build/test/lint commands, real repo map), pointer files (`CLAUDE.md` etc.), `project.config.yaml` describing what exists (`type`, `controller`, hosting),
`BOARD.md` (seeded with known open work), matching `docs/rules/`, `docs/GIT_WORKFLOW.md`, `docs/AGENT_WORKFLOW.md`, `docs/DEPLOYMENT.md`, `scripts/`, `.claude/`, `.github/` (extend existing CI, do not replace it), `CHANGELOG.md`, `VERSION`.

### Mark migrated changes (do not pretend it was always like this)

- Every migration commit: type `refactor`/`chore`/`docs`, summary mentions `migrate`, footer `Migration: <template.repo from project.config.yaml>`.
  Example: `refactor(shop): migrate names to English` + `Migration: marosige/ai-software-seed`.
- Where it helps a reader, a short code comment: `// migrated to <template.repo>: <why in 5 words>`. Not everywhere; only where the old shape would confuse (renamed concept, moved file, translated identifier).
- The repo link lets anyone see what the frame is and why the commit exists.

## 5. Land it

- `chore/migrate-frame` → default branch only if `dev` does not exist yet (the single time a PR goes there), review gate, merge. Then create `dev` and push; owner protects `main` (GIT_WORKFLOW "Protection").
- Final message: what was added/converted, what was left alone on purpose, what the owner does by hand (DNS, hosting, branch protection, secrets). Open leftovers go to `BOARD.md`.

## Judgment calls the agent makes itself

Which old rules stay, the real test command, whether the existing branch model is good enough, how much wireframe is worth writing, what to convert in scope B.
Decide, record the reason in the PR, ask only when a wrong guess is expensive (version number, renaming/removing branches, dropping conflicting rules, deleting code).
