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

## Done
