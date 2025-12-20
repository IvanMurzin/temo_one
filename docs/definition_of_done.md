# Definition of Done (DoD)

Every PR must satisfy:

## Quality gates (required)
Run locally:
- dart format --set-exit-if-changed .
- flutter analyze
- flutter test

If models with codegen changed:
- dart run build_runner build --delete-conflicting-outputs

## Scope discipline (required)
- Only task-scoped files changed.
- No drive-by refactors.
- No new dependencies unless explicitly approved.

## Tests (required for non-trivial logic)
- Pure logic changes must include unit tests (reducers/services/migrators/time progression).
- Visual regression changes should include at least a minimal golden test when applicable.

## PR output format (required)
Include:
1) Summary (what/why)
2) Files changed
3) How to verify (exact commands)
4) Notes about determinism/save/schema impact (if relevant)
