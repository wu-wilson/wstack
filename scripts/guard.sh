#!/usr/bin/env bash
input=$(cat)

field() {
  jq -r "$1 // empty" <<<"$input"
}

block() {
  echo "$1" >&2
  exit 2
}

cwd=$(field .cwd) || block "wstack needs jq to check this command."
command=$(field .tool_input.command)
agent=$(field .agent_type)

repo=$(git -C "$cwd" rev-parse --show-toplevel 2>/dev/null)
[ -d "$repo/.wstack" ] || exit 0

runs() {
  [[ $command =~ $1 ]]
}

merges='gh +pr +merge|/pulls/[0-9]+/merge|mergePullRequest'
approves='approve\.sh"? +[0-9]|/statuses/'
pushes='git [^;&|]*push'
protected='(master|main)'

if runs "$merges"; then
  block "PRs in this repo are only merged with wstack's merge.sh."
fi

if runs "$approves" && [ "$agent" != wstack:reviewer ]; then
  block "Only a wstack:reviewer can approve a PR."
fi

if runs "$pushes[^;&|]*[ :+/]$protected(\$|[ ;&|])" ||
  { runs "$pushes" && [[ $(git -C "$cwd" branch --show-current) =~ ^$protected$ ]]; }; then
  jq -n '{hookSpecificOutput: {
    hookEventName: "PreToolUse",
    permissionDecision: "ask",
    permissionDecisionReason: "This pushes straight to the default branch without a PR."
  }}'
fi
