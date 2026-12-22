---
name: closet-receipts
description: Implement receipt draft import, OCR, PDF extraction and review on-device.
---

# closet-receipts

Read privacy-catalog and sprint-07. Use Vision/PDFKit; detect text PDF vs image, handle extraction failure and uncertainty. Create synthetic receipt fixtures, minimize payment info and avoid full text logs. Parse candidates with confidence/provenance and editable fields; explicit variant/size confirmation before saving. No network in OCR flow. Test empty/malformed/ambiguous/dedup cases and manual entry fallback.

## Output
Return the ticket ID, scope, observations, assumptions, applicable rules, decisions, files, exact checks and observed results, limitations and next action in Brazilian Portuguese. Never expand scope without owner approval.
