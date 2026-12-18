#!/usr/bin/env sh
# Topic branches and worktrees, always from fresh dev.
#   scripts/topic.sh feat user-login            # branch in the current checkout
#   scripts/topic.sh feat user-login --worktree # separate folder for parallel work
#   scripts/topic.sh clean feat/user-login      # remove worktree + merged local branch
#   scripts/topic.sh list                       # open topics
set -e
TYPES="feat fix chore docs refactor test perf build ci hotfix"
BASE=dev
root=$(git rev-parse --show-toplevel)
repo=$(basename "$root")

die() { echo "✗ $*" >&2; exit 1; }

case "$1" in
  list)
    git fetch -q origin 2>/dev/null || true
    echo "Worktrees:"; git worktree list
    echo; echo "Local topic branches:"
    git branch --format='%(refname:short)' | grep -E "^($(echo $TYPES | tr ' ' '|'))/" || echo "(none)"
    exit 0 ;;
  clean)
    br="$2"; [ -n "$br" ] || die "usage: topic.sh clean <type>/<name>"
    slug=$(echo "$br" | tr '/' '-')
    wt="$root/../$repo.worktrees/$slug"
    [ -d "$wt" ] && git worktree remove "$wt" && echo "✓ worktree removed"
    git fetch -q origin
    if git branch --merged "origin/$BASE" --format='%(refname:short)' | grep -qx "$br"; then
      git branch -d "$br" && echo "✓ branch deleted"
    else
      echo "! $br is not merged into $BASE; kept it"
    fi
    exit 0 ;;
esac

type="$1"; name="$2"; mode="$3"
[ -n "$type" ] && [ -n "$name" ] || die "usage: topic.sh <$(echo $TYPES | tr ' ' '|')> <short-name> [--worktree]"
echo " $TYPES " | grep -q " $type " || die "unknown type '$type'"
name=$(echo "$name" | tr 'A-Z _' 'a-z--' | sed 's/[^a-z0-9._-]//g; s/--*/-/g; s/^-//; s/-$//')
[ -n "$name" ] || die "empty name"
name=$(echo "$name" | cut -d- -f1-4)   # derived from the task title, kept to 4 words
branch="$type/$name"

git fetch -q origin
git show-ref -q --verify "refs/remotes/origin/$BASE" || die "origin/$BASE does not exist. Create it first: git switch -c dev && git push -u origin dev"
git show-ref -q --verify "refs/heads/$branch" && die "branch $branch already exists (switch to it, or pick another name)"

if [ "$mode" = "--worktree" ]; then
  wt="$root/../$repo.worktrees/$type-$name"
  git worktree add -q -b "$branch" "$wt" "origin/$BASE"
  echo "✓ worktree: $wt"
  echo "  branch:   $branch (from origin/$BASE)"
  echo "  next:     cd \"$wt\""
else
  [ -z "$(git status --porcelain)" ] || die "working tree is not clean; commit/stash first or use --worktree"
  if git show-ref -q --verify "refs/heads/$BASE"; then
    git switch -q "$BASE" && git pull -q --ff-only origin "$BASE"
  fi
  git switch -q -c "$branch" "origin/$BASE"
  echo "✓ on $branch (from origin/$BASE)"
fi
