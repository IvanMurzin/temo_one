import "package:flutter_bloc/flutter_bloc.dart";
import "package:injectable/injectable.dart";
import "package:temo_one/core/utils/result.dart";
import "package:temo_one/core/utils/usecase.dart";
import "package:temo_one/domain/pet/usecase/ensure_pet_exists_usecase.dart";
import "package:temo_one/domain/pet/usecase/regenerate_pet_for_debug_usecase.dart";

import "pet_state.dart";

@injectable
class PetCubit extends Cubit<PetState> {
  final EnsurePetExistsUseCase _ensurePetExists;
  final RegeneratePetForDebugUseCase _regenerate;

  PetCubit(this._ensurePetExists, this._regenerate) : super(const PetState.initial());

  Future<void> load() async {
    emit(const PetState.loading());
    final res = await _ensurePetExists(const NoParams());
    res.when(
      ok: (pet) => emit(PetState.ready(pet: pet)),
      err: (f) => emit(PetState.error(message: f.debugLabel)),
    );
  }

  Future<void> regenerateForDebug() async {
    emit(const PetState.loading());
    final res = await _regenerate(const NoParams());
    res.when(
      ok: (pet) => emit(PetState.ready(pet: pet)),
      err: (f) => emit(PetState.error(message: f.debugLabel)),
    );
  }
}
