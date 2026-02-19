import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app/locator.dart';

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
    // if (AppEnvironment.isTester) {
    //   options.baseUrl = AppEnvironment.getUrlString(options.baseUrl);
    // }
    //
    // 'baseUrl : ${options.baseUrl}\n'
    //         'url : ${options.uri}\n'
    //         'path : ${options.path}\n'
    //         'data : ${options.data}\n'
    //         'token : ${options.headers["Authorization"]}\n'
    //         'language : ${options.headers["Accept-Language"]}\n'
    //     .log(name: 'Dio Request');
    // if (options.path == "/reservations-v2") {
    //   print("${options.receiveTimeout?.inMinutes}");
    //   print("${options.sendTimeout?.inMinutes}");
    // }
    return super.onRequest(options, handler);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    // 'headers : ${response.headers}\n'
    //         'data : ${response.data}\n'
    //         'statusCode : ${response.statusCode}\n'
    //         'statusMessage : ${response.statusMessage}'
    //     .log(name: 'Dio Response');
    //
    // /// check if url is products and categories and ads , then add cache control header
    // if (response.requestOptions.path.contains('products') ||
    //     response.requestOptions.path.contains('categories') ||
    //     response.requestOptions.path.contains('ads')) {
    //   response.headers.add("Cache-Control", "max-age=3600");
    // }

    return super.onResponse(response, handler);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // 'error : ${err.error}\n'
    //         'url : ${err.requestOptions.uri.toString()}\n'
    //         'message : ${err.message}\n'
    //         'response : ${err.response}\n'
    //         'data : ${err.response?.data}\n'
    //         'headers : ${err.response?.headers}\n'
    //         'statusCode : ${err.response?.statusCode}\n'
    //         'statusMessage : ${err.response?.statusMessage}'
    //     .log(name: 'Dio Error');
    // if (err.response?.statusCode == 401) {
    //   sl<AuthRepository>().logoutLocaly();
    //   sl<BarnDataSource>().clear();
    //   router.goNamed(Routes.login.name);
    // }
    // if ((err.response?.statusCode ?? 0) == 401 && AppEnvironment.isTester) {
    //   router.goNamed(Routes.login.name);
    //   sl<LocalDataSource>().setValue(AuthLocalDataKeys.user, null);
    //   sl<LocalDataSource>().setValue(AuthLocalDataKeys.token, null);
    // }
    if ((err.response?.statusCode ?? 0) == 401) {
      // sl<AuthRepository>().markSessionAsExpired();
    }

    if ((err.response?.statusCode ?? 0) != 401) {
      // FirebaseCrashlytics.instance.recordFlutterFatalError(FlutterErrorDetails(
      //     exception: err.response ?? Exception(), stack: err.stackTrace));
    }

    return super.onError(err, handler);
  }
}


