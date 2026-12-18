---
description: Start AFK mode (list Todo + Backlog, pick work, optional keep-awake) or stop it with "off"
argument-hint: [off]
---
If the argument is `off`: run `./scripts/keep-awake.sh stop` (only stops what this agent started), switch to Together mode, print the return summary (done, parked, how to test, decisions needed).
Otherwise follow docs/AGENT_WORKFLOW.md "AFK mode": print Todo and Backlog as two numbered lists, ask what to do (AskUserQuestion with the common answers; free text for e.g. `todo 1-5, backlog 3,8`),
ask about keep-awake (never touch power settings if I say no), then work through the picked tasks.
