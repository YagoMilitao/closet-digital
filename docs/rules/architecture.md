# Architecture

Domain is independent of SwiftUI, SwiftData, Vision and WatchConnectivity. Define pure use cases and protocol contracts from confirmed requirements; adapters map storage to domain. Inject dependencies at composition; avoid global singletons. No new package/module/service without ADR. Use stable IDs and explicit errors. Inspect existing API before changing a contract; test mapping and invariants. Do not construct the entire proposed folder tree up front.
