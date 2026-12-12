import 'package:injectable/injectable.dart';
import 'package:market/models/user.dart';

import '../../app/locator.dart';
import 'local_data_source.dart';
import 'locale_data_keys.dart';

@LazySingleton()
class AuthUtils {
  /// Extracts the user map from an auth response.
  ///
  /// Successful responses wrap the user in `data`. Error responses (wrong
  /// credentials, account not found, ...) have no `data`, so indexing it
  /// directly throws `NoSuchMethodError: ... []("api_token") was called on
  /// null` and the user only sees that raw Dart error. Instead, surface the
  /// server message as a [FormatException], which `apiInterceptor` turns into
  /// a normal `Exceptions.other` for the UI to display.
  Map<dynamic, dynamic> _parseUserData(dynamic data) {
    if (data is! Map) {
      throw const FormatException('Invalid server response');
    }

    final message = (data['message'] ?? data['error'])?.toString();
    if (data['success'] == false) {
      throw FormatException(message ?? '');
    }

    final userData = data['data'];
    if (userData is Map) {
      return userData;
    }

    // Flat fallback: some endpoints return the user at the top level.
    if (data.containsKey('api_token') || data.containsKey('id')) {
      return data;
    }

    throw FormatException(message ?? '');
  }

  Future saveUser(data) async {
    final userData = _parseUserData(data);
    await sl<LocalDataSource>().setValue(LocaleDataKeys.user, userData);
  }

  Future saveUserData(data) async {
    final userData = _parseUserData(data);
    final token =
        userData['api_token'] ?? (data is Map ? data['api_token'] : null);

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
