import "package:injectable/injectable.dart";
import "package:temo_one/data/game/dto/game_config_dto.dart";
import "package:temo_one/data/game/dto/inventory_dto.dart";
import "package:temo_one/data/game/dto/save_game_dto.dart";
import "package:temo_one/data/game/dto/wallet_dto.dart";
import "package:temo_one/data/game/migration/save_migrator.dart";
import "package:temo_one/data/pet/mapper/pet_mapper.dart";
import "package:temo_one/domain/game/entity/game_config.dart";
import "package:temo_one/domain/game/entity/game_state.dart";
import "package:temo_one/domain/game/entity/inventory.dart";
import "package:temo_one/domain/game/entity/wallet.dart";

@lazySingleton
class GameMapper {
  final PetMapper _petMapper;

  GameMapper(this._petMapper);

  /// Converts SaveGameDto (persisted format) to domain GameState.
  /// configSnapshot is always present (required in SaveGameDto, injected by migrator if missing).
  GameState toDomain(SaveGameDto dto) {
    return GameState(
      pet: _petMapper.toDomain(dto.pet),
      wallet: Wallet(softCurrency: dto.wallet.softCurrency),
      inventory: Inventory(items: dto.inventory.items),
      configSnapshot: _configDtoToDomain(dto.configSnapshot),
      lastSeenUtc: DateTime.parse(dto.lastSeenUtc).toUtc(),
      isDebugPreviewEnabled: false, // Not persisted in save
    );
  }

  /// Converts domain GameState to SaveGameDto (persisted format).
  /// configSnapshot is always present (required in GameState).
  SaveGameDto toSaveDto(GameState state) {
    return SaveGameDto(
      schemaVersion: SaveMigrator.latestVersion,
      pet: _petMapper.toDto(state.pet),
      wallet: WalletDto(softCurrency: state.wallet.softCurrency),
      inventory: InventoryDto(items: state.inventory.items),
      lastSeenUtc: state.lastSeenUtc.toUtc().toIso8601String(),
      configSnapshot: _configDomainToDto(state.configSnapshot),
    );
  }

  GameConfig _configDtoToDomain(GameConfigDto dto) {
    return GameConfig(
      decay: DecayConfig(
        hungerPerHour: dto.decay.hungerPerHour,
        dirtinessPerHour: dto.decay.dirtinessPerHour,
        sleepinessPerHour: dto.decay.sleepinessPerHour,
        happinessPerHour: dto.decay.happinessPerHour,
        energyPerHour: dto.decay.energyPerHour,
      ),
      thresholds: ThresholdsConfig(
        isHungry: dto.thresholds.isHungry,
        isDirty: dto.thresholds.isDirty,
        isSleepy: dto.thresholds.isSleepy,
        dirtinessRenderStart: dto.thresholds.dirtinessRenderStart,
        hungerRenderStart: dto.thresholds.hungerRenderStart,
        sleepinessRenderStart: dto.thresholds.sleepinessRenderStart,
      ),
      limits: LimitsConfig(
        min: dto.limits.min,
        max: dto.limits.max,
        defaultHappiness: dto.limits.defaultHappiness,
        defaultEnergy: dto.limits.defaultEnergy,
        maxProgressHours: dto.limits.maxProgressHours,
      ),
      rewards: RewardsConfig(
        minigameBase: dto.rewards.minigameBase,
        rewardedAdBase: dto.rewards.rewardedAdBase,
      ),
      shop: ShopConfig(accessoryPrices: dto.shop.accessoryPrices),
    );
  }

  GameConfigDto _configDomainToDto(GameConfig config) {
    return GameConfigDto(
      decay: DecayConfigDto(
        hungerPerHour: config.decay.hungerPerHour,
        dirtinessPerHour: config.decay.dirtinessPerHour,
        sleepinessPerHour: config.decay.sleepinessPerHour,
        happinessPerHour: config.decay.happinessPerHour,
        energyPerHour: config.decay.energyPerHour,
      ),
      thresholds: ThresholdsConfigDto(
        isHungry: config.thresholds.isHungry,
        isDirty: config.thresholds.isDirty,
        isSleepy: config.thresholds.isSleepy,
        dirtinessRenderStart: config.thresholds.dirtinessRenderStart,
        hungerRenderStart: config.thresholds.hungerRenderStart,
        sleepinessRenderStart: config.thresholds.sleepinessRenderStart,
      ),
      limits: LimitsConfigDto(
        min: config.limits.min,
        max: config.limits.max,
        defaultHappiness: config.limits.defaultHappiness,
        defaultEnergy: config.limits.defaultEnergy,
        maxProgressHours: config.limits.maxProgressHours,
      ),
      rewards: RewardsConfigDto(
        minigameBase: config.rewards.minigameBase,
        rewardedAdBase: config.rewards.rewardedAdBase,
      ),
      shop: ShopConfigDto(accessoryPrices: config.shop.accessoryPrices),
    );
  }
}
