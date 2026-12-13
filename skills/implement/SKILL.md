---
name: implement
description: "Implement a piece of work based on a spec or set of tickets."
disable-model-invocation: true
---

Implement the work described by the user in the spec or tickets.

If the user passes a ticket reference, fetch it from the issue tracker and state its title before starting. If the reference is ambiguous, ask.

Use the `tdd` skill where the project has tests, at pre-agreed seams. Seams named in an approved spec count as agreed.

Run typechecking regularly, single test files regularly, and the full test suite once at the end.

Then review the diff with the `code-review` skill: first for bugs, then against the ticket and the project's rules. Fix what is real.

Update the docs the project's instructions require, and set the ticket's `Status:` to `done`.

Do not commit. Report the result and let the user decide.
