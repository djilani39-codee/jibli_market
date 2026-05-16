import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:market/models/user.dart';

import '../../app/locator.dart';
import 'local_data_source.dart';
import 'locale_data_keys.dart';

@LazySingleton()
class AuthUtils {
  Future saveUser(data) async {
    final userData = data["data"];
    await sl<LocalDataSource>().setValue(LocaleDataKeys.user, userData);
  }

  Future saveUserData(data) async {
    final userData = data["data"];
    final token = data["data"]["api_token"];

    await sl<LocalDataSource>().setValue(LocaleDataKeys.user, userData);

    if (token != null) {
      await sl<LocalDataSource>().setValue(LocaleDataKeys.token, token);
    }
  }

  isUserLoggedIn() {
    final user =
        sl<LocalDataSource>().getValue(LocaleDataKeys.user, defaultValue: null);
    return user != null;
  }

  T? getUser<T>({required T Function(Map<dynamic, dynamic>) parser}) {
    final data = sl<LocalDataSource>().getValue(LocaleDataKeys.user);
    if (data == null) {
      return null;
    }
    return parser(data);
  }

  bool userIsContentPhone() {
    final user = getUser(parser: User.fromJson);
    if (user?.phone?.isNotEmpty ?? false) {
      return true;
    }
    return false;
  }

  Future<void> signOut() async {
    await sl<LocalDataSource>().setValue(LocaleDataKeys.user, null);
    await sl<LocalDataSource>().setValue(LocaleDataKeys.token, null);
  }
}
