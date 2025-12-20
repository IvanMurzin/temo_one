import 'package:freezed_annotation/freezed_annotation.dart';

part 'pet_states.freezed.dart';

/// 0..100, where 0 = good, 100 = bad/many.
/// (e.g. hunger=0 hungry, hunger=100 very hungry)
@freezed
abstract class PetStates with _$PetStates {
  const PetStates._();

  const factory PetStates({
    @Default(0) int hunger,
    @Default(0) int dirtiness,
    @Default(0) int sleepiness,

    /// 0..100 (0 bad, 100 good)
    @Default(80) int happiness,
    @Default(80) int energy,

    /// Placeholders for future states (disease, stress, etc.)
    @Default(false) bool isSick,
  }) = _PetStates;

  /// @deprecated Use PetConditionService.isHungry(states, config) instead.
  /// This getter uses hardcoded threshold and will be removed.
  @Deprecated("Use PetConditionService.isHungry(states, config) instead")
  bool get isHungry => hunger >= 60;

  /// @deprecated Use PetConditionService.isDirty(states, config) instead.
  /// This getter uses hardcoded threshold and will be removed.
  @Deprecated("Use PetConditionService.isDirty(states, config) instead")
  bool get isDirty => dirtiness >= 60;

  /// @deprecated Use PetConditionService.isSleepy(states, config) instead.
  /// This getter uses hardcoded threshold and will be removed.
  @Deprecated("Use PetConditionService.isSleepy(states, config) instead")
  bool get isSleepy => sleepiness >= 60;
}
