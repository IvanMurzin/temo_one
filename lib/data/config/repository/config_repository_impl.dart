import "dart:convert";

import "package:flutter/services.dart";
import "package:injectable/injectable.dart";
import "package:shared_preferences/shared_preferences.dart";
import "package:temo_one/core/utils/failure.dart";
import "package:temo_one/core/utils/result.dart";
import "package:temo_one/domain/config/repository/config_repository.dart";
import "package:temo_one/domain/game/entity/game_config.dart";

@LazySingleton(as: ConfigRepository)
class ConfigRepositoryImpl implements ConfigRepository {
  static const String _cacheKey = "game_config_cache";
  static const String _assetPath = "assets/config/game_config.json";

  @override
  AsyncResult<GameConfig> load() async {
    // Try cached first (future: remote)
    final cached = await _loadCached();
    if (cached != null) {
      return Result.ok(cached);
    }

    // Fallback to bundled asset
    final bundledRes = await _loadBundled();
    return bundledRes.when(
      ok: (config) async {
        // Cache it for next time
        await _saveCache(config);
        return Result.ok(config);
      },
      err: (f) {
        // Always return a valid config: use defaults on error
        // Log the error but don't crash the app
        return Result.ok(GameConfig.defaults());
      },
    );
  }

  Future<GameConfig?> _loadCached() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonStr = prefs.getString(_cacheKey);
      if (jsonStr == null) return null;

      final json = jsonDecode(jsonStr) as Map<String, dynamic>;
      return GameConfig.fromJson(json);
    } catch (_) {
      // Invalid cache: ignore and fallback to bundled
      return null;
    }
  }

  Future<void> _saveCache(GameConfig config) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonStr = jsonEncode(config.toJson());
      await prefs.setString(_cacheKey, jsonStr);
    } catch (_) {
      // Cache save failure is non-fatal
    }
  }

  Future<Result<GameConfig>> _loadBundled() async {
    try {
      final jsonStr = await rootBundle.loadString(_assetPath);
      final json = jsonDecode(jsonStr) as Map<String, dynamic>;
      final config = GameConfig.fromJson(json);
      return Result.ok(config);
    } catch (e, st) {
      return Result.err(
        Failure.unexpected(message: "Failed to load bundled game config", cause: e, stackTrace: st),
      );
    }
  }
}
