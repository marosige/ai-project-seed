#!/usr/bin/env sh
# One-time local setup: commit template, Conventional Commits check, and a guard against committing on main (and on dev outside Dev only mode).
set -e
cd "$(git rev-parse --show-toplevel)"

git config commit.template .gitmessage
git config pull.rebase true
git config push.autoSetupRemote true
git config init.defaultBranch main

hooks="$(git rev-parse --git-path hooks)"
mkdir -p "$hooks"

cat > "$hooks/commit-msg" <<'HOOK'
#!/usr/bin/env sh
msg=$(head -n1 "$1")
case "$msg" in Merge\ *|Revert\ *|fixup!*|squash!*) exit 0 ;; esac
echo "$msg" | grep -Eq '^(feat|fix|docs|style|refactor|perf|test|build|ci|chore|revert)(\([a-z0-9._/-]+\))?!?: .{1,72}$' || {
  echo "✗ Commit message must follow Conventional Commits:  feat(scope): summary  (max 72 chars)"; exit 1; }
HOOK

cat > "$hooks/pre-commit" <<'HOOK'
#!/usr/bin/env sh
# main: never. dev: only in Dev only mode (git config ai.branchMode dev-only).
# Bootstrap/merge commits: ALLOW_PROTECTED=1 git commit ...
[ "$ALLOW_PROTECTED" = "1" ] && exit 0
br=$(git symbolic-ref --short -q HEAD)
mode=$(git config --get ai.branchMode || true)
case "$br" in
  main) echo "✗ Don't commit on 'main'. Release via PR from dev  (override: ALLOW_PROTECTED=1)"; exit 1 ;;
  dev) [ "$mode" = "dev-only" ] || { echo "✗ 'dev' is for Dev only mode: git config ai.branchMode dev-only. Otherwise start a topic: ./scripts/topic.sh feat <short-name>"; exit 1; } ;;
esac
HOOK
chmod +x "$hooks/commit-msg" "$hooks/pre-commit"
echo "✓ Git configured: commit template, rebase-on-pull, commit-msg + pre-commit hooks."
