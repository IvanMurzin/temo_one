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
      // Migrate old shop format (accessoryPrices) to new format (items)
      final migratedJson = _migrateShopConfig(json);
      return GameConfig.fromJson(migratedJson);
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
      // Migrate old shop format (accessoryPrices) to new format (items)
      final migratedJson = _migrateShopConfig(json);
      final config = GameConfig.fromJson(migratedJson);
      return Result.ok(config);
    } catch (e, st) {
      return Result.err(
        Failure.unexpected(message: "Failed to load bundled game config", cause: e, stackTrace: st),
      );
    }
  }

  Map<String, dynamic> _migrateShopConfig(Map<String, dynamic> json) {
    if (!json.containsKey("shop")) return json;
    final shop = json["shop"] as Map<String, dynamic>;
    // If already has items, no migration needed
    if (shop.containsKey("items") && shop["items"] is List) {
      return json;
    }
    // Migrate from accessoryPrices to items
    final prices = shop["accessoryPrices"] as Map<String, dynamic>? ?? {};
    final items = <Map<String, dynamic>>[];
    // Map legacy keys to known accessory IDs
    if (prices.containsKey("bow")) {
      items.add({
        "id": "bow.cute",
        "title": "Cute Bow",
        "priceSoft": prices["bow"],
        "slot": "head",
        "accessoryKey": "bow.cute",
      });
    }
    if (prices.containsKey("glasses")) {
      items.add({
        "id": "glasses.round",
        "title": "Round Glasses",
        "priceSoft": prices["glasses"],
        "slot": "face",
        "accessoryKey": "glasses.round",
      });
    }
    if (prices.containsKey("wristbands")) {
      items.add({
        "id": "paws.wristbands",
        "title": "Wristbands",
        "priceSoft": prices["wristbands"],
        "slot": "paws",
        "accessoryKey": "paws.wristbands",
      });
    }
    final migratedShop = <String, dynamic>{"items": items};
    final migratedJson = Map<String, dynamic>.from(json);
    migratedJson["shop"] = migratedShop;
    return migratedJson;
  }
}
