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
        boredomPerHour: dto.decay.boredomPerHour,
      ),
      thresholds: ThresholdsConfig(
        isHungry: dto.thresholds.isHungry,
        isDirty: dto.thresholds.isDirty,
        isBored: dto.thresholds.isBored,
        dirtinessRenderStart: dto.thresholds.dirtinessRenderStart,
        hungerRenderStart: dto.thresholds.hungerRenderStart,
        boredomRenderStart: dto.thresholds.boredomRenderStart,
      ),
      limits: LimitsConfig(
        min: dto.limits.min,
        max: dto.limits.max,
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
        boredomPerHour: config.decay.boredomPerHour,
      ),
      thresholds: ThresholdsConfigDto(
        isHungry: config.thresholds.isHungry,
        isDirty: config.thresholds.isDirty,
        isBored: config.thresholds.isBored,
        dirtinessRenderStart: config.thresholds.dirtinessRenderStart,
        hungerRenderStart: config.thresholds.hungerRenderStart,
        boredomRenderStart: config.thresholds.boredomRenderStart,
      ),
      limits: LimitsConfigDto(
        min: config.limits.min,
        max: config.limits.max,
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
