# claude-config

My Claude Code rules, skills and workflow for every project.

## Install

```bash
git clone https://github.com/avexior/my-claude-config.git ~/claude-config
~/claude-config/install.sh
```

Run it once per machine, and again after adding or removing a skill. Everything is linked, so edits to existing files
and `git pull` need no reinstall. The exception is `permissions.json`: it is merged into
`~/.claude/settings.json`, so a rule deleted here must be deleted there by hand.

| Here | Goes to |
|---|---|
| `CLAUDE.md` | imported by `~/.claude/CLAUDE.md` |
| `skills/` | linked into `~/.claude/skills/` |
| `permissions.json` | merged into `~/.claude/settings.json` |

## Use

1. `/init-project`, once per repo: writes `CLAUDE.md` and `docs/agents/`.
2. `/work <task>` for everything after that. It sizes the task, runs the stages and stops for the plan and the commit.

```
small    build → finish
medium   grill-with-docs → build → finish
large    grill-with-docs → to-spec → to-tickets → build each ticket → finish
```

Progress is kept in `.scratch/<feature>/`, so `/work` can resume in another session.

| Started by me only | Also picked up by Claude |
|---|---|
| `work`, `init-project`, `grill-with-docs`, `grill-me`, `to-spec`, `to-tickets`, `implement`, `handoff`, `improve-codebase-architecture` | `commit-code`, `explain`, `tdd`, `grilling`, `domain-modeling`, `codebase-design`, `research`, `wizard`, `writing-for-agents` |

## Rules for changing this repo

- A personal skill beats a project skill with the same name. Keep a skill in one place.
- Add a skill when the same work has come up three times.
- No secrets and no project-specific facts here.

## Credits

Most skills come from [mattpocock/skills](https://github.com/mattpocock/skills) ([MIT](skills/LICENSE-mattpocock)), copied 2026-12-03 and changed here:
`implement` does not commit, and setup moved into `init-project`. `work`, `init-project`, `explain` and `commit-code` are my own;
`init-project` uses upstream templates.
