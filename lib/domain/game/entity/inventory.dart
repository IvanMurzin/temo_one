import "package:freezed_annotation/freezed_annotation.dart";

part "inventory.freezed.dart";

@freezed
abstract class Inventory with _$Inventory {
  const Inventory._();

  const factory Inventory({@Default({}) Map<String, int> items}) = _Inventory;
}
