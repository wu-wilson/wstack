---
name: principles
description: The principles wstack builds and reviews by.
user-invocable: false
---

# Principles

Each principle matters at a certain point in the work. When you reach that point, read its file in `${CLAUDE_PLUGIN_ROOT}/principles/` before you go on.

| When | Read |
| --- | --- |
| Splitting a task, or working on a PR that's getting big | `keep-prs-small.md` |
| Building something new, or adding a new kind of data | `start-with-the-data.md` |
| Making a choice users will notice | `put-users-first.md` |
| Adding to or changing existing code | `delete-first.md` |
| Adding something the current design wasn't made for | `rethink-the-design.md` |
| Handling input or data from outside | `check-at-the-edges.md` |
| Adding a condition, a flag or a rule that may exist elsewhere | `one-home-per-rule.md` |
| Writing something that can be retried, rerun or stopped halfway | `keep-it-idempotent.md` |
| Changing or deleting stored data, or reaching real people | `easy-to-undo.md` |
| Using a secret or personal data, or committing or posting anything | `keep-secrets-out.md` |
| Changing something that docs, docstrings or comments describe | `keep-docs-true.md` |
| Fixing a bug, or reviewing a fix | `fix-root-causes.md` |
| Trying a third fix for the same problem | `question-the-assumption.md` |

If the work touches the UI, follow `${CLAUDE_PLUGIN_ROOT}/skills/design/SKILL.md` too. For a README, follow `${CLAUDE_PLUGIN_ROOT}/skills/readme/SKILL.md`.

## PR format

- **Title:** one short lowercase line with no dashes, like `feat: add search + fix sorting`. Start it with `feat`, `fix`, `refactor`, `docs` or `chore`.
- **Description:** three sections called Motivation, Changes and Testing, with a sentence or two in each. Testing covers how to try the change. Say only what a reviewer needs to know, and leave out anything they can see in the code. Don't add a line about who or what wrote it.

Follow `${CLAUDE_PLUGIN_ROOT}/skills/humanize/SKILL.md` when you write it, and for any docs or UI copy in the PR.
