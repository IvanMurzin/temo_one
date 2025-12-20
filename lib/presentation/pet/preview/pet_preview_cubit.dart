import "package:flutter_bloc/flutter_bloc.dart";
import "package:freezed_annotation/freezed_annotation.dart";

import "package:temo_one/domain/pet/entity/pet_states.dart";

part "pet_preview_cubit.freezed.dart";

@freezed
abstract class PetPreviewState with _$PetPreviewState {
  const factory PetPreviewState({required bool enabled, required PetStates states}) =
      _PetPreviewState;
}

class PetPreviewCubit extends Cubit<PetPreviewState> {
  PetPreviewCubit({required PetStates initial})
    : super(PetPreviewState(enabled: false, states: initial));

  void setEnabled(bool v) => emit(state.copyWith(enabled: v));

  void setHunger(double v) =>
      emit(state.copyWith(states: state.states.copyWith(hunger: v.round().clamp(0, 100))));

  void setDirtiness(double v) =>
      emit(state.copyWith(states: state.states.copyWith(dirtiness: v.round().clamp(0, 100))));

  void setSleepiness(double v) =>
      emit(state.copyWith(states: state.states.copyWith(sleepiness: v.round().clamp(0, 100))));

  void presetClean() => emit(
    state.copyWith(
      enabled: true,
      states: state.states.copyWith(hunger: 0, dirtiness: 0, sleepiness: 0),
    ),
  );

  void presetHungry() => emit(
    state.copyWith(
      enabled: true,
      states: state.states.copyWith(hunger: 95, dirtiness: 0, sleepiness: 0),
    ),
  );

  void presetDirty() => emit(
    state.copyWith(
      enabled: true,
      states: state.states.copyWith(hunger: 0, dirtiness: 95, sleepiness: 0),
    ),
  );

  void presetSleepy() => emit(
    state.copyWith(
      enabled: true,
      states: state.states.copyWith(hunger: 0, dirtiness: 0, sleepiness: 95),
    ),
  );

  void presetAllBad() => emit(
    state.copyWith(
      enabled: true,
      states: state.states.copyWith(hunger: 95, dirtiness: 95, sleepiness: 95),
    ),
  );
}

