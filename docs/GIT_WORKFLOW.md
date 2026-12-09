# Git workflow

These rules apply to humans and AI agents equally.

## 1. Branching – trunk-based

- `main` is the only long-lived branch. It must always build, pass tests and be releasable.
- All work happens on **short-lived branches** (target: merged within 1–3 days) created from `main`.
- Name: `<type>/<short-kebab-description>` or with issue/feature ID: `feat/F-002-dashboard`.

| Prefix | Use |
|---|---|
| `feat/` | New feature |
| `fix/` | Bug fix |
| `hotfix/` | Urgent production fix (branches from the latest release tag) |
| `refactor/` | Behavior-preserving change |
| `perf/` | Performance |
| `test/` | Tests only |
| `docs/` | Documentation only |
| `chore/` | Tooling, deps, housekeeping |
| `ci/` | CI/CD changes |
| `release/` | Optional: stabilization of a release, only when really needed |

- Agent branches: same names, optionally prefixed `ai/` (e.g. `ai/feat/F-001-sign-in`) if you want to tell them apart.
- Delete the branch after merge.

## 2. Commits – Conventional Commits

```
<type>(<optional scope>)<!>: <imperative summary, max 72 chars>

<optional body: what and why, wrapped at 80>

<optional footer: Refs #12, BREAKING CHANGE: ..., Co-Authored-By: ...>
```

Types: `feat fix docs style refactor perf test build ci chore revert`.

- `feat` → MINOR bump, `fix`/`perf` → PATCH bump, `!` or `BREAKING CHANGE:` → MAJOR bump.
- One logical change per commit. Don't commit secrets, build output, or `.env` files.
- Examples:
  - `feat(auth): add email login`
  - `fix(api): return 404 for unknown item`
  - `feat(api)!: rename /items to /v2/items`

## 3. Pull requests

- No direct pushes to `main`. Everything goes through a PR.
- PR title = a valid Conventional Commit (it becomes the squash commit message).
- Merge method: **squash and merge** → linear history.
- Requirements to merge: CI green, 1 approval, branch up to date with `main`, all conversations resolved.
- Keep PRs small (≲ 400 changed lines). Split bigger work.
- Fill in the PR template; link the feature ID (`F-00x`) or issue.
- Draft PRs are welcome for early feedback.

## 4. Versioning – SemVer 2.0.0

`MAJOR.MINOR.PATCH`

- MAJOR: breaking change to public API/behavior
- MINOR: backwards-compatible feature
- PATCH: backwards-compatible fix
- `0.y.z` = initial development; anything may change. Move to `1.0.0` when the public API is considered stable.
- Pre-releases: `1.2.0-rc.1`, `1.2.0-beta.2`.
- The `VERSION` file, the package manifest and the git tag must agree.

## 5. Releasing

1. Make sure `main` is green.
2. Update `CHANGELOG.md` (move *Unreleased* entries under the new version and date) – format: [Keep a Changelog](https://keepachangelog.com/).
3. Bump `VERSION` (and the manifest) in a `chore(release): vX.Y.Z` commit via PR.
4. Tag the merge commit: `git tag -a vX.Y.Z -m "vX.Y.Z" && git push origin vX.Y.Z`.
5. CI builds and publishes the GitHub Release from the tag.
- Tags are immutable. Never move or delete a published tag; ship a new patch instead.

## 6. Hotfixes

Branch `hotfix/<desc>` from the affected tag (or `main` if it equals the tag), fix, PR into `main`, release a PATCH, then cherry-pick to any maintained `release/x.y` branch.

## 7. Protected `main` (set once in GitHub → Settings → Branches)

- Require a pull request before merging (1 approval)
- Require status checks to pass (`ci`)
- Require linear history
- Block force pushes and deletions
- Restrict who can push tags `v*`

## 8. History hygiene

- Never force-push shared branches. Force-push on your own feature branch only with `--force-with-lease`.
- Rebase your branch on `main` rather than merging `main` into it.
- Large binaries: use Git LFS or external storage.
- Secrets leaked? Rotate first, then clean history.

## 9. Extra rules for AI agents

- Work only on a branch, never on `main`.
- One feature (`F-xxx`) per PR unless told otherwise.
- Never rewrite published history or touch tags.
- Never commit credentials; use `.env.example` with placeholders.
- Add the attribution trailer your tool requires (e.g. `Co-Authored-By:`).
- When unsure about a requirement, add a question to the PR description instead of guessing silently.
