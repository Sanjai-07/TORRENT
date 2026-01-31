# radiant (Project Event Horizon)

A reference-grade, next-generation BitTorrent client designed for correctness, security, and performance.

## Architecture
See `docs/architecture.md` (to be created) or the Implementation Plan.

## Module Structure
- `crates/radiant-core`: The central orchestrator.
- `crates/radiant-net`: Network stack (TCP/uTP/Encryption).
- `crates/radiant-proto`: BitTorrent wire protocol state machines (v1/v2).
- `crates/radiant-dht`: Distributed Hash Table implementation.
- `apps/desktop`: The Tauri + Svelte frontend application.

## Build
1. Install Rust (latest stable).
2. Install Node.js (LTS).
3. `cargo build`
