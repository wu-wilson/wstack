# Fix root causes

Never ship a bandaid. It makes the error go away but leaves the bug in place, like a check that skips the bad value, a retry that hides a failure or an exception that gets ignored.

Instead, reproduce the bug and work backwards until you find the code that got it wrong. Fix it there, along with anywhere else your PR makes the same mistake. Then explain the cause in the PR, because if you can't explain it, you haven't fixed it.

If the cause can't be fixed in the same PR, stop and report it rather than working around it.

When you're reviewing, reject a bandaid even if it works.
