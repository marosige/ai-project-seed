# AGENTS.md – instructions for AI coding agents

You are building software from this repository's specification. Read this file fully before acting.

## Inputs (in priority order)

1. `project.config.yaml` – what to build, stack, quality bars, agent permissions
2. `docs/WIREFRAME.md` – screens, flows, data model
3. `docs/GIT_WORKFLOW.md` – how to branch, commit, version, release
4. `README.md`, `CONTRIBUTING.md`

If inputs conflict or are incomplete, ask the user (or note the question in the PR) – do not invent requirements.

## Bootstrap procedure

1. **Validate** the config: required fields present, features have acceptance criteria. Report gaps.
2. **Decide the stack** for every `auto` field. Write the decision and alternatives in `docs/adr/0001-stack.md`.
3. **Scaffold** on branch `chore/scaffold`: project structure, package manifest, linter, formatter, test runner, `.env.example`, Dockerfile if hosting needs it. Replace the TODOs in `README.md` with real run/test/build commands.
4. **CI**: extend `.github/workflows/ci.yml` with lint, test, build for the chosen stack.
5. **Implement features** in config order (`must` → `should` → `could`), one branch and PR per feature: `feat/F-001-sign-in`.
   Each PR: code + tests + docs + CHANGELOG entry under *Unreleased*.
6. **Self-check** before opening a PR: run lint, tests, build; verify every acceptance criterion; confirm no secrets.
7. **Release** `0.1.0` when all `must` features are merged (follow GIT_WORKFLOW §5).

## Rules

- Follow `docs/GIT_WORKFLOW.md` exactly (branch names, Conventional Commits, squash PRs, SemVer).
- Respect `agent.must_ask_before` in the config.
- Keep the diff focused; no unrelated refactors.
- Prefer boring, well-maintained dependencies; justify each new one in the PR.
- Tests are part of the feature, not a follow-up.
- Keep `README.md` truthful: commands in it must work.
- Don't edit `project.config.yaml` features silently; propose changes in a PR.

## Definition of done

See `agent.definition_of_done` in the config. Default: acceptance met, tests pass, docs and CHANGELOG updated, CI green.

## Status reporting

After each PR, summarize: what was done, what's next, open questions.
