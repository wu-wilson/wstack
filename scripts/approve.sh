#!/usr/bin/env bash
set -euo pipefail

pr=$1
proof=${2:-}

refuse() {
  echo "PR $pr wasn't approved: $1"
  exit 1
}

commit=$(git rev-parse HEAD)
latest=$(gh pr view "$pr" --json headRefOid --jq .headRefOid)

[ "$commit" = "$latest" ] || refuse "you're not on its latest commit."
[ -z "$(git status --porcelain)" ] || refuse "this copy has changes that aren't in the PR."
grep -qs '```' "$proof" || refuse "it needs proof. Pass a file with the commands you ran and what they printed."

visible=$(LC_ALL=C sed '/<details/,/<\/details>/d' "$proof" | wc -w | tr -d ' ')
[ "$visible" -le 200 ] || refuse "the visible part of your proof is $visible words. Keep it under 200 and put the output inside <details>."

proof_url=$(gh pr comment "$pr" --body-file "$proof")
gh api "repos/{owner}/{repo}/statuses/$commit" --silent \
  -f state=success -f context=wstack/review -f description="Approved with proof" -f target_url="$proof_url"
echo "Approved PR $pr at ${commit:0:7}."
