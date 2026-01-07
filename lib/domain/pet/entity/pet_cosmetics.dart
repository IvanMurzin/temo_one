import 'package:freezed_annotation/freezed_annotation.dart';

part 'pet_cosmetics.freezed.dart';

enum CosmeticSlot { head, face, back, paws, hand, neck }

@freezed
abstract class CosmeticItemId with _$CosmeticItemId {
  const CosmeticItemId._();

  const factory CosmeticItemId(String value) = _CosmeticItemId;
}

@freezed
abstract class EquippedCosmetics with _$EquippedCosmetics {
  const EquippedCosmetics._();

  const factory EquippedCosmetics({
    CosmeticItemId? head,
    CosmeticItemId? face,
    CosmeticItemId? back,
    CosmeticItemId? paws,
    CosmeticItemId? hand,
    CosmeticItemId? neck,
  }) = _EquippedCosmetics;
}
