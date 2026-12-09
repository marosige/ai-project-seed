@AGENTS.md

# Claude Code specifics

- Models: `.claude/settings.json` defaults the session to **Sonnet**. Set effort to **medium** for implementation (`/effort medium`).
- Review gate: before merging a topic branch into `dev`, run the `reviewer` subagent (`.claude/agents/reviewer.md`, Opus, extra-high effort),
  or the `/review-branch` command which does it for you. A subagent runs in a fresh context, which is what the gate needs.
- Slash commands (`.claude/commands/`): `/topic` (start/switch topic), `/review-branch`, `/release`, `/adopt`.
- Git permissions are pre-set in `.claude/settings.json` (routine git allowed, force-push and pushes to `main`/`dev` denied).
- Commit/PR attribution: follow whatever your harness's system reminder says.
