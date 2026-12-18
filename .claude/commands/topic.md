---
description: Start or switch to a topic branch/worktree from fresh dev (Feature branches mode)
argument-hint: <feat|fix|chore|docs|refactor|perf|test|build|ci> <short-name> [--worktree]
---
Follow AGENTS.md sections 2 and 4. Run `./scripts/topic.sh $ARGUMENTS`, switch your working directory to the new branch/worktree and restate the topic in one sentence.
If another task is already running in this checkout, use `--worktree`. In Dev only mode there are no topic branches: tell me and stay on `dev`.
