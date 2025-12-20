import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

import '../utils/failure.dart';
import '../utils/result.dart';
import 'key_value_store.dart';

@LazySingleton(as: KeyValueStore)
final class SecureKeyValueStore implements KeyValueStore {
  final FlutterSecureStorage _storage;

  SecureKeyValueStore(this._storage);

  @override
  AsyncResult<String?> readString(String key) async {
    try {
      final v = await _storage.read(key: key);
      return Result.ok(v);
    } catch (e, st) {
      return Result.err(
        Failure.storage(message: 'Failed to read key', key: key, cause: e, stackTrace: st),
      );
    }
  }

  @override
  AsyncResult<void> writeString(String key, String value) async {
    try {
      await _storage.write(key: key, value: value);
      return const Result.ok(null);
    } catch (e, st) {
      return Result.err(
        Failure.storage(message: 'Failed to write key', key: key, cause: e, stackTrace: st),
      );
    }
  }

  @override
  AsyncResult<void> delete(String key) async {
    try {
      await _storage.delete(key: key);
      return const Result.ok(null);
    } catch (e, st) {
      return Result.err(
        Failure.storage(message: 'Failed to delete key', key: key, cause: e, stackTrace: st),
      );
    }
  }

  @override
  AsyncResult<bool> containsKey(String key) async {
    try {
      final v = await _storage.containsKey(key: key);
      return Result.ok(v);
    } catch (e, st) {
      return Result.err(
        Failure.storage(message: 'Failed to check key', key: key, cause: e, stackTrace: st),
      );
    }
  }

  @override
  AsyncResult<int?> readInt(String key) async {
    final r = await readString(key);
    return r.map((s) => s == null ? null : int.tryParse(s));
  }

  @override
  AsyncResult<void> writeInt(String key, int value) => writeString(key, '$value');

  @override
  AsyncResult<bool?> readBool(String key) async {
    final r = await readString(key);
    return r.map((s) {
      if (s == null) return null;
      if (s == 'true') return true;
      if (s == 'false') return false;
      return null;
    });
  }

  @override
  AsyncResult<void> writeBool(String key, bool value) => writeString(key, value ? 'true' : 'false');

  @override
  AsyncResult<Map<String, dynamic>?> readJson(String key) async {
    final r = await readString(key);
    return r.map((s) {
      if (s == null) return null;
      final decoded = jsonDecode(s);
      if (decoded is Map<String, dynamic>) return decoded;
      return null;
    });
  }

  @override
  AsyncResult<void> writeJson(String key, Map<String, dynamic> value) {
    final s = jsonEncode(value);
    return writeString(key, s);
  }
}
