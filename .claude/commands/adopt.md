---
description: Migrate this existing (or empty) repository to the frame
---
Follow docs/ADOPT_EXISTING_REPO.md step by step. Discover read-only, then ask the scope menu with AskUserQuestion
(A from now on / B frame + convert the past / C preview only), show the plan and wait for my yes. Work on `chore/migrate-frame` and `refactor/migrate-<area>` branches, never on `dev` directly.
Mark every migration commit (`migrate` in the summary, footer `Migration: <template.repo>`).
