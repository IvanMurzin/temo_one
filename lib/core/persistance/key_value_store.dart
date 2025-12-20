import '../utils/result.dart';

abstract interface class KeyValueStore {
  AsyncResult<String?> readString(String key);
  AsyncResult<void> writeString(String key, String value);
  AsyncResult<void> delete(String key);
  AsyncResult<bool> containsKey(String key);

  AsyncResult<int?> readInt(String key);
  AsyncResult<void> writeInt(String key, int value);

  AsyncResult<bool?> readBool(String key);
  AsyncResult<void> writeBool(String key, bool value);

  AsyncResult<Map<String, dynamic>?> readJson(String key);
  AsyncResult<void> writeJson(String key, Map<String, dynamic> value);
}
