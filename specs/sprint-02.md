# Sprint 02 — Domínio e CRUD do closet

Status: planned. Dates/capacity: owner to confirm. Acceptance criteria below are proposed, not approved or executed.

## CD-005 — Definir domínio, categorias e validações

Estimate: 3 SP / 3 h. Dependencies: CD-004. Initial status: backlog.

### Acceptance (proposed)
Pure domain types support categories and status; invalid required fields rejected; optional SKU/EAN and descriptive size; unit tests for invariants.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.

## CD-006 — Implementar repositório SwiftData e mapeamento

Estimate: 3 SP / 4 h. Dependencies: CD-005. Initial status: backlog.

### Acceptance (proposed)
Repository contract tested with fake/in-memory store; round-trip identity and fields, error propagation, archive and delete semantics validated.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.

## CD-007 — Construir formulário de peça e edição

Estimate: 3 SP / 4 h. Dependencies: CD-006. Initial status: backlog.

### Acceptance (proposed)
Create/edit synthetic item, validate required fields and display errors; cancel leaves data unchanged; accessible controls.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.

## CD-008 — Construir closet, filtros e detalhe básico

Estimate: 3 SP / 3 h. Dependencies: CD-007. Initial status: backlog.

### Acceptance (proposed)
Owned listing, search/filter, detail, archive/delete confirmation and empty/error states work offline.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.
