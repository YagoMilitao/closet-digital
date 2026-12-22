---
name: closet-backup
description: Implement or verify local backup export, migration, safe restoration and rollback.
---

# closet-backup

Read storage-media and sprint-12. Propose versioned manifest with file checksums, contained relative paths, format compatibility and restore preview. Export only by user action; stage restore, reject traversal/symlink escape, malformed, oversized, corrupt and unknown schema before replacing state. Test round-trip against synthetic store, interrupted restore and rollback. Confirm destructive restore explicitly, never upload backup or overwrite without authorization.

## Output
Return the ticket ID, scope, observations, assumptions, applicable rules, decisions, files, exact checks and observed results, limitations and next action in Brazilian Portuguese. Never expand scope without owner approval.
