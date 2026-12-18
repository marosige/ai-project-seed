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

### T-005 Repo name: `ai-software-seed`
`chore` · group: Seed rules
Decided: the frame covers addons, apps and bots, so "software" fits better than "project". All references in the repo are renamed.
- Test: rename the GitHub repo to `ai-software-seed` (Settings → General). Old links redirect. Say if you prefer another name.

### T-004 WoW addon rules
`chore` · group: Seed rules
Your own rules are in `docs/rules/wow-addon.md` (my earlier guess is gone).
- Test: read `docs/rules/wow-addon.md`; the Developer Options and list calculation rules should match what you want.

## In progress

## Todo

## Backlog

### T-001 Provide web app / PWA rules
`chore` · group: Seed rules · blocked: needs owner
You import your existing web app and PWA rules into `docs/rules/web-app.md`. Keep shared parts (settings page, input) in their own files.

### T-002 Provide Mac app rules
`chore` · group: Seed rules · blocked: needs owner
You import your existing Mac app rules into `docs/rules/mac-app.md`.

### T-003 Provide Mac controller pairing window rule
`chore` · group: Seed rules · blocked: needs owner
You import the pairing window rule into `docs/rules/mac-app.md` (a PWA cannot pair controllers).

## Done
