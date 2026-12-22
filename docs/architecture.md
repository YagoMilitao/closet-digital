# Native architecture (proposed)

```text
SwiftUI View → @MainActor ViewModel → Use Case → Repository protocol
                                                   ↑
                                  SwiftData / FileManager / Vision adapters
```

Domain defines pure value models, errors, repository contracts and business invariants. Data implements mapping, storage and system adapters. Feature owns views and view models; dependency composition is in App. Shared contains transferable versioned Watch DTOs, not persistence objects. Core contains small reusable design, utilities and redacted logging. No module imports a higher layer; avoid splitting packages until boundaries justify it.

## Target layout (create incrementally)
```text
ClosetDigital/
  App/
  Core/DesignSystem/ Utilities/ Logging/
  Domain/Models/ Repositories/ UseCases/
  Data/Persistence/ Repositories/ Media/ ProductLookup/
  Features/Closet/ Outfits/ Seasons/ Events/ Receipts/ Wishlist/ Gallery/ Settings/
  Shared/WatchDTOs/
ClosetWatch/
ClosetTests/
ClosetUITests/
```

Suggested minimum iOS 17 and watchOS 10, subject to CD-001. Prefer SwiftData for metadata and sandbox media files. Discover scheme, project/workspace and simulator with Xcode commands before constructing a test command. Do not assume a Swift Package exists.

## Proposed entities
| Entity | Responsibility |
|---|---|
| Garment | ID, descriptive properties, colors, category, statuses owned/wishlist/archived |
| MediaAsset | Relative original/thumbnail references, owner and photo angle |
| Outfit / OutfitItem | Saved set of garment references, roles/positions and favorite flag |
| Season / EventContext / PalettePreference | Editable context, climate/formality and preferred colors |
| ReceiptDraft | Candidate items, extraction provenance, review status |
| WatchSnapshot | Schema version, revision, timestamp, transferable item thumbnails |
| BackupManifest | Format version, inventory paths, checksums and metadata |

These are responsibilities, not finalized Swift signatures. For schema changes determine migration and relationship-delete semantics before editing. Use stable IDs; transactions and a staged file strategy should prevent orphaned files. Reject path traversal and invalid manifests. Write atomic snapshots to cache, retain last good version on malformed or stale input.

## Decisions
- ADR-001: local-first MVVM + use cases + ports/adapters, proposed in PDF.
- ADR-002: free infrastructure, no remote service by default.
- New decisions: create `docs/adr/ADR-###-slug.md` from template, record alternatives and owner approval. No speculative dependencies.
