#!/usr/bin/env bash
set -euo pipefail

pr=$1

refuse() {
  echo "PR $pr wasn't approved: $1" >&2
  exit 1
}

cd "$(git rev-parse --show-toplevel)"
commit=$(git rev-parse HEAD)
latest=$(gh pr view "$pr" --json headRefOid --jq .headRefOid)

[ "$commit" = "$latest" ] || refuse "you're not on its latest commit."
[ -z "$(git status --porcelain)" ] || refuse "this copy has changes that aren't in the PR."
.wstack/check.sh || refuse "its checks failed."

gh api "repos/{owner}/{repo}/statuses/$commit" --silent \
  -f state=success -f context=wstack/review -f description="Approved by a wstack reviewer"
echo "Approved PR $pr at ${commit:0:7}."
