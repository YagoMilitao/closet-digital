---
name: closet-review
description: Independently review a diff for acceptance, architecture, correctness, security, privacy and tests.
---

# closet-review

Read approved plan, ticket, diff, relevant rules and evidence. First pass spec coverage, second correctness, privacy, accessibility, concurrency, errors, migration, performance and tests. Prefer read-only independent reviewers. Findings: severity, file:line, reproducible reason, minimal fix; separate suggestions from blockers. Check no personal data or unapproved dependency/remote write. Verify actual tests or mark not run. Parent addresses and re-runs; no rubber stamp.

## Output
Return the ticket ID, scope, observations, assumptions, applicable rules, decisions, files, exact checks and observed results, limitations and next action in Brazilian Portuguese. Never expand scope without owner approval.
