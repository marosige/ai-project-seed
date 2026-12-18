---
description: Run the independent review gate on the current branch
---
Make sure everything is committed and tests pass. Then launch the `reviewer` subagent on the current branch against `origin/dev`.
Fix all BLOCKER items (and SHOULD unless justified), commit, and run the reviewer again until it returns APPROVE.
Only then open the PR into `dev`; obtain the user's approval before merging.
