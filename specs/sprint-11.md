# Sprint 11 — Apple Watch

Status: planned. Dates/capacity: owner to confirm. Acceptance criteria below are proposed, not approved or executed.

## CD-035 — Criar target watchOS e telas de consulta

Estimate: 3 SP / 4 h. Dependencies: CD-022, CD-015. Initial status: backlog.

### Acceptance (proposed)
After device/target validation, read-only today/favorites/item detail with synthetic data, empty state and accessible text.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.

## CD-036 — Implementar transporte WatchConnectivity

Estimate: 5 SP / 5 h. Dependencies: CD-035. Initial status: backlog.

### Acceptance (proposed)
Versioned bounded snapshots and thumbnails; mock transport test; handle reachability and stale/unsupported payloads; iPhone authoritative.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.

## CD-037 — Implementar cache e estados offline no Watch

Estimate: 3 SP / 4 h. Dependencies: CD-036. Initial status: backlog.

### Acceptance (proposed)
Atomic cache persists last good snapshot across restart, shows last sync and offline/stale state; invalid payload preserves cache.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.

## CD-038 — Validar instalação e sincronização no Watch

Estimate: 2 SP / 2 h. Dependencies: CD-037. Initial status: backlog.

### Acceptance (proposed)
Test supported simulator pairing and owner-authorized physical test when available; record signing/installation constraints, reconnect/offline evidence, not-run cases.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.
