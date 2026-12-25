# Keep it idempotent

Anything that can stop halfway eventually will, and then it gets run again. Make it idempotent, so that running it again ends up in the same place as one clean run, no matter where the last one stopped.

Begin each run by checking what's already done, including anything a crashed run left behind, like a lock or a temporary file. Save changes that belong together all at once, so a crash never leaves half of them behind. If something must only happen once, like a payment or an email, give it an ID so a repeat can be recognized and skipped.

To prove it works, run it twice, then stop it partway and run it again. You should get the same result each time.
