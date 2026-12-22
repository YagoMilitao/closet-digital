# Storage Media

Store metadata in SwiftData; photos in sandbox with relative paths and generated bounded thumbnails. Keep originals for optional derived transforms. Define relationship deletion behavior; confirm destructive user actions. Stage writes and reconcile partial failures/orphans; backup/restore validation includes schema version, checksums, path containment and rollback. Never log content or identifiers from real receipts, photos or backups. Migrations require tests against prior synthetic fixtures.
