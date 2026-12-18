# Agent workflow

## Session menu

At the start of every new session ask once (choice menu if available, else numbered list):

| Question | Options |
|---|---|
| Branch mode | **Dev only**: work on `dev`. **Feature branches**: topic branches off `dev`. |
| Presence | **Together** (capture mode) or **AFK** |
| What is on your mind? | Free text: complaint, request, feature text |

Then save the branch mode: `git config ai.branchMode dev-only` or `feature` (the commit hook reads it).
Recommend **Dev only** while the project is young and the owner reviews everything; **Feature branches** once `main` is a serious version.

## Status

`/board` (any tool: ask "status"): TLDR of the current work and the board, always in the order Testing → In progress → Todo → Backlog. Backlog shows only the 3–5 most relevant tasks; `/board backlog` shows all, `/board <words>` searches.
Tasks are a **clickable menu**: pick one → full detail and what is unclear → answer or add a note (goes into that task, no new task) or move it → **Back to board** at any point.
Tools without clickable menus: numbered list, reply with the number.
On request, an **overview** instead: tasks ready for testing, 5–7 recommended next tasks, then the backlog grouped into broad categories (no subtask lists unless asked). Report real status, flag uncertainty.

## Together mode (capture mode)

The owner is present but busy writing or speaking: tasks, test findings, complaints. This is the one working mode at the computer, in Dev only and Feature branches alike.

- **Stay silent.** No replies, no questions, no commentary while the owner is capturing: the owner must not be pulled off their train of thought. If the tool forces a reply, make it one short line (`T-014, T-015 noted`).
- **Capture → board → build.** Every item goes to `BOARD.md` right away (merged into existing tasks where they overlap), then the agent starts building without waiting, group by group, like AFK. By the time the owner finishes, part of it may already be done.
- **Report once** when the owner says they are done (or asks): TLDR with done / how to test / needs a decision. Then the owner tests, dictates findings the same silent way, and the loop repeats until the owner says done.
- Bugs still go one at a time, and parked questions go on the task (`blocked: needs owner`), not into the chat.

## AFK mode

1. **List:** print `Todo` and `Backlog` as two separate numbered lists (title, type, one line each). Mark `blocked: needs owner` items; AFK never takes them.
2. **Menu:** ask what to do. Examples of answers: `all todo` · `todo 1-5, backlog 3,8` · `until I'm back`.
   `until I'm back` = Todo first, then Backlog by priority, stopping at anything blocked or needing a decision.
   Picked Backlog items move to Todo.
3. **Keep awake:** ask `Keep the machine awake (display may turn off)?` Yes → `./scripts/keep-awake.sh start`. No → touch no power settings.
   **Amphetamine running on the Mac?** `start` exits with code 3: ask (menu) before anything: (1) **Reconfigure it** (recommended): replace its session with an indefinite one that allows display sleep, run `keep-awake.sh start --amphetamine`; `stop` ends it and restores the owner's usual indefinite session with the display kept on. (2) **Leave it** (screen stays on). (3) **Touch nothing.**
   On a Mac, Yes also means `./scripts/keep-awake.sh display-off` (screen off, Mac stays awake). Release only the assertion this run created.
   Only stop what you started: `./scripts/keep-awake.sh stop` when the owner says "afk off", and when the run ends.
   A cloud session has no local machine; skip the question there.
4. **Work** through the chosen tasks, never exceeding limits the owner set. Do not stop to ask; park open questions on the task (`blocked: needs owner`) and go on with the next one.
   - **Dev only:** one after another on `dev`, commit per task (`Refs: T-xxx`).
   - **Feature branches:** each task on its own branch **and worktree**, in parallel where independent (respect dependencies, avoid conflicting edits). Take each to the first testing point and record the initial agent test results exactly, failures and tests that could not run included. **Do not merge while AFK.**
5. **Never, even AFK:** release, tag, merge into `main`, force-push, delete things, spend money.
6. **End:** stop dispatching, safely finish or pause in-flight work (never discard changes), run the review gate (Dev only) or leave the branches waiting (Feature branches), move finished tasks to **Testing** with a `Test:` line each.
   **End-of-AFK ritual:** short overview, then per task: purpose, branch/worktree, status, initial test results, blockers, concrete test steps. The owner picks **one** task (clickable menu, text fallback): test, fix, review gate, owner-approved merge, then the next. A blocked or rejected task needs the owner's decision; never switch silently. Never call an untested task done.

`afk off` (owner back) → stop keep-awake if started, switch to Together.

## Repeated failed fixes

After repeated unsuccessful attempts at the same issue, explain what was tried and ask how to proceed. Unattended runs: record the failures on the task, park it, report the blocker.

## Feature request intake

The owner writes one long text with many wishes. The agent:

1. Splits it into tasks (one concern each), writes them to `BOARD.md` in human-readable form, like a real project board.
2. **Merges** anything that belongs to an existing task into that task instead of adding a new one.
3. **Groups** tasks (same area or dependency), orders the groups, and proposes how to run: both modes build group by group without waiting; Together reports once when the owner says they are done, AFK when the run ends.
4. Builds the groups. Features: a group at a time, many tasks in one go. Bugs: one at a time, board kept current.
5. Polish loop: after testing, the owner's feedback goes into the task notes and the task is fixed until the owner says done. Only then → Done.

Rules for the board itself:
- Update `BOARD.md` in the same commit as the work. New observations during work → new/merged task, not scope creep.
- A new request that overlaps an open task is written into that task (Notes/Acceptance), not as a new one.
- Done tasks stay in Done (newest first); trim to the last ~20 when it gets long, history is in git.

## Release gate

`dev` → `main` only when no task is left in Todo/In progress/Testing: the owner confirmed everything. Running ahead in AFK costs a full test pass before release; that is the point.
Exception: the owner explicitly says to release with open Todo.

## One topic, one thread

- A thread has one topic. If the user drifts to something else, say so and offer a new thread with a handoff prompt, or park it on the board. The user decides.
- Feature branches mode: one topic = one branch. Parallel topics: one **git worktree** each (`./scripts/topic.sh feat name --worktree`); never switch branches in a shared tree.
- After merge: `./scripts/topic.sh clean <type>/<name>`.

### Handoff template

```
Topic: <type>/<short-name> – <one sentence goal>
Repo: <owner/repo>, branch: <branch>, based on dev@<short sha>
Where to work: <worktree path or "main checkout">
Context: <3–6 bullets: decisions, constraints, board task ids>
Acceptance: <criteria>
First step: Read AGENTS.md, then <concrete next action>
```

## Model roles

| Role | Default | Effort |
|---|---|---|
| Implementer | Claude Sonnet | medium |
| Reviewer | Claude Opus | extra-high (xhigh) |

- Config: `project.config.yaml → agent.models`. A rule cannot switch the model of the running chat.
- Claude Code: `.claude/settings.json` sets the session to Sonnet; `.claude/agents/reviewer.md` pins the reviewer (Opus, xhigh, fresh context). Main-session effort: `/effort medium`.
- Other tools: start a separate session on the strongest model and paste: "Review `git diff origin/dev...HEAD` per `.claude/agents/reviewer.md`."

## Review gate procedure

1. Everything committed, tests pass. 2. Run the reviewer (`/review-branch`). 3. Fix BLOCKERs/SHOULDs, re-run until `VERDICT: APPROVE`.
4. Feature branches: paste the verdict in the PR, get the owner's approval, merge into `dev`. Dev only: note it in the board's run summary.

## Session end

Committed and pushed, board current, next step written down, nothing half-done in the tree.

## Where to work

- **Anywhere is allowed**, including mobile and cloud sessions (rules, board, small changes, AFK runs started from the phone).
- **Recommend the computer** (local clone) when it matters: Mac app and web app development, WoW addon (game folder), anything that needs a local build, simulator or device. Say so in one line, do not refuse.
- The owner's explicit choice always wins.

## Testing: what runs where

- Default: develop against `main` as the stable base.
- To test, switch to `dev` or the feature branch yourself and tell the owner what to do: reload the game, restart the hub, open the URL, which build was made (Mac app: where the build is). Details and links: [DEPLOYMENT.md](DEPLOYMENT.md).
