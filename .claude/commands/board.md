---
description: Status TLDR + clickable board; open a task for details and answer it
argument-hint: [backlog | <search words>]
---
**1. TLDR, no prose** (read `BOARD.md` and git state; change nothing yet)
- **Work:** branch + mode (`git config ai.branchMode`), Together/AFK, clean/dirty tree, commits ahead of `origin/dev`, what is running now.
- **Board:** counts per column, then one line each (`T-id title · type · group`) in this order: **Testing** (+ how to test), **In progress**, **Todo** (numbered), then Backlog. Mark `blocked: needs owner`.
- **Backlog:** only the 3–5 most relevant (bugs and items tied to current work first), then `+N more`.
- Argument `backlog`: whole Backlog, numbered. Any other argument: tasks matching those words.

**2. Clickable list.** Call `AskUserQuestion` "Open a task?" with up to 4 options, one per task, label `T-id title`, description = column + one line.
Order: **Testing, In progress, Todo, Backlog** (same as the TLDR). More than 4 tasks: add a `More…` option that shows the next 4. `Other` = type a task id or words.

**3. Task detail** (after a click). Print the full task: description, acceptance, notes/history, test line, status, group. Say what is unclear or needs a decision, briefly.
Then `AskUserQuestion` with:
- `Back to board` (always first: re-print the TLDR and the clickable list)
- `Answer / add note` (free text via `Other`; write it into **this task's** Notes or Acceptance, never as a new task)
- `Move` (Backlog / Todo / Testing / Done: **Done only on the owner's say**)
After an answer or a move: confirm in one line, then show the clickable list again.

**4.** End with one suggested next step (e.g. stale or duplicate tasks to prune).
