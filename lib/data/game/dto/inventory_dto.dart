import "package:freezed_annotation/freezed_annotation.dart";

part "inventory_dto.freezed.dart";
part "inventory_dto.g.dart";

@freezed
abstract class InventoryDto with _$InventoryDto {
  const factory InventoryDto({@Default({}) Map<String, int> items}) = _InventoryDto;

  factory InventoryDto.fromJson(Map<String, dynamic> json) => _$InventoryDtoFromJson(json);
}
