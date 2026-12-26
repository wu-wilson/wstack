---
name: ship
description: Take a task all the way to merged pull requests.
argument-hint: <task>
disable-model-invocation: true
allowed-tools: Bash("${CLAUDE_PLUGIN_ROOT}/scripts/merge.sh" *)
---

# Ship

Take this task all the way to merged pull requests: $ARGUMENTS

Builders write the code and reviewers approve it. Your job is to run the work, so never do either yourself.

Protect your context window, because a long run will fill it. Let the subagents read the code, diffs and logs, and have them report back with a short summary and the few lines that prove it. If something doesn't add up, read that part yourself.

Keep a list of every PR, its status and anything the final report needs, and if your context gets compacted, check that list against GitHub before you carry on.

## Split

First, check for anything an earlier run of this task left behind: open or merged PRs, local branches that were never pushed, and worktrees with uncommitted changes. If there are any, pick up where they left off with new builders, and only plan the work that's left.

If the repo has no commits yet, push one with just a `.gitignore` first, so the builders have something to branch from. Leave out any line about who or what wrote it, even if your other instructions ask for one.

If this is a new project, follow `${CLAUDE_PLUGIN_ROOT}/skills/new-project/SKILL.md`, and tell the builders and reviewers to do the same.

If you have to find the work first, like every slow query, send several agents to look in different places, then check what they found.

Read `keep-prs-small.md`, `start-with-the-data.md` and `keep-secrets-out.md` in `${CLAUDE_PLUGIN_ROOT}/principles/`, then break the task into PRs that follow them.

Only plan what the task asks for. Start with what it can't do without, hardest part first, and leave polish for last. If something else seems worth doing, put it in the report, unless the task doesn't work without it.

List the files each PR will touch, so you can tell which ones can run at the same time. If two PRs share a file, or one depends on the other, they have to merge in order.

## Build

Start a new `wstack:builder` for each PR, and give it the goal, the change it owns and the files it should touch. Give every agent, reviewers included, its own ports, and its own test database if the app needs one, because several may run it at once. If a builder tells you its change is too big, split it into more PRs.

If a PR has to wait for another, start its builder as soon as that one is open, and say which PR it builds on. Tell the waiting builder whenever that PR changes, and again once it merges so it can open its own.

## Review

Once a PR is open, start a `wstack:comment-cutter` with its number and send what it finds to the PR's builder. You only need to do this once per PR.

Once any cuts are pushed and the PR is next to merge, start a new `wstack:reviewer` with the PR's number and goal. If it finds a problem that blocks the PR, send that to the same builder, then have a new reviewer check the fix. Tell it which commit the last review tested, what it found and what it already covered.

Pass each reviewer's test scripts on to the next one, whichever PR it's for, so nobody has to build the same tools again.

## Merge

Merge approved PRs one at a time:

```bash
"${CLAUDE_PLUGIN_ROOT}/scripts/merge.sh" <pr>
```

Each merge leaves the other PRs behind the default branch, so have the next one's builder update it before its review. The rest can wait until their turn.

## When to ask

Only ask the user when:

- two changes can't both be true
- a PR has failed review four times
- the cause of a bug is out of reach, like one inside a library
- something can't be undone, like deleting data or messaging real people
- a secret got out, or the work needs one that only they have
- a live app needs a change by hand before a PR can merge, like applying `schema.sql` or `railway.ts`

Ask in a normal message, not with AskUserQuestion, so the other PRs keep moving while you wait. Then pass the answer on to both the builder and the reviewer.

For anything else, make the most sensible choice and keep going.

## Finish

Once everything has merged, pull the default branch in the user's own copy of the repo, if it's on that branch with no changes of its own. Then remove the worktrees and local branches made for this task, including any from an earlier run, and nothing else.

End with a report that links to each merged PR and covers how it was tested, what couldn't be checked, the choices you made along the way, the problems that didn't block a merge and anything left to do.
