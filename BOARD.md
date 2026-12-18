# Board

Task board, kept by the AI agent, read by the owner. Newest thinking wins: merge, split and reorder freely.

**Flow:** Backlog → Todo → In progress → Testing → Done. Columns are listed in the order you need to look at them: Testing first, Backlog last. Only the owner moves a task to **Done**.
**Todo** = the owner said "you may work on this now". **Backlog** = everything else.

Task format:

```
### T-012 Short title
`feat` · group: <name> · [blocked: needs owner]
What and why in 1–3 lines.
- Acceptance: ...
- Notes: remarks, observations, history (newest last)
- Test: how the owner checks it (filled when it moves to Testing)
```

## Testing

## In progress

## Todo

## Backlog

### T-001 Provide web app / PWA rules
`chore` · group: Seed rules · blocked: needs owner
Owner brings the existing web app and PWA rules; merge them into `docs/rules/web-app.md`.
- Notes: keep the shared parts (settings page, input) in their own files.

### T-002 Provide Mac app rules
`chore` · group: Seed rules · blocked: needs owner
Owner brings the existing Mac app rules; merge them into `docs/rules/mac-app.md`.

### T-003 Provide Mac controller pairing window rule
`chore` · group: Seed rules · blocked: needs owner
Owner brings the pairing window rule; add it to `docs/rules/mac-app.md` (controller support there needs pairing, a PWA cannot do it).

### T-004 Review WoW addon rule
`chore` · group: Seed rules · blocked: needs owner
`docs/rules/wow-addon.md` is a first guess; owner corrects it.

### T-005 Decide the repo name
`chore` · group: Seed rules · blocked: needs owner
Recommendation: `ai-software-seed` (the frame covers addons, apps, bots, not only "projects"). Migration commits reference `template.repo`, so a rename costs only the places below. Renaming touches `README.md`, `project.config.yaml → template.repo`, `docs/NEW_PROJECT.md`.

## Done
