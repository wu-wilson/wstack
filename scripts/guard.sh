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

[[ $agent == wstack:* ]] || grep -Eqs '": ?"<command-(message|name)>/?wstack:ship<' "$(field .transcript_path)" || exit 0

runs() {
  [[ $command =~ $1 ]]
}

merges='gh +pr +merge|/pulls/[0-9]+/merge|mergePullRequest'
approves='approve\.sh"? +[0-9]|repos/[^ ]+/statuses/'
pushes='git +(-[cC] +[^ ]+ +|-[^ ]+ +)*push'
rest=$'[^;&|\n]*'
protected='(master|main)'

if runs "$merges"; then
  block "PRs are only merged with wstack's merge.sh."
fi

if runs "$approves" && [ "$agent" != wstack:reviewer ]; then
  block "Only a wstack:reviewer can approve a PR."
fi

if runs "$pushes$rest[ :+/\"']$protected(\$|[[:space:];&|\"'])" ||
  { runs "$pushes" && [[ $(git -C "$cwd" branch --show-current) =~ ^$protected$ ]]; }; then
  [[ $agent == wstack:* ]] && block "Push to your own branch and open a PR instead."
  jq -n '{hookSpecificOutput: {
    hookEventName: "PreToolUse",
    permissionDecision: "ask",
    permissionDecisionReason: "This pushes straight to the default branch without a PR."
  }}'
fi
