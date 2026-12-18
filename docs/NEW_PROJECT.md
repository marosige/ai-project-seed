# Start a new project from this template

For the human:

1. On GitHub: **Use this template** → create `<owner>/<project>` (private or public).
2. Clone it, run `./scripts/init.sh`, create the integration branch: `git switch -c dev && git push -u origin dev`.
3. In GitHub settings protect `main` and `dev` (see GIT_WORKFLOW §8).
4. Tell your agent: *"Read AGENTS.md and bootstrap this project."* Describe the idea in plain words; the agent fills in the config with you.

For the agent (mode NEW):

1. **Interview** the user briefly (max 5 questions, with options): what, for whom, platform, must-have features, constraints. Do not ask what you can decide.
2. Fill `project.config.yaml` (name, type, features with acceptance criteria, stack, quality bars). Put anything undecided as `auto` and decide later with an ADR.
3. Draft `docs/WIREFRAME.md` (screen map, key screens in ASCII, flows, data model). Show it to the user. Iterate once.
4. Replace the template placeholders: project name in `README.md`, `VERSION` → `0.1.0`, empty `CHANGELOG.md` *Unreleased*, remove template-only text.
5. Record the template origin in `project.config.yaml → template` (repo + version) so updates can be pulled later (see below).
6. Work on `chore/scaffold` (from `dev`): structure, manifest, linter, formatter, test runner, `.env.example`, CI steps in `.github/workflows/ci.yml`.
7. Then one topic per selected feature: `feat/<feature>`, each with tests/docs, review gate, PR into `dev`.
   Follow the normal or AFK selection and testing flow in [AGENT_WORKFLOW.md](AGENT_WORKFLOW.md#normal-and-afk-work).
8. When the `must` features are on `dev`: release `v0.1.0` (asks the owner).

## Pulling template updates later

```
git remote add seed https://github.com/marosige/ai-project-seed.git   # once
git fetch seed
git diff <template.version>..seed/main -- AGENTS.md docs/ scripts/ .claude/ .github/
```
Apply what you want on a `chore/update-ai-frame` branch and update `template.version`.
