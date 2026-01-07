import "package:json_annotation/json_annotation.dart";

import "../../../domain/game/entity/game_config.dart";

/// Strict JSON converter for AccessorySlot enum.
/// Throws FormatException on unknown slot values (no fallback).
class AccessorySlotConverter implements JsonConverter<AccessorySlot, String> {
  const AccessorySlotConverter();

  @override
  AccessorySlot fromJson(String json) {
    return switch (json.toLowerCase()) {
      "back" => AccessorySlot.back,
      "head" => AccessorySlot.head,
      "face" => AccessorySlot.face,
      "neck" => AccessorySlot.neck,
      "hand" => AccessorySlot.hand,
      _ => throw FormatException("Unknown AccessorySlot value: $json"),
    };
  }

  @override
  String toJson(AccessorySlot object) {
    return switch (object) {
      AccessorySlot.back => "back",
      AccessorySlot.head => "head",
      AccessorySlot.face => "face",
      AccessorySlot.neck => "neck",
      AccessorySlot.hand => "hand",
    };
  }
}

