# Sprint 06 — Motor de recomendações local

Status: planned. Dates/capacity: owner to confirm. Acceptance criteria below are proposed, not approved or executed.

## CD-019 — Implementar regras compatíveis de composição

Estimate: 5 SP / 5 h. Dependencies: CD-016, CD-017, CD-018. Initial status: backlog.

### Acceptance (proposed)
Deterministic pure composition for separates/one-piece, shoes and optional layers/accessories; no duplicates or unavailable pieces; test sparse closet.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.

## CD-020 — Pontuar combinações das peças e contexto

Estimate: 3 SP / 4 h. Dependencies: CD-019. Initial status: backlog.

### Acceptance (proposed)
Document explainable garment/context score and stable tie-break; bounded candidates; tests show season/formality/palette differences; no body scoring.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.

## CD-021 — Integrar sugestões, troca de itens e favoritos

Estimate: 3 SP / 4 h. Dependencies: CD-020. Initial status: backlog.

### Acceptance (proposed)
Offline results with explanations, replace/remove items, save/favorite; empty and insufficient wardrobe states; UI test where practical.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.

## CD-022 — Validar e instalar MVP no simulador

Estimate: 2 SP / 2 h. Dependencies: CD-021, CD-011. Initial status: backlog.

### Acceptance (proposed)
Execute end-to-end offline catalog/photo/editor/recommendation flow; record Xcode simulator and test results; report failures and untested physical install.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.
