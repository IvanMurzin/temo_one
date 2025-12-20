import "package:injectable/injectable.dart";

import "accessory.dart";
import "bow_accessory.dart";
import "glasses_accessory.dart";
import "scarf_accessory.dart";

@lazySingleton
class AccessoryRegistry {
  final Map<String, Accessory> _map;

  AccessoryRegistry(BowAccessory bow, GlassesAccessory glasses, ScarfAccessory scarf)
    : _map = {bow.id: bow, glasses.id: glasses, scarf.id: scarf};

  Accessory? byId(String id) => _map[id];
}
