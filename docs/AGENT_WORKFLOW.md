# Agent workflow

How AI agents work in this repo: threads, branches, worktrees, handoff, model roles.

## One topic, one thread

- A **thread** is one chat / agent session. Give it one topic. The topic maps to one branch (`feat/…`, `bug/…`).
- The agent states the topic at the start ("Topic: `feat/user-login` – add email login") and checks it on every session start.
- **Topic drift:** when the user raises something unrelated, the agent says so and offers to move it to a new thread:
  creating the branch/worktree and producing a handoff prompt. The user decides; both answers are fine.
- Small asides that do not change code (questions, explanations) do not need a new thread.

### Handoff template

The agent prints this, the user pastes it as the first message of the new thread:

```
Topic: <type>/<short-name> – <one sentence goal>
Repo: <owner/repo>, branch: <type>/<short-name>, based on dev@<short sha>
Where to work: <path of the worktree or "main checkout">
Context so far: <3–6 bullets: decisions, constraints, links to files/issues>
Acceptance: <criteria>
First step: Read AGENTS.md, then <concrete next action>
```

## Branch and worktree rules

- Always branch from **freshly fetched `dev`**. `./scripts/topic.sh <type> <name>` does it.
- **Single task at a time:** use the normal checkout. The topic script switches it to the topic branch and you keep working there; no worktree needed.
- **Parallel tasks:** one worktree per topic, siblings of the repo folder:
  `../<repo>.worktrees/<type>-<name>` (`./scripts/topic.sh feat user-login --worktree`). Each agent thread works only inside its own worktree.
  Never `git checkout` in a worktree to start a different topic.
- After the PR is merged: `./scripts/topic.sh clean <type>/<name>` (removes worktree, deletes local branch if merged).
- Agents may run all routine git commands themselves (AGENTS.md §4).

## Model roles

| Role | Default | Effort | When |
|---|---|---|---|
| Implementer | Claude Sonnet | medium | all coding, tests, docs |
| Reviewer | Claude Opus | extra-high (xhigh) | before every merge into `dev`, and on the release PR |

Configured in `project.config.yaml → agent.models`. Other tools: use the equivalent (strong fast model to implement, strongest model to review).

**Can a rule enforce this?** Partly, and honestly:
- A rule file can *require* the review gate (AGENTS.md §5), and CI can require the reviewer's verdict in the PR.
- A rule cannot switch the model of the session you are chatting in. In **Claude Code** the reliable way is the project config:
  `.claude/settings.json` sets the session model to Sonnet, and `.claude/agents/reviewer.md` pins the reviewer subagent to Opus with
  extra-high effort. A subagent runs in a **fresh context**, which is what makes it an independent review. Set effort of the main session with `/effort medium`.
- Check that your Claude Code version supports `effort` in subagent frontmatter; if it ignores it, run `/effort xhigh` before starting the review.
- Tools without per-agent model settings: start a separate session on the strongest model and paste: "Review `git diff origin/dev...HEAD` per `.claude/agents/reviewer.md`."

## The review gate (procedure)

1. Everything committed, tests pass locally.
2. Run the reviewer (Claude Code: `/review-branch`).
3. Fix BLOCKERs and SHOULDs, commit, run it again until `VERDICT: APPROVE`.
4. Paste the verdict in the PR description, then merge into `dev`.

## Session start / end checklist

Start: `git status`, current branch = topic branch?, worktree list, topic stated, `dev` fetched.
End: committed and pushed, PR opened or updated, next step written in the PR, nothing left half-done in the working tree.

## Idea backlog (not decided yet)

- A `docs/TOPICS.md` log of open topics (only if `git worktree list` + PR list stops being enough).
- A scheduled stale-branch report.
