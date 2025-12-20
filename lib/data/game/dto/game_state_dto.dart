import "package:freezed_annotation/freezed_annotation.dart";
import "package:temo_one/data/game/dto/game_config_dto.dart";
import "package:temo_one/data/game/dto/inventory_dto.dart";
import "package:temo_one/data/game/dto/wallet_dto.dart";
import "package:temo_one/data/pet/dto/pet_dto.dart";

part "game_state_dto.freezed.dart";
part "game_state_dto.g.dart";

@freezed
abstract class GameStateDto with _$GameStateDto {
  const factory GameStateDto({
    @Default(1) int schemaVersion,
    required PetDto pet,
    @Default(WalletDto()) WalletDto wallet,
    @Default(InventoryDto()) InventoryDto inventory,
    GameConfigDto? configSnapshot,
    required DateTime lastSeenUtc,
    @Default(false) bool isDebugPreviewEnabled,
  }) = _GameStateDto;

  factory GameStateDto.fromJson(Map<String, dynamic> json) => _$GameStateDtoFromJson(json);
}
