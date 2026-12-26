# Keep secrets out

Passwords, keys and people's personal data should never end up in code, commits, logs or PRs. Once something is pushed, assume it's been seen, because deleting it later doesn't remove it from the history.

Read secrets from the environment, and use made up data when you test. Before you commit or post anything, read it through for secrets, including command output and screenshots.

If you need a secret you don't have, test what you can without it and say what you couldn't check. If the work can't go on, stop and report which one is missing, so the user can add it to `.env` in their own copy of the repo instead of pasting it in the chat. Then load it from there, without printing it.

If one does get out, stop and report where it is without repeating it, so it can be replaced.
