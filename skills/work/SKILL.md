---
name: work
description: Take a task from idea to reviewed code by sizing it and running the right workflow stages.
argument-hint: "the task, or a .scratch/<feature> folder to resume"
disable-model-invocation: true
---

# Work

Run one task through the stages it needs. Other skills named here are sibling folders of this one: to run a stage, read
`../<skill>/SKILL.md` and follow it.

## 1. Resume or start

List `.scratch/*/`. If the task matches a folder there, or the user asked to continue, read its `spec.md` and the `Status:`
of each ticket, say where the work stands, and go to the first unfinished stage. Otherwise start at step 2.

## 2. Size it

Read the project's instructions and the code the task touches, then pick a size and tell the user which, with the reason
in one line. They can overrule it.

| Size | Signs | Stages |
|---|---|---|
| Small | A bug, one endpoint, behaviour already clear | build → finish |
| Medium | One module, open decisions, fits one session | plan → build → finish |
| Large | Several modules or sessions | plan → spec → tickets → build each → finish |

If small work turns out to hide a real decision, stop and move it up to medium.

## 3. Plan (medium, large)

1. Run `grill-with-docs`.
2. Large only: run `to-spec`, then `to-tickets`.

**Gate 1: the plan.** Show the decisions, the test seams and, for large work, the ticket list. Ask for all the approvals
those skills need here, at once. Write no production code until the user approves.

## 4. Build

Small and medium: run `implement` in this session.

Large: take the tickets whose blockers are done, one at a time.

Give each ticket to a fresh sub-agent. Its brief: the ticket path, the spec path, the project
instructions, `../implement/SKILL.md`, and the rule that it must not commit. Afterwards read its diff and run the
checks yourself; its report alone is not evidence.
If the context gets long, suggest a fresh session: `/work` resumes from the files.

Set a ticket's `Status:` to `in-progress` when it starts and `done` only when its criteria are met and the checks pass.

Between tickets, continue without asking, unless the project's instructions ask for a stop after each ticket or say the
user is learning the language. Then stop, explain the new code with the `explain` skill, and wait.

Stop at any time if a ticket contradicts the plan or an ADR. Bring the conflict to the user rather than deciding it alone.

## 5. Finish

1. Run the project's full build, lint and tests.
2. Review the whole diff with the `code-review` skill and fix the real problems.
3. Check that the docs the project requires were updated.

**Gate 2: the commit.** Report what was built, the check results and anything left open, then ask whether to commit. On
yes, follow `commit-code`.
