---
name: principles
description: The principles wstack builds and reviews by.
user-invocable: false
---

# Principles

Each principle matters at a certain point in the work. When you reach that point, read its file in `${CLAUDE_PLUGIN_ROOT}/principles/` before you go on.

| When | Read |
| --- | --- |
| Splitting a task, or when a PR is getting big | `keep-prs-small.md` |
| Making a choice users will notice | `put-users-first.md` |
| Adding to or changing existing code | `delete-first.md` |
| Adding something the current design wasn't made for | `rethink-the-design.md` |
| Handling input or data from outside | `check-at-the-edges.md` |
| Adding a condition, a flag or a rule that may exist elsewhere | `one-home-per-rule.md` |
| Writing something that can be retried, rerun or stopped halfway | `keep-it-idempotent.md` |
| Changing or deleting stored data, or reaching real people | `easy-to-undo.md` |
| Fixing a bug, or reviewing a fix | `fix-root-causes.md` |
| After two failed fixes for the same problem | `question-the-assumption.md` |
