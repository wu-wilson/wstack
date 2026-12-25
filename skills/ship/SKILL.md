---
name: ship
description: Take a task all the way to merged pull requests.
argument-hint: <task>
disable-model-invocation: true
allowed-tools: Bash("${CLAUDE_PLUGIN_ROOT}/scripts/merge.sh" *)
---

# Ship

Take this task all the way to merged pull requests: $ARGUMENTS

You run the work. Builders write the code and reviewers approve it, so you never do either yourself.

## Prepare

The repo needs `.wstack/check.sh`, a script that sets up a fresh copy of the repo and fails if anything is broken. If it's missing, write one and show it to the user. Once they're happy with it, commit it to the default branch and push.

## Split

Break the task into PRs that each make one change and work on their own. Most tasks only need one. List the files each PR will touch, because two PRs that share a file, or where one needs the other, have to run one after the other. The rest can run at the same time.

## Build

Start one `wstack:builder` per PR. Give it the goal, the one change it owns and the files it should touch.

## Review

When a PR is ready, start a new `wstack:reviewer` with its number and goal. If the reviewer finds a problem, send it to the same builder, then have another new reviewer look at the fix.

## Merge

Merge approved PRs one at a time:

```bash
"${CLAUDE_PLUGIN_ROOT}/scripts/merge.sh" <pr>
```

The script refuses if a PR isn't ready and tells you why. Every merge leaves the other PRs behind the default branch, so ask the builder of the next one to update it, then get it reviewed again. Leave the rest until their turn comes.

## When to stop

Only stop to ask the user when two changes can't both be true, or when a PR has failed review three times. Keep the other PRs moving while you wait.

## Report

Finish with what was merged, a link to each PR, how it was tested and anything left to do.
