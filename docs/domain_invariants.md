# Domain invariants (hard rules)

## Determinism
- Pet creation must be deterministic: (seed) -> (Pet DNA) -> (render output).
- Any randomness used for pet generation must come from a seeded RNG abstraction.
- Do not introduce any non-deterministic inputs into generation (device info, time, locale, etc).

## Time
- Persisted timestamps are UTC.
- Domain logic must not call DateTime.now().
- Time progression is applied via a service that receives (state, nowUtc) and returns a new state.
- Use Clock abstraction to make time testable.

## Stats & clamping
- Pet stats are clamped to [0..100].
- Computed flags must be derived from state (no additional hidden flags in UI).
- Avoid floating drift where possible; define rounding rules if using doubles.

## Save compatibility
- Save model includes schemaVersion.
- Any persisted structure change requires an explicit migration.
- If a legacy save cannot be migrated safely, fallback must be explicit (documented strategy).

## Error strategy
- Use Result<T> across boundaries.
- No exceptions crossing domain/data/presentation boundaries.

## Debug isolation
- Debug tools must not affect domain state persistence unless explicitly intended.
- Debug UI must be gated (kDebugMode) and separated from production widgets.
