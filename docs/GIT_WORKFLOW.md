# Git workflow

Applies to humans and AI agents.

```
main   ●─────────────────────●────────●     serious versions; some commits tagged vX.Y.Z
        \                   / merge   ↑
dev      ●─●─●──●──●─●─●───●─────────●     free integration branch
              \  /   \ /
feat/login     ●─●    ●  fix/typo          Feature branches mode only
```

## Branches

| Branch | Purpose | Who writes |
|---|---|---|
| `main` | Serious, stable versions. Not every commit needs a tag or a version bump. | Release PRs (`dev` → `main`) and hotfixes only |
| `dev` | Integration. Loosely managed, should build. | **Dev only:** commits directly. **Feature branches:** merges from topic branches |
| `<type>/<short-name>` | One topic | Whoever works on it |

Branch = Conventional Commits type + slug of the task title, chosen by the agent automatically: `feat/user-login`, `fix/wrong-total`.
Types: `feat fix chore docs refactor perf test build ci` (+ `hotfix` for urgent fixes of `main`). English, lowercase kebab-case, 2–4 words. Never tool-generated names like `claude/…`.
The repo should read like a normal professional project: tidy branches, Conventional Commits, clear history.

## Two modes (chosen per session, see AGENT_WORKFLOW)

**Dev only** – everything is committed on `dev`, task by task. Fast, one stream. The cost: nothing ships until *every* Todo task is tested and Done.
Review gate: at the end of each AFK run and on the release PR.

**Feature branches** – each topic on its own branch from fresh `dev` (`./scripts/topic.sh feat name`), merged into `dev` (PR, squash) after the review gate and the owner's OK.
You test one change at a time, so a bad AI change is isolated. Safer; `main` stays the serious version.

Both modes: `main` only via release (below). The owner can allow an exception explicitly.

## Commits

Conventional Commits, English, small and often. Task id in the footer: `Refs: T-012`.

```
<type>(<scope>)<!>: <imperative summary, max 72 chars>

<optional body: what and why>
```

Migration commits (see ADOPT_EXISTING_REPO) carry the footer `Migration: <template repo>`.

Types: `feat fix docs style refactor perf test build ci chore revert`. `feat` → MINOR, `fix`/`perf` → PATCH, `!`/`BREAKING CHANGE:` → MAJOR.
Feature-branch PR title = a valid Conventional Commit (becomes the squash commit).

## Versioning

SemVer. `VERSION`, the manifest and the tag agree whenever a tag exists. Tags only on versions worth naming; plain merges to `main` need none.

## Release (`dev` → `main`)

Preconditions: no task in Todo / In progress / Testing (see AGENT_WORKFLOW "Release gate"), CI green.

1. `chore/release-vX.Y.Z` from `dev`: move `CHANGELOG.md` *Unreleased* under the version, bump `VERSION` (+ manifest) if this release is tagged.
2. PR `dev` → `main`; review gate on `origin/main..dev`.
3. **Merge commit** (keeps histories related). Tag with `git tag -a vX.Y.Z` only if this release gets a version. Ask the owner first.
4. `dev` must contain `main` afterwards (`git merge --ff-only origin/main`, else back-merge PR).

Tags are immutable: ship a new patch instead of moving one.

## Hotfix

`hotfix/<name>` from `main` → PR into `main` → tag a PATCH → back-merge into `dev`.

## Protection (GitHub → Settings → Rules)

`main`: require PR + status check `ci`, block force push and deletion. `dev`: block force push and deletion only (no PR requirement, Dev only mode commits there).

## Hygiene

- Never force-push `main`/`dev`; on your own topic branch only `--force-with-lease`.
- Rebase topic branches on `dev`; never merge `dev` into them.
- No secrets in git. Delete merged branches and worktrees (`./scripts/topic.sh list`).
- The first commit of a brand-new repo goes to `main`; then create `dev` from it.
