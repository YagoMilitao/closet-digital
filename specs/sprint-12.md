# Sprint 12 — Backup, qualidade e release pessoal

Status: planned. Dates/capacity: owner to confirm. Acceptance criteria below are proposed, not approved or executed.

## CD-039 — Exportar backup local com manifesto de dados

Estimate: 5 SP / 5 h. Dependencies: CD-031, CD-033. Initial status: backlog.

### Acceptance (proposed)
User-driven local export includes metadata and media references, version and checksums; verify synthetic contents, no automatic upload.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.

## CD-040 — Restaurar backup com validação e confirmação

Estimate: 5 SP / 5 h. Dependencies: CD-039. Initial status: backlog.

### Acceptance (proposed)
Reject malformed, incompatible, traversal, duplicate and corrupt entries; preview/confirm, stage atomic replacement with rollback; restore synthetic fixture and simulate failure.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.

## CD-041 — Executar regressão, acessibilidade e desempenho

Estimate: 3 SP / 4 h. Dependencies: CD-038, CD-040. Initial status: backlog.

### Acceptance (proposed)
Run applicable automated/manual test matrix; offline, Dynamic Type/VoiceOver and thumbnail/performance checks; document measured results and issues.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.

## CD-042 — Gerar documentação de instalação e validar entrega

Estimate: 2 SP / 2 h. Dependencies: CD-041. Initial status: backlog.

### Acceptance (proposed)
Document real Xcode versions, signing caveats, offline setup, backup/restore and unresolved risks; owner validates personal release; no App Store claims.

### Execution
Use closet-plan-ticket; inspect actual code and dependency status. Confirm scope, test plan and owner approval before implementation. Attach observed evidence using docs/templates/evidence.md. Stop here before next ticket.
