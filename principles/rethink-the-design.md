# Rethink the design

Don't bolt a new requirement onto the side of the code with a special case, an extra flag or a second way of doing the same thing. Ask how you would have built it if you'd known about the requirement from the start, then change the design to match.

Keep the redesign to the part the requirement touches. If that's still too much for one PR, reshape the code first without changing what it does, then add the new behavior in the next one.
