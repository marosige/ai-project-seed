# World of Warcraft addon rules

These rules apply to World of Warcraft addon projects in addition to the common agent workflow.

## Developer Options

- Provide a local, player-initiated export of saved addon data, including available items and auction-house data, and the actual inputs
  and results used in addon decisions and calculations. Identify missing or unexported coverage explicitly; do not claim a partial export is complete.
  Inspection must not perform the gameplay actions it describes.
- For missing or stale data, give concrete instructions to obtain or refresh it and let the player choose to export the data already available.
- Developer Options starts collapsed on first use. Persist the player's open or closed choice across `/reload` and game restarts.
- When an export is ready, provide three separately copyable AI prompts: announce that a fresh export is available; independently check
  the calculations; and check and fix issues on a separate neutral branch. The prompts must not imply that missing coverage was exported.
- If writing a prepared export to disk requires a reload, offer `Reload` and `Cancel`: reload only when the player chooses `Reload`;
  `Cancel` only closes the prompt. This is separate from the missing or stale data choice.

## List calculations

Provide a WoW-style folder tree and a tabbed reader, with clickable data sources. `Locate` navigates to the active tab's item in the tree
without closing other expanded branches. Offer a toggle to combine single-child folder chains.

For repeated unsuccessful fixes, follow the [common workflow](AGENT_WORKFLOW.md#repeated-failed-fixes).
