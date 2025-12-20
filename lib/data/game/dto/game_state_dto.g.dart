// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_state_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GameStateDto _$GameStateDtoFromJson(Map<String, dynamic> json) =>
    _GameStateDto(
      schemaVersion: (json['schemaVersion'] as num?)?.toInt() ?? 1,
      pet: PetDto.fromJson(json['pet'] as Map<String, dynamic>),
      wallet: json['wallet'] == null
          ? const WalletDto()
          : WalletDto.fromJson(json['wallet'] as Map<String, dynamic>),
      inventory: json['inventory'] == null
          ? const InventoryDto()
          : InventoryDto.fromJson(json['inventory'] as Map<String, dynamic>),
      configSnapshot: json['configSnapshot'] == null
          ? null
          : GameConfigDto.fromJson(
              json['configSnapshot'] as Map<String, dynamic>,
            ),
      lastSeenUtc: DateTime.parse(json['lastSeenUtc'] as String),
      isDebugPreviewEnabled: json['isDebugPreviewEnabled'] as bool? ?? false,
    );

Map<String, dynamic> _$GameStateDtoToJson(_GameStateDto instance) =>
    <String, dynamic>{
      'schemaVersion': instance.schemaVersion,
      'pet': instance.pet,
      'wallet': instance.wallet,
      'inventory': instance.inventory,
      'configSnapshot': instance.configSnapshot,
      'lastSeenUtc': instance.lastSeenUtc.toIso8601String(),
      'isDebugPreviewEnabled': instance.isDebugPreviewEnabled,
    };
