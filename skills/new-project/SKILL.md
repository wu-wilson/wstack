---
name: new-project
description: The user's preferred tools and folder layout. Use when starting a project from scratch or choosing what to build it with.
user-invocable: false
---

# New project

Start new projects with these tools and this layout, unless the user asks for something else. If the project already exists, keep what it has.

## Tools

Use the latest stable version of each, and only the ones the project needs.

| For | Use |
| --- | --- |
| Language | TypeScript, on Node and npm |
| Frontend | React with Vite |
| Styling | Tailwind |
| Shared state | Zustand |
| Pages | React Router |
| API | Express |
| Checking input | Zod |
| Database | Postgres, with plain SQL through `pg` |
| Sign in | Google |
| Hosting | Railway, set up in `railway.ts` |

Only add another tool when these can't reasonably do the job, and tell the user why.

## Layout

Each part gets its own folder with its own `package.json`. Leave out any part the project doesn't need, and if there's only one, put its `src/` at the top of the repo.

```
client/src/
  components/    a folder per feature, plus common/ for shared ones
  constants/
  hooks/
  lib/           plain functions
  store/         Zustand stores
  types/
server/src/
  routes/        the endpoints
  schemas/       Zod checks for what comes in
  services/      the rules and the SQL
  middleware/
  lib/
cron/            scheduled jobs
.railway/        railway.ts
schema.sql       the whole database, safe to run again
launch.sh        starts the app locally
README.md        follows the wstack:readme skill
CLAUDE.md        what Claude needs to know about the project
```

Keep routes thin. A route checks its input, calls a service and sends back the result.

## CLAUDE.md

Use the headings What This Is, Architecture, Key Decisions and Do NOT. The last one always starts with these two:

- Write test files or install testing libraries.
- Add GitHub CI.

Beyond that, only write down what's specific to the project, and add to it as decisions get made.
