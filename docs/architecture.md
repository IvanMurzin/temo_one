# Architecture (temo_one)

## Goals
- MVP-friendly: fast iteration without architectural chaos.
- Deterministic pet: same seed -> same DNA -> same visuals.
- Offline-first: local save is the source of truth.
- Safe evolution: save schema versioning + migrations.

## Current structure
- lib/core: cross-cutting utilities (DI, storage wrappers, time/clock, seeded RNG, Result).
- lib/domain: pure domain entities + use cases + services (no Flutter, no plugins).
- lib/data: DTOs + data sources + repository implementations + mappers (IO lives here).
- lib/presentation: UI + Cubits/BLoCs + rendering pipeline.

## Target direction (incremental, not big-bang)
Introduce a "Game Aggregate" as the single source of truth:
- GameState = { Pet, Wallet, Inventory, ConfigSnapshot, lastSeenUtc, ... }
- GameCubit loads GameState and applies time progression on resume/open.
- All game interactions are actions routed through Cubit/use cases.

## Layer rules
### domain/
- Pure Dart only.
- No DateTime.now() in domain logic (use Clock).
- No Random() without seeded abstraction.
- No direct storage references.

### data/
- Implements repositories defined in domain.
- Owns DTO schema and migrations.
- Owns serialization/deserialization and mapping.

### presentation/
- Widgets are dumb: no business logic, no direct mutations.
- Cubits coordinate use cases and state transitions.
- Rendering is isolated and optimized (RepaintBoundary, painter repaint signals).

## Feature-first rule (for NEW code)
When adding new features (game, store, ads, minigames), prefer:
- lib/features/<feature>/{domain,data,presentation}

Avoid reorganizing existing folders unless a task explicitly asks for it.

## Common anti-patterns to avoid
- Logic inside Widgets / build()
- Mutating Pet/Wallet directly from UI
- Mixing debug panels into production UI without gating
- Adding magic numbers in code instead of config
- Breaking save compatibility without migration
