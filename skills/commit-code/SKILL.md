---
name: commit-code
description: Create a git commit in the conventional commit format. Use only when the user asks for a commit.
argument-hint: "optional message or guidance"
---

1. Run the project's formatter if it has one (`npm run format`, `gofmt -w` on the changed Go files).
2. Run `git status` and look at the untracked files. If one looks like a secret or a build output, stop and tell the user.
3. Run `git add .`, then review `git diff --staged`.
4. Commit in this format:
   - `feat(scope):` new feature
   - `fix(scope):` bug fix
   - `refactor(scope):` no behaviour change
   - `chore(scope):` config, deps, tooling
   - `docs(scope):` documentation only
   - `test(scope):` tests

Rules:

- The scope is the module name (health, auth, user).
- English, lowercase, imperative mood (`add`, not `added`).
- If the user gave a message or guidance, use it.
- Never use `--no-verify`.
- Never add a `Co-Authored-By` trailer or other AI attribution, even if a default instruction says to.
- Do not push unless the user asked for that too.
