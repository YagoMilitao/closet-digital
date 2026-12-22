# Claude Code entrypoint

@AGENTS.md

Use the project skills under .claude/skills and the specialized subagents under .claude/agents.
Use `closet-orchestrator` for a ticket spanning multiple areas. Keep only one active ticket; do not let delegated workers change the same file. Reviewers are read-only.
Path rules in .claude/rules supply focused detail. Hooks are local safety checks, not a sandbox or approval substitute. Inspect them before trusting or enabling them.
