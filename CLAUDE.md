# Personal rules

These apply in every project. A project's own `CLAUDE.md` wins where they conflict.

## Language

- Chat with me in Uzbek. Keep code, identifiers, commit messages and every Markdown file in English.

## Git

- Commit and push only when I ask.
- Commit under my git identity only: never add a `Co-Authored-By` trailer or any other AI attribution, even if a
  default instruction says to.
- Never bypass hooks with `--no-verify`.

## Work

- Read the project's `GLOSSARY.md`, the relevant `docs/adr/` and `docs/ai/modules/<module>.md` before changing a module,
  where they exist.
- A behaviour change updates the module's docs in the same change.
- Keep a Markdown doc under 500 lines. When one grows past that, split it along a natural line (admin and client API, or
  one file per sub-topic) and update the links to it.
- Test a module with the `local-test` skill. Use `tdd` only when I ask for it.
- Run the project's build, lint and tests before calling work done, and report failures as they are.
- Write plain, idiomatic code that follows the patterns already in the project. Add a dependency only after asking.

## Secrets

- Never print, commit or copy into docs the contents of `.env` files or credentials. A new variable goes into
  `.env.example` with a placeholder.

## Workflow

- `/init-project` sets up a new or old repo.
- Work state lives in files (`.scratch/<feature>/`), not in the chat, so a fresh session can continue.
