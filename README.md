## ⚡ Overview

**wstack** is a Claude Code plugin that repeats myself so I don't have to.

## 🛠️ Install

You'll need [`gh`](https://cli.github.com), logged in with `gh auth login`, and `jq`.

In Claude Code, run:

```
/plugin marketplace add wu-wilson/wstack
/plugin install wstack@wu-wilson
```

## 🚢 Ship

Give it a task, and it comes back with merged pull requests:

```
/wstack:ship add dark mode
```

It splits the task into PRs, then builds, reviews and merges them. The agent that writes a PR never approves it, and any merge conflicts get fixed and reviewed again along the way. It only stops to ask when two changes can't both be true, or when a PR keeps failing review.

**This merges to your default branch without asking**, so think twice if that branch deploys to production.

| Rule | Enforced by |
| --- | --- |
| Only a reviewer can approve a PR | `scripts/guard.sh` |
| An approval needs passing checks and covers one exact commit | `scripts/approve.sh` |
| A PR needs that approval and the latest default branch to merge | `scripts/merge.sh` |
| PRs merge one at a time, and only through `merge.sh` | `scripts/merge.sh`, `scripts/guard.sh` |
| Pushing straight to `master` or `main` asks you first | `scripts/guard.sh` |

### Your repo's checks

Each repo needs a `.wstack/check.sh` that sets up a fresh copy and fails if anything is broken. If it's missing, wstack writes one for you to look over.

```bash
#!/usr/bin/env bash
set -e

npm ci
npm run build
```

The rules above only apply in repos that have this file.

## 🧪 Local Development

Load the plugin from a clone, without installing it:

```bash
git clone https://github.com/wu-wilson/wstack.git
claude --plugin-dir ./wstack
```

Check the plugin's files:

```bash
claude plugin validate ./wstack
```
