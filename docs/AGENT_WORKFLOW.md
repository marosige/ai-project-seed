# Agent workflow

How AI agents work in this repo: threads, branches, worktrees, handoff, model roles.

## One topic, one thread

- A **thread** is one chat / agent session. Give it one topic. The topic maps to one branch (`feat/…`, `bug/…`).
- The agent states the topic at the start ("Topic: `feat/user-login` – add email login") and checks it on every session start.
- **Topic drift:** queue an unrelated request in the appropriate backlog item or a new one. Do not mix it into the active topic;
  use a separate thread and branch when selected.
- Small asides that do not change code (questions, explanations) do not need a new thread.

## Normal and AFK work

The backlog is the existing project task tracker (for example, issues or the feature list in `project.config.yaml`).
Record new requests there, updating the matching item or creating an item with enough context to resume. Do not add a separate tracker
when one already exists; if none exists, agree on a durable project-local backlog before work is queued.

### Backlog overview

On request or occasionally, give a short overview in this order:

1. Tasks ready for user testing.
2. 5–7 recommended next tasks, or fewer if fewer suitable tasks are known.
3. The whole backlog grouped into broad categories based on what the user requested.

Summarize categories without listing every subtask unless the user asks for detail. Report the actual known status and make uncertainty,
missing information and blockers explicit; do not present incomplete work as ready for user testing. An overview does not select or start a task.

### Normal mode

1. Keep at most one bug or change task active. A feature may contain multiple related parts. Record new requests in the backlog instead of starting another task.
2. When no development task is active, present the eligible backlog items in a clickable, keyboard-selectable single-choice menu,
   including an option to choose something else. Use the interface's native selection tool where available. If it is unavailable,
   explain that limitation and accept a text selection instead. Do not start a backlog item without the user's selection.
3. Work on the selected topic through implementation, user testing, fixes, the definition of done and user-approved merge into `dev`.
   Do not start another development task before that merge. If the task is blocked or the user rejects it, ask how to proceed
   rather than silently switching.

### AFK mode

1. Start AFK only when the user explicitly enables it. Follow the user's AFK settings for scope, concurrency and stopping limits;
   never exceed an explicitly specified limit. Select eligible tasks within the assigned scope in backlog priority order, respecting dependencies
   and avoiding conflicting edits. Continue until the configured limit is reached or the assigned backlog has no eligible tasks remaining.
2. Give each task its own topic branch and worktree. Implement it to the first user-testing point and run the relevant initial agent tests; record the exact results,
   including failures or tests that could not run. Leave the branch and worktree available for the user to test on return.
   Initial agent testing is not a substitute for user testing or the review gate. Do not merge AFK tasks while the user is away.
3. If a task needs a user decision or cannot safely proceed, record the blocker and preserve its work. Other independent tasks may
   continue within the AFK settings.

For AFK work running on a Mac, automatically turn the display off while keeping the Mac awake, subject to available permissions.
Once the assigned work has finished or stopped, release only the wake-prevention assertion created for that work so the Mac can sleep naturally.
Never force the Mac to sleep or interfere with other applications' work or wake assertions. Report inability to apply this behavior.

### End-of-AFK ritual

When the user returns or ends AFK, stop dispatching new work. Safely finish or pause in-flight work and report incomplete or blocked
tasks honestly; do not discard changes. Give an overview, then present tasks one at a time: purpose, branch/worktree, current status,
initial test results, blockers and concrete steps for the user to test it. Offer the user a clickable, keyboard-selectable choice of task
or something else, with the text fallback above. After selection, return to normal mode: the user tests that one task, and the agent addresses feedback and completes
the review and obtains the user's approval for that merge before starting another. Leave all other branches waiting.
Do not represent an untested task as done.

### Repeated failed fixes

After repeated unsuccessful attempts to fix the same issue, explain the attempts and ask the user how to proceed. If the user explicitly
requested unattended work, continue within that authorization and its limits, record the failures, and report any unresolved blocker.

## Handoff template

The agent prints this, the user pastes it as the first message of the new thread:

```
Topic: <type>/<short-name> – <one sentence goal>
Repo: <owner/repo>, branch: <type>/<short-name>, based on dev@<short sha>
Where to work: <path of the worktree or "main checkout">
Context so far: <3–6 bullets: decisions, constraints, links to files/issues>
Acceptance: <criteria>
First step: Read AGENTS.md, then <concrete next action>
```

## Branch and worktree rules

- Always branch from **freshly fetched `dev`**. `./scripts/topic.sh <type> <name>` does it.
- **Single task at a time:** use the normal checkout. The topic script switches it to the topic branch and you keep working there; no worktree needed.
- **Parallel tasks:** one worktree per topic, siblings of the repo folder:
  `../<repo>.worktrees/<type>-<name>` (`./scripts/topic.sh feat user-login --worktree`). Each agent thread works only inside its own worktree.
  Never `git checkout` in a worktree to start a different topic.
- After the PR is merged: `./scripts/topic.sh clean <type>/<name>` (removes worktree, deletes local branch if merged).
- Agents may run all routine git commands themselves (AGENTS.md §4).

## Model roles

| Role | Default | Effort | When |
|---|---|---|---|
| Implementer | Claude Sonnet | medium | all coding, tests, docs |
| Reviewer | Claude Opus | extra-high (xhigh) | before every merge into `dev`, and on the release PR |

Configured in `project.config.yaml → agent.models`. Other tools: use the equivalent (strong fast model to implement, strongest model to review).

**Can a rule enforce this?** Partly, and honestly:
- A rule file can *require* the review gate (AGENTS.md §5), and CI can require the reviewer's verdict in the PR.
- A rule cannot switch the model of the session you are chatting in. In **Claude Code** the reliable way is the project config:
  `.claude/settings.json` sets the session model to Sonnet, and `.claude/agents/reviewer.md` pins the reviewer subagent to Opus with
  extra-high effort. A subagent runs in a **fresh context**, which is what makes it an independent review. Set effort of the main session with `/effort medium`.
- Check that your Claude Code version supports `effort` in subagent frontmatter; if it ignores it, run `/effort xhigh` before starting the review.
- Tools without per-agent model settings: start a separate session on the strongest model and paste: "Review `git diff origin/dev...HEAD` per `.claude/agents/reviewer.md`."

## The review gate (procedure)

1. Everything committed, tests pass locally.
2. Run the reviewer (Claude Code: `/review-branch`).
3. Fix BLOCKERs and SHOULDs, commit, run it again until `VERDICT: APPROVE`.
4. Paste the verdict in the PR description, obtain the user's approval for that merge, then merge into `dev`.

## Session start / end checklist

Start: `git status`, current branch = topic branch?, worktree list, topic stated, `dev` fetched.
Normal end: record the task's status and next step; complete the review and merge before starting another task.
AFK pause/end: preserve each branch and worktree for user testing and report any incomplete work or blockers.

## Idea backlog (not decided yet)

- A `docs/TOPICS.md` log of open topics (only if the existing backlog and `git worktree list` + PR list stop being enough).
- A scheduled stale-branch report.
