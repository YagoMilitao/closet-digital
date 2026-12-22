# AI operating manual

## Separation of responsibilities
| Layer | Purpose | Location |
|---|---|---|
| Constitution | Persistent project constraints | AGENTS.md; CLAUDE.md imports it |
| Rules | Context-specific engineering limits | docs/rules/ and Claude scoped loaders |
| Skills | Repeatable action or workflow | .agents/skills and .claude/skills |
| Agents / subagents | Specialists with separate scopes | .claude/agents and .codex/agents |
| Hooks | Deterministic local checks | .claude/settings.json, scripts/hooks/ |
| Contracts | Product, specs, tickets and acceptance evidence | docs/, specs/ |
| Reflection | Review defects, update procedures with approval | docs/templates/retro.md |

Codex skills are canonical in .agents/skills; Claude mirrors generated verbatim. Run `python3 scripts/sync_skills.py` after edits. Codex specialist definitions use project TOML; support depends on installed Codex version. If not discovered, follow role instructions from Claude Markdown via the parent. No plugin, network, persistent MCP or custom agent install is necessary. The main session is the orchestrator by default.

## Workflow and routing
```mermaid
flowchart TD
  A[Confirm ticket and dependencies] --> B[Plan and clarify]
  B --> C{Owner approves plan?}
  C -->|No| B
  C -->|Yes| D[One implementation owner: tests first]
  D --> E[Independent review: spec then quality]
  E -->|Findings| D
  E -->|Pass or report blocker| F[Evidence and handoff]
  F --> G[Owner decides commit and Notion update]
```

| Ticket concern | Specialist | Skill |
|---|---|---|
| Any task / planning | closet-orchestrator, product-planner | closet-plan-ticket |
| Xcode and Swift learning | swift-mentor | closet-xcode-bootstrap |
| Domain, layering, models | architect | closet-domain |
| SwiftUI, accessibility, design | ios-ui | closet-swiftui |
| SwiftData and restore | persistence | closet-persistence, closet-backup |
| Photos, PDF and Vision | media-vision | closet-media, closet-receipts |
| Outfit rules, contexts, wishlist | outfit-engine | closet-outfits |
| Product matching | catalog-research | closet-catalog |
| Gallery/3D | media-vision | closet-gallery |
| Watch | watch-engineer | closet-watch |
| Tests and root cause | qa-reviewer | closet-tdd, closet-debug |
| Read-only acceptance/security | qa-reviewer, privacy-reviewer | closet-review |
| Close sprint | product-planner | closet-retro |

## Delegation contract
Parent provides ticket ID, acceptance criteria, relevant paths, dependencies, allowed write files and forbidden actions. Read-only workers may run safe inspections and tests (report exact commands and restrictions), but do not edit. A writing worker owns explicitly designated files. Parent verifies each result against actual diff and tests. Parallelism only for independent, non-overlapping read-only research or isolated work; never parallel WIP tickets.

Every worker returns: Summary; Findings with file/line or source; decisions and assumptions; changed files (if any); tests executed and result; blockers; handoff. Parent must not treat summary as verified evidence.

## Activation
Claude Code: launch from repository root, inspect tool approvals and /hooks, call /closet-plan-ticket CD-001 or ask naturally. Custom agents are discovered from .claude/agents. Codex: open root and invoke $closet-plan-ticket; project agents depend on client version. If a skill isn't loaded, ask the assistant to read its SKILL.md. No proprietary model names pinned. Codex read-only is a role instruction, not an independent sandbox: specialists inherit the parent permission mode. Use read-only parent sessions for independent reviews when enforced isolation is needed. Claude orchestrator can delegate via Agent; other Claude roles cannot spawn workers. Do not turn off permission checks.

## Hooks and automation
The committed Claude hook is a **best-effort guard**, not exhaustive command enforcement: denies clear destructive shell commands and obvious sensitive destinations in Edit/Write, fails closed on malformed JSON. PostToolUse is advisory, checks only config edits via harness validator; no auto-format or expensive build. A separate manual-dispatch GitHub Actions workflow validates harness files; check your included quota before running it. Local validation is free. No auto-commit, push, upload, network, paid MCP or Notion writes. Use GitHub/Notion connectors only when authorized, read-before-write, never pass personal media/receipts. On a fresh clone review scripts before enabling workspace trust. Python 3 required; validator needs 3.11+.

## Verification limits
Linux or cloud environments cannot run Xcode. Report "not run" and ask for actual macOS simulator output. Before CD-003 no Xcode project exists. Check current Xcode SDK and simulator and signing constraints. Treat every acceptance criterion as unverified until evidence exists.

## Example
"Read AGENTS.md, specs/sprint-01.md and CD-001. Use closet-plan-ticket. Explain in Portuguese, propose read-only commands and stop before editing. Do not mark any ticket complete."
