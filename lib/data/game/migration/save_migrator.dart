import "package:injectable/injectable.dart";
import "package:temo_one/data/game/dto/game_config_dto.dart";
import "package:temo_one/data/game/dto/save_game_dto.dart";

/// Migrates save data from any version to the latest version.
/// Each migration step is pure and deterministic.
@lazySingleton
class SaveMigrator {
  /// Current/latest schema version.
  static const int latestVersion = 1;

  /// Migrates raw JSON to latest SaveGameDto.
  /// Returns null if migration is impossible (corrupt data).
  SaveGameDto? migrate(dynamic rawJson) {
    if (rawJson == null || rawJson is! Map<String, dynamic>) {
      return null;
    }

    final version = rawJson["schemaVersion"] as int?;
    if (version == null) {
      return null;
    }

    // Route to appropriate migration path
    switch (version) {
      case 1:
        return _migrateFromV1(rawJson);
      default:
        // Unknown future version - cannot migrate forward
        return null;
    }
  }

  /// v1 -> v1 (no-op, but validates structure).
  /// If configSnapshot is missing, injects defaults to ensure non-null.
  /// If configSnapshot.actions is missing, injects actions defaults.
  SaveGameDto? _migrateFromV1(Map<String, dynamic> json) {
    try {
      // Validate required fields exist
      if (json["pet"] == null || json["lastSeenUtc"] == null) {
        return null;
      }

      // If configSnapshot is missing, inject defaults
      if (json["configSnapshot"] == null) {
        json["configSnapshot"] = GameConfigDto.defaults().toJson();
      } else {
        // If configSnapshot exists but actions is missing, inject actions defaults
        final configSnapshot = json["configSnapshot"] as Map<String, dynamic>;
        if (configSnapshot["actions"] == null) {
          final defaults = GameConfigDto.defaults();
          configSnapshot["actions"] = defaults.actions.toJson();
        }
      }

      // Parse as v1 structure (current format)
      return SaveGameDto.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  // Future migration methods will be added here:
  // SaveGameDto? _migrateFromV2(Map<String, dynamic> json) { ... }
  // SaveGameDto? _migrateFromV3(Map<String, dynamic> json) { ... }
}
