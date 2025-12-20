# Save schema & migrations

## Principles
- Saves must be forward-evolvable.
- All saves contain `schemaVersion` at the root.
- Changing any persisted field shape/name/type requires a migration step.

## Save root (conceptual)
SaveGameDto should include:
- schemaVersion: int
- pet: PetDto
- wallet: WalletDto
- inventory: InventoryDto
- configSnapshot: GameConfigDto (optional but recommended)
- lastSeenUtc: ISO string (UTC)

## Migration rules
- SaveMigrator reads raw JSON and produces the latest SaveGameDto.
- Migrations are incremental: v1 -> v2 -> v3 ...
- Each migration is:
  - deterministic
  - pure (no IO)
  - covered by tests for at least 1-2 key paths

## Fallback policy (when migration is impossible)
Allowed only if explicitly documented in code and in PR summary:
- If save is corrupt/unparseable: create a new save using EnsurePetExistsUseCase.
- If save is from unknown future version: do NOT overwrite it silently; surface a safe error path.

## Review checklist for save changes
- schemaVersion bumped?
- migration added?
- repository read() uses migrator?
- tests exist for migration?
- release notes / PR summary mentions compatibility impact?
