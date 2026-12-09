---
description: Prepare a release (dev -> main + tag). Asks for confirmation before merging and tagging.
---
Follow docs/GIT_WORKFLOW.md "Releasing". Propose the next version from the Conventional Commits since the last tag, update
`CHANGELOG.md` and `VERSION` on a `chore/release-vX.Y.Z` branch, open the release PR `dev` -> `main`, run the reviewer gate,
then **ask me** before merging and tagging.
