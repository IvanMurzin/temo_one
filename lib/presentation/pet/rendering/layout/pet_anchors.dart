import "package:flutter/material.dart";

import "../model/pet_anchor.dart";

class PetAnchors {
  final Map<PetAnchor, Offset> _map;

  const PetAnchors(this._map);

  Offset operator [](PetAnchor a) => _map[a] ?? Offset.zero;
}
