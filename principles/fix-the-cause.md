# Fix the cause

A bug often shows up a long way from where it started. Reproduce it, then work backwards until you find the code that got it wrong. That's what you change, along with anywhere else your PR makes the same mistake.

Be suspicious of a fix that only makes the error go away, like another check, a retry or an ignored exception. That's only the right fix when the error is something the app should expect, like a dropped connection.
