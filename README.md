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

It splits the task into PRs, then builds, reviews and merges them.

## 💡 Explain

Ask about anything, and it answers in plain words:

```
/wstack:explain how caching works
```

The answer is short by default. Ask for it step by step if you want to go deeper.

## 🪞 Reflect

Run it at the end of a session, and it turns your corrections into rules:

```
/wstack:reflect
```

You approve the wording before anything changes.

## ✍️ Humanize

Give it some writing, and it takes out whatever sounds like AI:

```
/wstack:humanize README.md
```

The meaning and the voice stay the same.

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
