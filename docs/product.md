# Product baseline

Source: Closet-Digital-Plano-Completo.pdf, 21 December 2026, pages 1–11. This is a faithful product summary; detailed acceptance criteria are proposed in sprint specs and must be confirmed before implementation.

## Goals
Personal local-first iOS application; zero monthly infrastructure cost. Catalog owned, desired and archived garments; manual wardrobe and outfit editor; deterministic garment/context recommendations; receipt drafts, public product lookup with manual fallback, multi-angle galleries, read-only Watch snapshots and manual backup.

## Screens
iPhone tabs: Closet | Looks | Seasons | Events | More (wishlist, receipts/imports, gallery, settings). Watch: today's look, favorites, items, cached thumbnails and last sync date. Loading, empty, failure and accessibility states are required.

## Scope and acceptance
- Garments: name, brand, model, reported size, category, colors, season/occasion, tags, optional SKU/EAN, source and status. Categories cover shirts/T-shirts, pants, shorts, one-piece, outerwear, shoes and optional accessories including hats, glasses, jewelry and watch straps.
- Media: import/capture photos, optional background removal preserving originals; sandbox paths and thumbnails; zoom and explicit deletion.
- Outfits: manually combine, edit, save and favorite; top + bottom or one-piece, suitable shoes and optional layers/accessories. Respect availability and avoid duplicate garment IDs. Preferences are user-selected palettes, garment colors, context, season and formality; no evaluation of a person's physical traits.
- Receipts: local OCR/PDF extraction, draft candidates, manual confirmation of variant, size and source before saving; minimize payment data.
- Product lookup: user-supplied public authorized URL or manual candidate selection; never promise universal lookup; no bypass/automated scraping against access restrictions. No personal receipts sent externally.
- Wishlist: isolated status and explicit simulation, promote without cloning; exclude desired garments from regular recommendations.
- Gallery: actual front/back/side/detail photos with zoom; sequence is not a true 3D reconstruction. RealityKit experiment only for static items with compatible devices. Do not predict fit.
- Watch: read-only offline companion, versioned snapshots; iPhone source of truth.
- Backup: local export/restore, manifest verification, confirmation, rollback and demonstrated restore before reliance.

## Non-goals
Backend, authentication service, paid API, monetization, universal catalog scraping, AI inference on personal photos, automated body evaluation, real-time weather dependency, App Store/TestFlight release. Core ML/3D remain optional experiments.

## Pending owner decisions
Actual device/OS/Xcode, bundle identifier, weekly capacity, visual references, exact deletion/backup retention and schema choices. No dates or completed work inferred. Notion remains live status authority.
