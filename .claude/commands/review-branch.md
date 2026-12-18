---
description: Run the independent review gate on the current branch
---
Make sure everything is committed and tests pass. Launch the `reviewer` subagent on the current branch against `origin/dev`
(in Dev only mode: on the commits since the last review or since `origin/main`).
Fix all BLOCKER items (and SHOULD unless justified), commit, and run the reviewer again until it returns APPROVE.
Feature branches mode: open the PR into `dev`; merge only after I approve.
