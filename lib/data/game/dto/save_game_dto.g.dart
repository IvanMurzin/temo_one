// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_game_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SaveGameDto _$SaveGameDtoFromJson(Map<String, dynamic> json) => _SaveGameDto(
  schemaVersion: (json['schemaVersion'] as num).toInt(),
  pet: PetDto.fromJson(json['pet'] as Map<String, dynamic>),
  wallet: json['wallet'] == null
      ? const WalletDto()
      : WalletDto.fromJson(json['wallet'] as Map<String, dynamic>),
  inventory: json['inventory'] == null
      ? const InventoryDto()
      : InventoryDto.fromJson(json['inventory'] as Map<String, dynamic>),
  lastSeenUtc: json['lastSeenUtc'] as String,
  configSnapshot: GameConfigDto.fromJson(
    json['configSnapshot'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$SaveGameDtoToJson(_SaveGameDto instance) =>
    <String, dynamic>{
      'schemaVersion': instance.schemaVersion,
      'pet': instance.pet,
      'wallet': instance.wallet,
      'inventory': instance.inventory,
      'lastSeenUtc': instance.lastSeenUtc,
      'configSnapshot': instance.configSnapshot,
    };
