import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:temo_one/domain/pet/entity/pet.dart';

part 'pet_state.freezed.dart';

@freezed
class PetState with _$PetState {
  const factory PetState.initial() = _Initial;
  const factory PetState.loading() = _Loading;
  const factory PetState.ready({required Pet pet}) = _Ready;
  const factory PetState.error({required String message}) = _Error;
}
