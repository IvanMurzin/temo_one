import "package:injectable/injectable.dart";
import "package:temo_one/data/game/dto/game_config_dto.dart";
import "package:temo_one/data/game/dto/inventory_dto.dart";
import "package:temo_one/data/game/dto/save_game_dto.dart";
import "package:temo_one/data/game/dto/wallet_dto.dart";
import "package:temo_one/data/game/persistence/save_schema_version.dart";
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
  /// configSnapshot is always present (required in SaveGameDto).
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
      schemaVersion: kSaveSchemaVersion,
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
        minigame: MinigameRewardsConfig(
          baseSoft: dto.rewards.minigame.baseSoft,
          softPerScore: dto.rewards.minigame.softPerScore,
          maxSoft: dto.rewards.minigame.maxSoft,
        ),
      ),
      shop: ShopConfig(
        items: dto.shop.items
            .map(
              (item) => ShopItem(
                id: item.id,
                title: item.title,
                priceSoft: item.priceSoft,
                slot: item.slot, // Already AccessorySlot from DTO converter
                accessoryKey: item.accessoryKey,
                assetPath: item.assetPath,
              ),
            )
            .toList(),
      ),
      actions: ActionsConfig(
        feed: ActionConfig(
          deltaHunger: dto.actions.feed.deltaHunger,
          deltaDirtiness: dto.actions.feed.deltaDirtiness,
          deltaBoredom: dto.actions.feed.deltaBoredom,
        ),
        clean: ActionConfig(
          deltaHunger: dto.actions.clean.deltaHunger,
          deltaDirtiness: dto.actions.clean.deltaDirtiness,
          deltaBoredom: dto.actions.clean.deltaBoredom,
        ),
        play: ActionConfig(
          deltaHunger: dto.actions.play.deltaHunger,
          deltaDirtiness: dto.actions.play.deltaDirtiness,
          deltaBoredom: dto.actions.play.deltaBoredom,
        ),
      ),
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
        minigame: MinigameRewardsConfigDto(
          baseSoft: config.rewards.minigame.baseSoft,
          softPerScore: config.rewards.minigame.softPerScore,
          maxSoft: config.rewards.minigame.maxSoft,
        ),
      ),
      shop: ShopConfigDto(
        items: config.shop.items
            .map(
              (item) => ShopItemDto(
                id: item.id,
                title: item.title,
                priceSoft: item.priceSoft,
                slot: item.slot,
                accessoryKey: item.accessoryKey,
                assetPath: item.assetPath,
              ),
            )
            .toList(),
      ),
      actions: ActionsConfigDto(
        feed: ActionConfigDto(
          deltaHunger: config.actions.feed.deltaHunger,
          deltaDirtiness: config.actions.feed.deltaDirtiness,
          deltaBoredom: config.actions.feed.deltaBoredom,
        ),
        clean: ActionConfigDto(
          deltaHunger: config.actions.clean.deltaHunger,
          deltaDirtiness: config.actions.clean.deltaDirtiness,
          deltaBoredom: config.actions.clean.deltaBoredom,
        ),
        play: ActionConfigDto(
          deltaHunger: config.actions.play.deltaHunger,
          deltaDirtiness: config.actions.play.deltaDirtiness,
          deltaBoredom: config.actions.play.deltaBoredom,
        ),
      ),
    );
  }
}
