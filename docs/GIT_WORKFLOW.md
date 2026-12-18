# Git workflow

Applies to humans and AI agents equally. Two long-lived branches, short-lived topic branches.

```
main   ●───────────────────────●──────────●      tagged releases (v1.2.0, v1.3.0)
        \                     / merge      ↑ (merge commit)
dev      ●──●──────●────●────●─────●───────●      integration, always green
            \     / \  /      \   /
feat/login   ●──●    ●        bug/typo            topic branches (squash into dev)
```

## 1. Branches

| Branch | Purpose | Who writes to it |
|---|---|---|
| `main` | Released code. Every commit on it is a release, tagged `vX.Y.Z`. | Only release PRs (`dev` → `main`) and hotfixes |
| `dev` | Integration. Finished topics land here. Always builds and passes tests. | Only PRs from topic branches |
| `<type>/<short-name>` | One topic | Whoever works on the topic |

Topic prefixes: `feat/` new feature · `bug/` bug fix · `chore/` tooling/deps · `docs/` · `refactor/` · `test/` · `perf/` · `ci/` · `hotfix/` (urgent fix of `main`).
Names: **English**, lowercase kebab-case, 2–4 words, e.g. `feat/user-login`, `bug/wrong-total`. Optional issue number: `feat/42-user-login`.

**One topic = one branch = one thread.** See [AGENT_WORKFLOW.md](AGENT_WORKFLOW.md).

## 2. Day-to-day flow

1. Start from fresh dev: `./scripts/topic.sh feat user-login` (does `fetch`, updates `dev`, branches off it).
   In AFK mode, parallel topics use `./scripts/topic.sh feat user-login --worktree` (separate folder, see AGENT_WORKFLOW).
2. Commit small and often on the topic branch (Conventional Commits). Push it.
3. Keep it current: `git fetch && git rebase origin/dev` (your own branch only).
4. Done = definition of done in AGENTS.md §6, then the **review gate** (independent review by the strongest model).
5. PR into `dev`; obtain the user's approval for this merge, then **squash and merge** and delete the branch
   (and worktree: `./scripts/topic.sh clean feat/user-login`).

In normal mode, finish one task through user testing and merge before starting another. AFK tasks stop after initial agent testing
on their separate branches and wait for the user; follow the [end-of-AFK ritual](AGENT_WORKFLOW.md#end-of-afk-ritual) before merging.

## 3. Commits – Conventional Commits

Commit messages, branch names, PR titles and PR descriptions are always in **English**, whatever language the chat is in.

```
<type>(<optional scope>)<!>: <imperative summary, max 72 chars>

<optional body: what and why>

<optional footer: Refs #12, BREAKING CHANGE: ..., Co-Authored-By: ...>
```

Types: `feat fix docs style refactor perf test build ci chore revert`.
`feat` → MINOR, `fix`/`perf` → PATCH, `!` or `BREAKING CHANGE:` → MAJOR.
PR title = a valid Conventional Commit (it becomes the squash commit on `dev`).

## 4. Pull requests

- Base is `dev` (never `main`, except release and hotfix PRs).
- CI green, review gate passed (reviewer verdict `APPROVE` pasted/linked in the PR), up to date with `dev`, conversations resolved.
- Obtain the user's approval for each merge, including release and hotfix merges.
- Keep PRs small (≲ 400 changed lines). Split bigger topics into several branches.

## 5. Versioning – SemVer 2.0.0

`MAJOR.MINOR.PATCH`; `0.y.z` = initial development. Pre-releases: `1.2.0-rc.1`.
`VERSION`, the package manifest and the git tag must agree.

## 6. Releasing (dev → main)

When enough finished work has collected on `dev`:

1. Branch `chore/release-vX.Y.Z` from `dev`: move `CHANGELOG.md` *Unreleased* under the new version/date, bump `VERSION` (+ manifest).
2. PR `dev` → `main`. Run the review gate on the whole range (`origin/main..dev`).
3. Obtain the user's approval for this merge, then **merge with a merge commit** (not squash, so `dev` and `main` histories stay related).
4. Tag the merge commit: `git tag -a vX.Y.Z -m "vX.Y.Z" && git push origin vX.Y.Z`. CI publishes the GitHub Release.
5. Make sure `dev` contains `main`; obtain the user's approval before a fast-forward merge or a back-merge PR merge.

Releasing needs the owner's confirmation (agents ask first). Tags are immutable: ship a new patch instead of moving one.

## 7. Hotfixes

`hotfix/<name>` from `main` → PR into `main` → tag a PATCH → back-merge `main` into `dev` the same day.

## 8. Protected branches (set once in GitHub → Settings → Rules)

`main` and `dev`: require PR, require status check `ci`, require linear history on `dev` (squash only), block force push and deletion.
Tags `v*`: only maintainers can create/delete.

## 9. Hygiene

- Never force-push `main`/`dev`. On your own topic branch only `--force-with-lease`.
- Rebase topic branches on `dev`; never merge `dev` into them.
- No secrets in git. Rotate first if one leaks, then clean history.
- Delete merged branches and worktrees; `./scripts/topic.sh list` shows what is open.
- The very first commit of a brand-new repository goes straight to `main` (there is no `dev` yet); then create `dev` from it. That is the only exception.
