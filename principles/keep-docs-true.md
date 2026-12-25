# Keep docs true

Wrong docs are worse than no docs, because people trust them. When your change makes a README, a docstring, a comment or an example wrong, fix it in the same PR.

Search the repo for whatever you changed, since the docs that mention it can be far from the code. If they include commands or steps, run them to make sure they still work.

Describe how things work now, not what you changed. The PR already covers that, and a line like "search now works offline too" only makes sense to someone who knew the old version.

Keep docs short, and delete any that no longer help.
