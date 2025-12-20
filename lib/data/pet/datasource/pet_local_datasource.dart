import 'package:injectable/injectable.dart';
import 'package:temo_one/core/persistance/key_value_store.dart';
import 'package:temo_one/core/persistance/storage_keys.dart';
import 'package:temo_one/core/utils/failure.dart';
import 'package:temo_one/core/utils/result.dart';
import 'package:temo_one/data/pet/dto/pet_dto.dart';
import 'package:temo_one/domain/pet/value_object/pet_id.dart';

@lazySingleton
class PetLocalDataSource {
  final KeyValueStore _store;

  PetLocalDataSource(this._store);

  AsyncResult<PetDto?> read(PetId id) async {
    final key = _keyFor(id);
    final res = await _store.readJson(key);

    return res.when(
      ok: (json) {
        if (json == null) return const Result.ok(null);
        try {
          return Result.ok(PetDto.fromJson(json));
        } catch (e, st) {
          return Result.err(
            Failure.unexpected(message: 'Failed to parse PetDto json', cause: e, stackTrace: st),
          );
        }
      },
      err: (f) => Result.err(f),
    );
  }

  AsyncResult<void> write(PetId id, PetDto dto) {
    final key = _keyFor(id);
    return _store.writeJson(key, dto.toJson());
  }

  AsyncResult<void> delete(PetId id) {
    final key = _keyFor(id);
    return _store.delete(key);
  }

  String _keyFor(PetId id) => id.when(primary: () => StorageKeys.pet, custom: (v) => 'pet.$v.v1');
}
