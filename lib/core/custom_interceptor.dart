import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:market/data/local_data_source/auth_data_source.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app/locator.dart';
import '../data/local_data_source/local_data_source.dart';
import '../data/local_data_source/locale_data_keys.dart';
import '../models/user.dart';

class CustomInterceptor extends InterceptorsWrapper {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    // options.headers["Authorization"] =
    //     "Bearer ${sl<LocalDataSource>().getValue(AuthLocalDataKeys.token)}";
    // options.headers["Accept-Language"] =
    //     sl<SharedPreferences>().getString("locale")?.toLocale().languageCode ??
    //         "ar";

    if (sl<AuthUtils>().isUserLoggedIn()) {
      final user = sl<LocalDataSource>().getValue(LocaleDataKeys.user);
      options.queryParameters["user_id"] =
          User.fromJson(Map<String, dynamic>.from(user)).id;
      options.queryParameters["api_token"] =
          sl<LocalDataSource>().getValue(LocaleDataKeys.token);
    }

    return super.onRequest(options, handler);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    return super.onResponse(response, handler);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if ((err.response?.statusCode ?? 0) == 401) {}

    if ((err.response?.statusCode ?? 0) != 401) {}

    return super.onError(err, handler);
  }
}
