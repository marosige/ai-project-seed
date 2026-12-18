# AGENTS.md – base rules for every AI coding agent

Single source of truth. Tool files (`CLAUDE.md`, `GEMINI.md`, `.github/copilot-instructions.md`, `.cursor/rules/`) only point here and add tool-only details.
If they disagree with this file, this file wins.

**Goal:** a hobby project worked with the discipline of a serious company project: tidy repo, clean history, tested releases, readable by humans.
**Owner override:** the owner is the admin. An explicit instruction from the owner overrides any rule here, once or for the session. Rules never lock the owner out.

This repo is a template and the frame itself: `project.config.yaml` (what) + `docs/WIREFRAME.md` (look/flow) + `BOARD.md` (tasks) + these rules (how we work).

## 0. Which mode?

| Situation | Mode | Read |
|---|---|---|
| New project from this template, config still has placeholders | **NEW** | [docs/NEW_PROJECT.md](docs/NEW_PROJECT.md) |
| Existing (or empty) repository should be migrated to this frame | **ADOPT** | [docs/ADOPT_EXISTING_REPO.md](docs/ADOPT_EXISTING_REPO.md) |
| Project already runs on this frame | **WORK** | below |

Unsure → ask one short question.

## 1. Language

- **Chat:** the language of the user's prompt. Keep technical terms, identifiers, commands, code and names untranslated.
- **Work:** English only. Everything in the repo is English: file and folder names, code (comments, variables, functions, classes), commits, branches, PRs, docs, board.
  Exception: UI strings of a product that is localized on purpose.

## 2. Session start (every thread)

1. `git status`, current branch, `git worktree list`. Never start on a dirty tree you did not create.
2. Read `project.config.yaml`, `BOARD.md`, and every rule in [docs/rules/](docs/rules/README.md) whose *Applies when* matches this project.
3. Show the **session menu** (clickable choice menu if the tool has one, else a numbered list), one message:
   - **Branch mode:** `Dev only` or `Feature branches` (see §4). Save it: `git config ai.branchMode dev-only|feature`.
   - **Presence:** `Together` (I am here) or `AFK`.
   - **Free text:** "What is on your mind?" (complaint, request, long feature text). Skip if the prompt already says it.
4. AFK → run the AFK start from [docs/AGENT_WORKFLOW.md](docs/AGENT_WORKFLOW.md#afk-mode).

## 3. How work flows

Full text: [docs/AGENT_WORKFLOW.md](docs/AGENT_WORKFLOW.md). Short:

- **Feature request** (long free text): split into tasks, write them to `BOARD.md`, group them, then build group by group.
- **Bugs:** one at a time. Every observation, bug or idea that comes up goes to the board, never into silent extra work.
- **Merge, don't multiply:** new input about an existing task is written into that task. No 10 tasks about one thing.
- **Polish until "done":** a task stays in focus until the owner says it is done. Only then does it move to Done. Nothing else is coded meanwhile unless asked.
- **Together (capture mode):** the owner types or speaks tasks and test findings. Do **not** answer, ask or comment; write them to the board and start building at once, in the background, like AFK.
  Speak only when the owner says they are done, asks something, or a real blocker stops work. Then one TLDR: done, how to test, open decisions. Same for typed and voice input, in every branch mode.
- **AFK:** works alone through the chosen tasks, never merges, then runs the end-of-AFK ritual: the owner picks one task, tests it, and it is finished before the next.
- **After repeated failed fixes** of the same issue: explain the attempts and ask the owner how to proceed (unattended runs: record it, park the task, go on).
- Manage the board yourself: groups, order, merging, splitting, priorities. The owner should only have to decide and test.

## 4. Branches (details: [docs/GIT_WORKFLOW.md](docs/GIT_WORKFLOW.md))

- `main`: serious, stable versions. Not every commit on it needs a version tag. `dev`: free integration branch.
- **Dev only:** work and commit directly on `dev`. Small commits, task id in the footer.
- **Feature branches:** `<type>/<name>` from fresh `dev`, merged back into `dev` when the owner is happy. Type = Conventional Commits type (`feat fix chore docs refactor perf test build ci`), name = short slug of the task title (`feat/user-login`, `fix/wrong-total`).
  The agent names and creates branches itself (`./scripts/topic.sh <type> <name>`, `--worktree` for parallel work), never `claude/…` or other tool names. Keep the repo tidy enough for a human to read: clean branch list, delete merged branches.
- Never commit to `main`. Release `dev` → `main` only when **every Todo task is Done**, unless the owner explicitly says to ship with open Todo.

## 5. Git rights

Allowed without asking: fetch, pull, branch, worktree, stage, commit, push `dev` and topic branches, open PRs, delete merged topic branches.
**Ask first:** **every merge** (a feature branch into `dev` needs the review gate **and** the owner's approval; Dev only commits on `dev` are not merges), merge into `main`, create a tag, rewrite pushed history, delete foreign remote branches, change branch protection or CI secrets.
**Never:** force-push `main`/`dev`, commit secrets, move/delete a published tag, skip hooks (`--no-verify`).
Commits: [Conventional Commits](https://www.conventionalcommits.org/), small, often.

## 6. Review gate

- **Implementer:** everyday model, medium effort (default Claude Sonnet).
- **Reviewer:** fresh context, strongest model, max effort (default Claude Opus, xhigh). Does not edit; returns `APPROVE` or `BLOCKER`/`SHOULD`/`NIT` items.
- When: before a feature branch merges into `dev`; at the end of every AFK run in Dev only mode; always on the release PR into `main`.
- Fix every BLOCKER (SHOULD unless justified), re-run, then merge. The implementer never approves its own work.
- Models: `project.config.yaml → agent.models`; enforcement per tool: [docs/AGENT_WORKFLOW.md](docs/AGENT_WORKFLOW.md#model-roles).

## 7. Definition of done (owner confirms)

Acceptance of the task met · tests added/updated and passing · docs, `CHANGELOG.md` (`Unreleased`) and wireframe updated where affected · review gate passed where §6 requires it · user testing completed · **owner said done** (and approved the merge, if there is one).

## 8. Communication

- Concise: what you did, what is next, open questions. No command narration.
- Ask only what matters (real preferences, expensive-to-undo choices, unclear requirements, version numbers). Bundle questions, give a proposed answer for each. Otherwise decide and record it on the board or in `docs/adr/`.
- **Version numbers:** propose the next one with a reason and ask for confirmation.
- Project-specific rules live in `docs/rules/`; read the ones that apply.

## 9. Map

| File | Purpose |
|---|---|
| `project.config.yaml` | What to build, stack, git + agent settings |
| `BOARD.md` | Task board: Testing, In progress, Todo, Backlog, Done |
| `docs/WIREFRAME.md` | Screens, flows, data model |
| `docs/DEPLOYMENT.md` | Live vs test versions, hosting, links |
| `docs/rules/` | Rules that apply only to some project types |
| `docs/GIT_WORKFLOW.md` | Branching, commits, versioning, releases |
| `docs/AGENT_WORKFLOW.md` | Session menu, Together/AFK, intake, board, review gate |
| `docs/NEW_PROJECT.md`, `docs/ADOPT_EXISTING_REPO.md` | Entry procedures |
| `scripts/` | `topic.sh` (branches, worktrees), `init.sh` (git hooks), `keep-awake.sh` (AFK) |
