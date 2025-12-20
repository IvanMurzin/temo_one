// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InventoryDto _$InventoryDtoFromJson(Map<String, dynamic> json) =>
    _InventoryDto(
      items:
          (json['items'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const {},
    );

Map<String, dynamic> _$InventoryDtoToJson(_InventoryDto instance) =>
    <String, dynamic>{'items': instance.items};
