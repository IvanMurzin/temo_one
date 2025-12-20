import 'package:injectable/injectable.dart';
import 'package:temo_one/core/utils/result.dart';
import 'package:temo_one/data/pet/datasource/pet_local_datasource.dart';
import 'package:temo_one/data/pet/mapper/pet_mapper.dart';
import 'package:temo_one/domain/pet/entity/pet.dart';
import 'package:temo_one/domain/pet/repository/pet_repository.dart';
import 'package:temo_one/domain/pet/value_object/pet_id.dart';

@LazySingleton(as: PetRepository)
class PetRepositoryImpl implements PetRepository {
  final PetLocalDataSource _ds;
  final PetMapper _mapper;

  PetRepositoryImpl(this._ds, this._mapper);

  @override
  AsyncResult<Pet?> read(PetId id) async {
    final dtoRes = await _ds.read(id);
    return dtoRes.when(
      ok: (dtoOrNull) => Result.ok(dtoOrNull == null ? null : _mapper.toDomain(dtoOrNull)),
      err: (f) => Result.err(f),
    );
  }

  @override
  AsyncResult<void> write(Pet pet) {
    final dto = _mapper.toDto(pet);
    return _ds.write(pet.id, dto);
  }

  @override
  AsyncResult<void> delete(PetId id) => _ds.delete(id);
}
