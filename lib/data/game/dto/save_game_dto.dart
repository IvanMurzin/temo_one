import "package:freezed_annotation/freezed_annotation.dart";
import "package:temo_one/data/game/dto/game_config_dto.dart";
import "package:temo_one/data/game/dto/inventory_dto.dart";
import "package:temo_one/data/game/dto/wallet_dto.dart";
import "package:temo_one/data/pet/dto/pet_dto.dart";

part "save_game_dto.freezed.dart";
part "save_game_dto.g.dart";

/// Root save structure with versioning support.
/// This is what gets persisted to storage.
@freezed
abstract class SaveGameDto with _$SaveGameDto {
  const factory SaveGameDto({
    required int schemaVersion,
    required PetDto pet,
    @Default(WalletDto()) WalletDto wallet,
    @Default(InventoryDto()) InventoryDto inventory,
    required String lastSeenUtc, // ISO 8601 UTC string
    required GameConfigDto configSnapshot,
  }) = _SaveGameDto;

  factory SaveGameDto.fromJson(Map<String, dynamic> json) => _$SaveGameDtoFromJson(json);
}
