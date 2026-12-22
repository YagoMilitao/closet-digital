# Tests

Write behavioral tests before production changes where practical. Use in-memory stores and temporary directories; deterministic clocks/IDs/fixtures. Cover happy path, edge cases, malformed data, offline behavior and regressions. Prefer Swift Testing for supported unit tests and XCTest for UI and target/platform requirements. Discover scheme and simulator rather than inventing them. Report exact command, observed status, and not-run reasons. No skip/suppress or fabricated passes.
