import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/keys.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../models/user.dart';
import '../../models/user.dart';

// @lazySingleton
class AuthLocalDataSource {
  final FlutterSecureStorage _secureStorage;

  AuthLocalDataSource(this._secureStorage);

  Future<void> saveSignedUser(User user) async {
    await _secureStorage.write(
      key: Keys.userSecureStorageKey,
      value: user.serialize(),
      aOptions: const AndroidOptions(encryptedSharedPreferences: true),
    );
  }

  Future<void> saveGoogleId(String id) async {
    await _secureStorage.write(
      key: Keys.googleId,
      value: id,
      aOptions: const AndroidOptions(encryptedSharedPreferences: true),
    );
  }

  Future<String> getGoogleId() async {
    String? id = await _secureStorage.read(
      key: Keys.googleId,
      aOptions: const AndroidOptions(encryptedSharedPreferences: true),
    );
    if (id == null) throw CacheException('Cache Exception');

    return id;
  }

  Future<void> removeSignedUser() async {
    await _secureStorage.delete(key: Keys.userSecureStorageKey);
    await _secureStorage.delete(key: Keys.googleId);
  }

  Future<User> getSignedUser() async {
    String? json = await _secureStorage.read(
      key: Keys.userSecureStorageKey,
      aOptions: const AndroidOptions(encryptedSharedPreferences: true),
    );
    if (json == null) throw CacheException('Cache Exception');

    return User().deserialize(json);
  }

  Future<bool> isLogged() async {
    return await _secureStorage.containsKey(key: Keys.userSecureStorageKey);
  }
}
