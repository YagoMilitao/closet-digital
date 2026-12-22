# Sprint 07 — Recibos e OCR

Status: planned. Dates/capacity: owner to confirm. Acceptance criteria below are proposed, not approved or executed.

## CD-023 — Importar recibos por foto, PDF e scanner opcional

Estimate: 3 SP / 3 h. Dependencies: CD-022. Initial status: backlog.

### Acceptance (proposed)
Accept image/PDF, scanner only if supported; cancellation, malformed data and permission failure handled locally; synthetic fixtures.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.

## CD-024 — Extrair texto local com Vision e PDFKit

Estimate: 5 SP / 5 h. Dependencies: CD-023. Initial status: backlog.

### Acceptance (proposed)
Extract synthetic text/image/PDF, language/empty/error cases; preserve confidence/source where possible; no network or payment logging.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.

## CD-025 — Parsear itens e criar revisão de rascunho

Estimate: 3 SP / 4 h. Dependencies: CD-024. Initial status: backlog.

### Acceptance (proposed)
Parse candidate description/SKU/brand where available; uncertain fields remain editable; explicit confirmation before garment creation; no unnecessary payment data.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.
