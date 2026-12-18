# ai-software-seed

A rule frame for AI-assisted hobby software. Any coding agent (Claude Code, Codex, Gemini CLI, Cursor, Copilot) follows it.
You describe what you want in plain text; the agent turns it into board tasks, builds them, and you test.

```
project.config.yaml + docs/WIREFRAME.md + BOARD.md  ─►  AGENTS.md (rules)  ─►  agent builds
                                                         ▲ CLAUDE.md · GEMINI.md · copilot · cursor point here
```

## Use it

**New project:** GitHub → *Use this template*, clone, `./scripts/init.sh`, `git switch -c dev && git push -u origin dev`,
then tell the agent: *"Read AGENTS.md and bootstrap this project: <idea>"* ([details](docs/NEW_PROJECT.md)).

**Existing (or empty) project:** tell the agent: *"Migrate this repo to https://github.com/marosige/ai-software-seed"* or run `/adopt`. You pick the scope: frame from now on, frame + convert the past, or preview only. Migrated changes are marked in commits ([details](docs/ADOPT_EXISTING_REPO.md)).

## How it works

| | |
|---|---|
| Language | Chat in your language, everything in the repo in English |
| Session start | Menu: **Dev only** or **Feature branches**, **Together** or **AFK**, plus a free text box |
| Feature request | One long text → tasks on [`BOARD.md`](BOARD.md), merged and grouped by the agent |
| Together | You write or speak tasks and findings, the agent stays silent, builds in the background, reports once when you say done |
| AFK | Agent lists Todo + Backlog, you pick (`todo 1-5, backlog 3,8` / `until I'm back`), optional keep-awake |
| Board | Backlog → Todo → In progress → Testing → **Done** (only you set Done) |
| Branches | `main` = serious versions (tags optional) · `dev` = free · feature branches in the second mode |
| Release | `dev` → `main` only when no Todo is left open (unless you say otherwise) |
| Review | Sonnet implements, fresh-context Opus reviews before merges and releases |
| Project rules | [`docs/rules/`](docs/rules/README.md): web app/PWA, Mac app, Android (TV), WoW addon, input, controller, settings page |

## Layout

| Path | Purpose |
|---|---|
| `AGENTS.md` | All base rules |
| `BOARD.md` | Task board |
| `project.config.yaml` | What to build, stack, settings |
| `docs/` | `WIREFRAME`, `GIT_WORKFLOW`, `AGENT_WORKFLOW`, `NEW_PROJECT`, `ADOPT_EXISTING_REPO`, `rules/` |
| `scripts/` | `topic.sh`, `init.sh`, `keep-awake.sh` |
| `.claude/` | Claude Code settings, `reviewer` agent, commands `/session /afk /board /topic /review-branch /release /adopt` |
| `.github/` | PR/issue templates, CI |

## License

Add a `LICENSE` (MIT recommended).
