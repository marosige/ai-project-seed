# AGENTS.md – base instructions for every AI coding agent

This file is the single source of truth for agent behaviour in this repository.
Tool-specific files (`CLAUDE.md`, `GEMINI.md`, `.github/copilot-instructions.md`, `.cursor/rules/`) only point here
and add tool-only details. If they disagree with this file, this file wins.

This repo is both **a template** (a frame for any software project) and **the frame itself**:
`project.config.yaml` (what to build) + `docs/WIREFRAME.md` (how it looks/flows) + these rules (how we work).

## 0. First, find out which mode you are in

| Situation | Mode | Read |
|---|---|---|
| Empty/new project created from this template, config still has placeholders | **NEW** | [docs/NEW_PROJECT.md](docs/NEW_PROJECT.md) |
| User wants an *existing* repository to work like this frame | **ADOPT** | [docs/ADOPT_EXISTING_REPO.md](docs/ADOPT_EXISTING_REPO.md) |
| Project already runs on this frame | **WORK** | sections 1–6 below |

If unsure, ask one short question.

## 1. Session start (every thread, every time)

1. `git status`, `git branch --show-current`, `git worktree list`. Never start on a dirty tree you did not create.
2. Work out the **topic** of this thread (one sentence). See section 2.
3. If you are not on that topic's branch, switch to it or create it (section 3). Never work on `main` or `dev`.
4. Read `project.config.yaml` and skim `docs/` for anything that touches the topic. Follow the normal or AFK workflow in section 2a.

## 2. One topic = one thread = one branch

- A thread (chat) has exactly one topic. A topic has exactly one branch.
- A feature can cover multiple related parts; keep each active bug or change task focused without splitting related feature work arbitrarily.
- If the user raises a different task, add it to the appropriate backlog item or create a new one; do not interrupt the active task or silently mix topics.
  Use a separate thread and branch when the task is selected. Questions and explanations that do not change code are not new tasks.
- Handoff: use the template in [docs/AGENT_WORKFLOW.md](docs/AGENT_WORKFLOW.md#handoff-template).

## 2a. Normal and AFK work

- **Normal:** work on one task at a time through user testing, definition of done and merge into `dev`. Queue new requests in the backlog.
  When no development task is active, offer the user a clickable, keyboard-selectable menu of backlog items and an option to choose something else;
  start the selected task. If the interface cannot provide such a menu, say so and ask for the selection in text instead.
- **AFK:** only when the user explicitly enables it, take the next eligible tasks from the user's assigned scope in parallel, within the user's
  AFK settings and until the configured limit is reached or the assigned backlog is exhausted. Use a separate topic branch and worktree for each.
  Implement each through the first user-testing point, including initial agent testing, then leave it awaiting the user's return; do not merge while AFK.
- **End of AFK:** stop starting new tasks, safely pause or finish in-flight work to a reportable state, and present each task's status, branch,
  initial test results, blockers and user testing steps. The user chooses one task; work sequentially on it through their testing, fixes, the
  review gate and user-approved merge before starting another. A blocked or rejected task requires the user's decision; do not silently switch tasks.
- On request or occasionally, give a short backlog overview: tasks ready for user testing, 5–7 suggested next tasks, then the whole backlog
  grouped by broad user-requested categories. Do not list every subtask unless asked; report status accurately and flag uncertainty.
- AFK does not bypass the review gate, release confirmation, permissions or other safety rules. See
  [docs/AGENT_WORKFLOW.md](docs/AGENT_WORKFLOW.md#normal-and-afk-work) for the procedure.
- For a World of Warcraft addon project, also follow [docs/WOW_ADDON.md](docs/WOW_ADDON.md).

## 3. Branches (details: [docs/GIT_WORKFLOW.md](docs/GIT_WORKFLOW.md))

- Long-lived: `main` (released, tagged) and `dev` (integration). Nobody commits directly to either.
- Topic branches, always from a freshly pulled `dev`: `feat/<short-name>`, `bug/<short-name>`
  (also `chore/`, `docs/`, `refactor/`, `test/`, `perf/`, `ci/`). Names: lowercase kebab-case, 2–4 words.
- Create with `./scripts/topic.sh <type> <short-name>` (or `--worktree` for parallel work).
- **One task running** → work in the normal checkout, switch it to the topic branch.
  **Several tasks in parallel** → one **git worktree** per topic, never `git checkout` back and forth in a shared tree.
- Done → PR into `dev` (squash). `dev` has enough finished work → release PR `dev` → `main`, tag `vX.Y.Z`.

## 4. What you may do with git

You have permission to run git yourself. That includes: fetch, pull, create/switch branches, worktrees, stage, commit,
push topic branches, open PRs, and delete merged topic branches/worktrees.

**Ask first:** every merge (including into `dev` after the review gate), create a release tag, rewrite already-pushed history, delete remote branches that are not yours-and-merged,
change branch protection or CI secrets.
**Never:** force-push `main`/`dev`, commit secrets, move or delete a published tag, skip hooks (`--no-verify`) to get around a check.

Commits: [Conventional Commits](https://www.conventionalcommits.org/), small and logical, commit early and often on your topic branch.

## 5. Roles and the review gate

- **Implementer** – the everyday coding model, medium effort (default: Claude Sonnet, medium).
- **Reviewer** – a *separate, fresh-context* pass by the strongest available model at maximum effort
  (default: Claude Opus, extra-high). It reviews the full diff against `dev` **before every merge into `dev`** and again on the release PR into `main`.
- The implementer does not approve its own work. The reviewer returns: `APPROVE`, or a list of `BLOCKER` / `SHOULD` / `NIT` items.
  Fix every BLOCKER (and SHOULD unless you justify it), re-run the review, then merge.
- Models are configured in `project.config.yaml` (`agent.models`). How each tool enforces it: [docs/AGENT_WORKFLOW.md](docs/AGENT_WORKFLOW.md#model-roles).

## 6. Definition of done (a topic branch may be merged when…)

- Acceptance criteria from `project.config.yaml` (or the issue) are met
- Tests added/updated and passing locally; CI green
- Docs, `CHANGELOG.md` (`Unreleased`) and the wireframe updated where affected
- Review gate passed (section 5)
- User testing completed
- User approved this merge
- Branch is up to date with `dev`

## 7. Communication

- **Chat:** reply in the language the user writes in (`communication.chat_language: auto`). Keep technical terms, identifiers, tool/product/person names,
  commands and code in their original form; do not translate them (e.g. "pull request", "worktree", "merge", "branch", `dev`).
- **Everything that goes into git is English:** commit messages (Conventional Commits), branch names, PR titles and descriptions, code comments, docs, changelog
  (`communication.repo_language: en`). The user's language never leaks into the repo, unless the product itself is localized.
- Be concise: what you did, what's next, open questions. No narration of every command.
- Asking questions is welcome, but only the ones that matter: real preferences, expensive-to-undo choices, unclear requirements, version numbers.
  Don't ask what the repo or the context already answers, and don't pile up obvious yes/no questions. Bundle questions into one message and
  give a proposed answer for each ("I'd go with X because …, ok?"). Otherwise decide, and record the decision in the PR or `docs/adr/`.
- **Version numbers:** whenever one is needed (release, adoption), propose the next one with a reason and ask for confirmation.

## 8. Map

| File | Purpose |
|---|---|
| `project.config.yaml` | What to build, stack, quality bars, git + agent settings |
| `docs/WIREFRAME.md` | Screens, flows, data model |
| `docs/GIT_WORKFLOW.md` | Branching, commits, versioning, releases |
| `docs/AGENT_WORKFLOW.md` | Threads, worktrees, handoff, models, review gate |
| `docs/WOW_ADDON.md` | World of Warcraft addon Developer Options rules |
| `docs/NEW_PROJECT.md` | Start a new project from this template |
| `docs/ADOPT_EXISTING_REPO.md` | Convert an existing repo to this frame |
| `scripts/topic.sh` | Create/clean topic branches and worktrees |
| `scripts/init.sh` | One-time local git setup and hooks |
