@AGENTS.md

# Claude Code specifics

- Models: `.claude/settings.json` defaults the session to **Sonnet**. Set effort to **medium** for implementation (`/effort medium`).
- Review gate: before merging a topic branch into `dev`, run the `reviewer` subagent (`.claude/agents/reviewer.md`, Opus, extra-high effort),
  or the `/review-branch` command which does it for you. A subagent runs in a fresh context, which is what the gate needs.
- Slash commands (`.claude/commands/`): `/session` (session menu), `/afk` (`/afk off`), `/board` (status + clickable board with task details; `/board backlog`, `/board <words>`), `/topic`, `/review-branch`, `/release`, `/adopt`.
- Use `AskUserQuestion` for the session menu and the AFK menu (clickable).
- Git permissions are pre-set in `.claude/settings.json` (routine git allowed, force-push and pushes to `main` denied). Dev only mode needs `git push origin dev` allowed there: the owner opens that rule.
- Commit/PR attribution: follow whatever your harness's system reminder says.
