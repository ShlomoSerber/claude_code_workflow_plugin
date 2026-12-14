# claude_code_workflow_plugin

Team working rules for [Claude Code](https://code.claude.com) in client projects. With it enabled, Claude follows the procedure on its own: it finds or creates the ticket, keeps its status and comments up to date while it works, opens a PR, runs the right reviewer with a security pass, and documents the task in a standard format.

## What it adds

| Component | What it does |
|---|---|
| `SessionStart` hook | Prints the rules at every session start, including after `/clear` and compaction. |
| `workflow:documentar-tarea` skill | Format for task descriptions, copies of external tickets, progress comments, blocks and closing comments, and when each status changes. |
| `workflow:escribir-pr` skill | PR or MR title and description: what, why, how to test, tests, pending. The project's own format or template wins. |
| `workflow:revisar-pr` skill | Local review of the branch diff against its base, always with a security pass (gitleaks over the commit range, the built-in `security-review`, and a checklist). Never posts to the PR. `revisar-pr seguridad` runs only the security pass, to add to another reviewer. |

### The rules

1. Every task has a documentador ticket. Copies of external tickets carry title, description and link, and follow the original's status.
2. Status and comments are updated as work happens, not at the end.
3. Every change goes through a PR or MR.
4. The project's reviewer runs before human review (`pr-circuit`, `mr-reviewer`, or `revisar-pr`), always with a security pass.
5. Every task has a spec or ADR, and a user manual (text and video, with the `creador-videos` skill) when the change is visible. Each project's `CLAUDE.md` says where they go.
6. No secrets anywhere. Never bypass the gitleaks hook.
7. The user logs time by hand; `/timetracker` gives the daily summary.

The project's own `CLAUDE.md` and skills win over these rules where they are more specific.

## Use it in a project

Enable it only in client projects. In a project you commit, add this to `.claude/settings.json`:

```json
{
  "extraKnownMarketplaces": {
    "workflow": {
      "source": { "source": "github", "repo": "ShlomoSerber/claude_code_workflow_plugin" }
    }
  },
  "enabledPlugins": { "workflow@workflow": true }
}
```

In a shared repo where you cannot commit settings, install it at local scope from the repo folder:

```bash
claude plugin marketplace add ShlomoSerber/claude_code_workflow_plugin
claude plugin install workflow@workflow --scope local
```

## Requirements

- The `documentador` MCP server.
- `gitleaks` on the `PATH`, for the security pass.

## License

MIT
