---
name: init-project
description: Set up a new or existing repo with a CLAUDE.md and the docs the workflow skills rely on.
disable-model-invocation: true
---

# Init project

Give a repo the files the other skills rely on.

## 1. Explore

Read what exists: `CLAUDE.md`, `AGENTS.md`, `README`, `GLOSSARY.md` (or the older `CONTEXT.md`), `docs/`, `.scratch/`, the
package manifest, CI files, `git remote -v`, the folder layout, and a few representative modules. Note a sibling worker
or frontend repo.

## 2. Ask

Ask only what the repo cannot tell you, in one round of at most four questions. Usually: what the product is for, whether
tests are expected, rules that are not visible in the code, and where tickets live (default: local files in `.scratch/`).

## 3. Propose

List each file you will create, change or move, and show the draft `CLAUDE.md`. Wait for approval.

## 4. Write

- **`CLAUDE.md`**, under 100 lines, with the sections that apply: Status, Stack, Rules, Docs, Commands, Agent skills. Put
  in only what Claude could not infer from the code. Leave out personal rules such as chat language; they are global. If
  one already exists, edit it without losing a rule.
- **An oversized old file** (over about 150 lines): keep the rules in `CLAUDE.md` and move the reference material to
  `docs/ai/architecture.md` with a link.
- **`docs/agents/issue-tracker.md`** from [issue-tracker-local.md](issue-tracker-local.md) or
  [issue-tracker-github.md](issue-tracker-github.md), and **`docs/agents/domain.md`** from [domain.md](domain.md).
- **`.gitignore`**: make sure `.env` files are ignored and `.env.example` is not.

Do not create an empty `GLOSSARY.md`, `docs/adr/` or module docs. `domain-modeling` and the module work create them when
there is something to write.

The `## Agent skills` section in `CLAUDE.md`:

```markdown
## Agent skills

- Tickets and specs: [where they live]. See `docs/agents/issue-tracker.md`.
- Glossary and ADRs: see `docs/agents/domain.md`.
```

## 5. Check

Run each command listed in `CLAUDE.md` that is safe to run (build, lint, test) and correct the ones that fail because the
command is wrong. Report what you wrote, what you moved and what you could not verify. Do not commit.
