#!/usr/bin/env bash
set -euo pipefail

pr=$1

refuse() {
  echo "PR $pr wasn't merged: $1" >&2
  exit 1
}

pr_field() {
  gh pr view "$pr" --json "$1" --jq ".$1"
}

lock="$(git rev-parse --path-format=absolute --git-common-dir)/wstack-merging"
mkdir "$lock" 2>/dev/null || refuse "another merge is running. If that's wrong, delete $lock."
trap 'rmdir "$lock"' EXIT

default=$(gh repo view --json defaultBranchRef --jq .defaultBranchRef.name)
commit=$(pr_field headRefOid)
branch=$(pr_field headRefName)
title=$(pr_field title)
state=$(pr_field state)

[ "$(pr_field baseRefName)" = "$default" ] || refuse "it doesn't target $default."

if [ "$state" != MERGED ]; then
  [ "$state" = OPEN ] || refuse "it isn't open."

  git fetch --quiet origin "$default" "pull/$pr/head"
  git merge-base --is-ancestor "origin/$default" "$commit" || refuse "it's missing the latest $default. Update it and have it reviewed again."

  approval=$(gh api "repos/{owner}/{repo}/commits/$commit/status" --jq '.statuses[] | select(.context == "wstack/review").state')
  [ "$approval" = success ] || refuse "no reviewer has approved its latest commit."
  gh pr checks "$pr" >/dev/null || refuse "its GitHub checks haven't passed."

  gh pr merge "$pr" --squash --match-head-commit "$commit" --subject "$title (#$pr)" --body ""
  [ "$(pr_field state)" = MERGED ] || refuse "GitHub didn't confirm the merge."
fi

remaining=$(git ls-remote origin "refs/heads/$branch" | cut -f1)
if [ "$remaining" = "$commit" ]; then
  gh api --method DELETE "repos/{owner}/{repo}/git/refs/heads/$branch" --silent
fi
echo "Merged PR $pr into $default."
