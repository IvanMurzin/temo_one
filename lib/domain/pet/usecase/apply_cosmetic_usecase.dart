import 'package:injectable/injectable.dart';
import 'package:temo_one/core/utils/usecase.dart';

import '../../../../core/utils/result.dart';
import '../entity/pet.dart';
import '../entity/pet_cosmetics.dart';
import '../repository/pet_repository.dart';

class ApplyCosmeticParams {
  final Pet pet;
  final CosmeticSlot slot;
  final CosmeticItemId? item;

  const ApplyCosmeticParams({required this.pet, required this.slot, required this.item});
}

@injectable
final class ApplyCosmeticUseCase implements UseCase<Result<Pet>, ApplyCosmeticParams> {
  final PetRepository _repo;

  ApplyCosmeticUseCase(this._repo);

  @override
  Future<Result<Pet>> call(ApplyCosmeticParams p) async {
    final updated = _apply(p.pet, p.slot, p.item);
    final saved = await _repo.write(updated);
    return saved.map((_) => updated);
  }

  Pet _apply(Pet pet, CosmeticSlot slot, CosmeticItemId? item) {
    final c = pet.cosmetics;

    final next = switch (slot) {
      CosmeticSlot.head => c.copyWith(head: item),
      CosmeticSlot.face => c.copyWith(face: item),
      CosmeticSlot.neck => c.copyWith(neck: item),
      CosmeticSlot.back => c.copyWith(back: item),
      CosmeticSlot.hand => c.copyWith(hand: item),
    };

    return pet.copyWith(cosmetics: next);
  }
}
