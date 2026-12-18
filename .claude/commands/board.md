---
description: Short status of the dev work and the board (backlog: top few, rest on request)
argument-hint: [backlog | <search words>]
---
Print a TLDR, no prose. Read `BOARD.md` and git state; do not change anything.

1. **Work:** branch + mode (`git config ai.branchMode`), Together/AFK, clean/dirty tree, commits ahead of `origin/dev`, what is running right now.
2. **Board:** counts per column, then one line each (`T-id title · type · group`) for In progress, Testing (+ how to test), Todo (numbered), and anything `blocked: needs owner`.
3. **Backlog:** only the 3–5 most relevant (bugs and items tied to current work first), then `+N more`.
4. If the argument is `backlog`: print the whole Backlog, numbered. Any other argument: search the board for those words and print the matching tasks.
5. End with one suggested next step (e.g. stale or duplicate tasks to prune).
