## ⚡ Overview

**wstack** is a Claude Code plugin that repeats myself so I don't have to.

## 🌱 Install

You'll need [`gh`](https://cli.github.com), logged in with `gh auth login`, and `jq`.

In Claude Code, run:

```
/plugin marketplace add wu-wilson/wstack
/plugin install wstack@wu-wilson
```

## 🪄 Skills

| Skill | What it does |
| --- | --- |
| `/wstack:ship` | Splits a task into PRs, then builds, reviews and merges them |
| `/wstack:explain` | Explains anything in plain words, or step by step if you ask |
| `/wstack:reflect` | Turns your corrections from a session into rules, once you approve them |
| `/wstack:humanize` | Rewrites whatever sounds like AI, without changing the meaning |
| `/wstack:readme` | Writes or tidies a README in my usual format |

## 🛠️ Local Setup

#### 1. Clone the repository

```bash
git clone https://github.com/wu-wilson/wstack.git
cd wstack
```

#### 2. Load the plugin

```bash
claude --plugin-dir .
```

To check the plugin's files, run `claude plugin validate .`.
