import "package:flutter_bloc/flutter_bloc.dart";
import "package:freezed_annotation/freezed_annotation.dart";

import "package:temo_one/domain/pet/entity/pet_cosmetics.dart";

part "pet_cosmetics_preview_cubit.freezed.dart";

@freezed
abstract class PetCosmeticsPreviewState with _$PetCosmeticsPreviewState {
  const factory PetCosmeticsPreviewState({
    required bool enabled,
    required EquippedCosmetics cosmetics,
  }) = _PetCosmeticsPreviewState;
}

class PetCosmeticsPreviewCubit extends Cubit<PetCosmeticsPreviewState> {
  PetCosmeticsPreviewCubit({required EquippedCosmetics initial})
    : super(PetCosmeticsPreviewState(enabled: false, cosmetics: initial));

  void setEnabled(bool v) => emit(state.copyWith(enabled: v));

  void setHead(String? id) => emit(
    state.copyWith(
      enabled: true,
      cosmetics: state.cosmetics.copyWith(head: id == null ? null : CosmeticItemId(id)),
    ),
  );

  void setFace(String? id) => emit(
    state.copyWith(
      enabled: true,
      cosmetics: state.cosmetics.copyWith(face: id == null ? null : CosmeticItemId(id)),
    ),
  );

  void setPaws(String? id) => emit(
    state.copyWith(
      enabled: true,
      cosmetics: state.cosmetics.copyWith(paws: id == null ? null : CosmeticItemId(id)),
    ),
  );
}

