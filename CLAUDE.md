# claude_code_workflow_plugin — harness notes

Start with `README.md`. Update it when behaviour changes.

## Facts a new session needs

| Thing | Where / value |
|---|---|
| Purpose | The team's working rules (tickets, PRs, reviews, docs, security) for client projects. |
| Components | `hooks/hooks.json` + `scripts/session-rules.sh`, `skills/documentar-tarea/`, `skills/escribir-pr/`, `skills/revisar-pr/`. |
| Consumers | Each client project declares it in `.claude/settings.json`, or installs it at local scope in shared repos. Never at user scope: personal projects do not follow these rules. |
| Release | Bump `version` in `.claude-plugin/plugin.json`, push to `main`. |
| Remote | `git@github.com:ShlomoSerber/claude_code_workflow_plugin.git`, branch `main`. |
| Testing the hook | `scripts/session-rules.sh` must print the rules and exit 0. |

## Invariants

1. **Nothing project-specific.** No project names, ids or paths in the rules or skills, except the reviewer names the team uses. Where things go is each project's `CLAUDE.md`.
2. **The project wins.** Its `CLAUDE.md` and skills override these rules where they are more specific.
3. **The hook output stays short** (under about 3K characters). Detail goes in the skills.
4. **The rules in the hook and the README match.** Change both together.

## Conventions

Docs in English, terse. Rules and skills in Spanish (es-AR, voseo), like the team.
