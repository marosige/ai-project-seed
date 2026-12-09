#!/usr/bin/env sh
# One-time local setup: commit template + commit-msg hook (Conventional Commits).
set -e
cd "$(git rev-parse --show-toplevel)"

git config commit.template .gitmessage
git config pull.rebase true
git config push.autoSetupRemote true
git config init.defaultBranch main

mkdir -p .git/hooks
cat > .git/hooks/commit-msg <<'HOOK'
#!/usr/bin/env sh
msg=$(head -n1 "$1")
case "$msg" in
  Merge\ *|Revert\ *|fixup!*|squash!*) exit 0 ;;
esac
echo "$msg" | grep -Eq '^(feat|fix|docs|style|refactor|perf|test|build|ci|chore|revert)(\([a-z0-9._/-]+\))?!?: .{1,72}$' || {
  echo "✗ Commit message must follow Conventional Commits:"
  echo "  feat(scope): summary   (max 72 chars)"
  exit 1
}
HOOK
chmod +x .git/hooks/commit-msg
echo "✓ Git configured: commit template, rebase-on-pull, commit-msg hook."
