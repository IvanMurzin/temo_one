import "package:injectable/injectable.dart";
import "package:temo_one/domain/pet/entity/pet_cosmetics.dart";

import "accessory.dart";
import "bow_accessory.dart";
import "glasses_accessory.dart";
import "items/wristbands_accessory.dart";

@lazySingleton
class AccessoryRegistry {
  final Map<String, Accessory> _map;
  final List<Accessory> _all;

  AccessoryRegistry(BowAccessory bow, GlassesAccessory glasses, WristbandsAccessory wristbands)
    : _map = {bow.id: bow, glasses.id: glasses, wristbands.id: wristbands},
      _all = [bow, glasses, wristbands];

  Accessory? byId(String id) => _map[id];

  List<Accessory> bySlot(CosmeticSlot slot) =>
      _all.where((a) => a.slot == slot).toList(growable: false);

  List<String> idsBySlot(CosmeticSlot slot) =>
      bySlot(slot).map((e) => e.id).toList(growable: false);
}
