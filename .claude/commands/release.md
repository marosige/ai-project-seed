---
description: Prepare a release (dev -> main, optional tag). Asks for confirmation before merging and tagging.
---
Follow docs/GIT_WORKFLOW.md "Release". First check BOARD.md: if any task is in Todo, In progress or Testing, list them and stop unless I explicitly allow the release.
Propose the next version from the Conventional Commits since the last tag (a tag is optional), update `CHANGELOG.md` and `VERSION` on a `chore/release-vX.Y.Z` branch,
open the release PR `dev` -> `main`, run the reviewer gate, then **ask me** before merging and tagging.
