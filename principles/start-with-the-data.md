# Start with the data

Before you write any logic, decide what data you need and what shape it takes. Code is easy to change later, but stored data isn't, and a bad shape means a workaround in every feature built on top of it.

Answer these questions in order:

1. **What needs to be saved?** Save each fact once, and calculate anything you can from it. For example, save someone's birthday and not their age, because a saved age would soon be wrong.
2. **How will it be used?** Think about what will be looked up most often, and organize the data so that's easy. For example, if a calendar always shows one day at a time, make it easy to find events by date.
3. **What if two people change it at once?** Make sure they can't undo or break each other's changes. For example, two people shouldn't both be able to book the last seat.

If the work is split into several PRs, set up the data in the first one so the others can build on it.
