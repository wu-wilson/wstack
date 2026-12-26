---
name: app-patterns
description: How apps should handle errors, logging, loading and state. Use when writing, changing or reviewing a client, a server or a scheduled job.
user-invocable: false
---

# App patterns

If the project already has its own way of doing one of these, follow that. Apply the rest to the code your change touches, not the whole app.

## Errors

- Handle a failure where you can do something about it, and let everything else reach one error handler.
- Show people a message written for them, and keep the raw error in the logs.
- Set a timeout on every call to a server, a database or an API.
- Wrap the client in an error boundary, so one broken component doesn't blank the page.

## Logging

- Log one line with the outcome of each request or job, and the full cause of every unexpected error.
- Say who or what it was about with an ID, not a name or an email.
- Take out debug logs once you're done with them.

## Loading

- Keep each request in a hook or a store, along with its loading and error states.
- Ignore an answer that arrives after the person has moved on.
- Wait a moment before showing a loading state, so it doesn't flash when the answer is quick.
- Show an error right away, with a way to retry.

## State

- Keep state in the component that uses it, and only move it to a store when other components need it.
- Calculate what you can instead of storing it twice.
- If you show a change before it's saved, undo it and say so when the save fails.
