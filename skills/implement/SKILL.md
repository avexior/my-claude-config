---
name: implement
description: "Implement a piece of work based on a spec or set of tickets."
disable-model-invocation: true
---

Implement the work described by the user in the spec or tickets.

If the user passes a ticket reference, fetch it from the issue tracker and state its title before starting. If the reference is ambiguous, ask.

Run typechecking regularly. When the code for a module works end to end, test it with the `local-test` skill, then run the project's existing test suite once.

Then review the diff with the `code-review` skill: first for bugs, then against the ticket and the project's rules. Fix what is real.

Update the docs the project's instructions require.

Close the ticket:

1. Check each acceptance criterion against the code or a test, and tick it (`- [x]`) only when it holds. Leave an unmet one unticked and write the reason under it.
2. Set `Status:` to `done` only when every criterion is ticked. Otherwise leave it as it is and tell the user what is missing.

When that was the feature's last open ticket and tickets are local files, check that the rules and decisions in the spec are in `docs/ai/modules/`, `docs/api/` and the ADRs, as far as the project uses them, and add what is missing. Then ask the user whether to delete `.scratch/<feature>/`. Delete it only on a yes, and only if it is committed, so git keeps the history.

Do not commit. Report the result and let the user decide.
