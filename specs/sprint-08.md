# Sprint 08 — Pesquisa de catálogo sem API paga

Status: planned. Dates/capacity: owner to confirm. Acceptance criteria below are proposed, not approved or executed.

## CD-026 — Investigar busca por SKU, EAN, marca e modelo

Estimate: 3 SP / 3 h. Dependencies: CD-025. Initial status: backlog.

### Acceptance (proposed)
Research public authorized catalog options and constraints using synthetic search terms; document gaps, cost and legal/access limits; manual fallback.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.

## CD-027 — Implementar importação por URL de produto

Estimate: 5 SP / 5 h. Dependencies: CD-026. Initial status: backlog.

### Acceptance (proposed)
User-approved public HTTPS URL; validate host/redirects and response limits; parse available metadata as untrusted; missing/blocked metadata offers manual entry.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.

## CD-028 — Confirmar correspondência e deduplicar peças

Estimate: 3 SP / 3 h. Dependencies: CD-027. Initial status: backlog.

### Acceptance (proposed)
Show source, candidate, variant and size; explicit confirmation; detect exact/possible duplicate with manual decision; no automatic imports.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.
