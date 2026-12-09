
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:market/data/local_data_source/cart_utils.dart';
import 'package:market/data/local_data_source/local_data_source.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../core/constants/url.dart';
import '../core/custom_interceptor.dart';
import 'locator.config.dart';

final sl = GetIt.instance;

@InjectableInit()
Future<GetIt> configureDependencies() async {
  await Future.wait(
    [
      EasyLocalization.ensureInitialized(),
      // Firebase.initializeApp(
      //   options: DefaultFirebaseOptions.currentPlatform,
      // ),
      GoogleSignIn.instance.initialize(
          serverClientId:
              "77890438228-tkoqqo10jq0cgfvnbmr341egnhn3tg5a.apps.googleusercontent.com"),
      sl.init(),
    ],
  );

  // Defensive: a generated registration can miss a type when the same file is
  // imported through two different library URIs (e.g. a file-name casing
  // difference between the generated config and the screens). In that case
  // GetIt throws "Object/factory with type X is not registered" and the whole
  // store/cart flow turns into a red screen. Register the few core types the
  // first screen needs if they are missing, instead of crashing for the user.
  if (!sl.isRegistered<LocalDataSource>()) {
    sl.registerLazySingleton<LocalDataSource>(
      () => LocalDataSourceImpl(sl<Box>()),
    );
  }
  if (!sl.isRegistered<CartUtils>()) {
    sl.registerLazySingleton<CartUtils>(() => CartUtils());
  }

  return sl;
}

@module
abstract class RegisterModule {
  @lazySingleton
  FlutterSecureStorage get flutterSecureStorage => const FlutterSecureStorage(
        aOptions: AndroidOptions(
          encryptedSharedPreferences: true,
        ),
      );

  @lazySingleton
  InternetConnectionChecker get internetConnectionChecker =>
      InternetConnectionChecker.createInstance(
          checkTimeout: const Duration(seconds: 10));

  // http.Client get http => http.Client();
  @lazySingleton
  Dio get dio => Dio(
        BaseOptions(
          contentType: 'application/json',
          headers: {
            'Accept': 'application/json',
          },
          baseUrl: Url.baseUrl,
          connectTimeout: const Duration(seconds: 20),
          receiveTimeout: const Duration(seconds: 20),
          sendTimeout: const Duration(seconds: 20),
        ),
      )..interceptors.addAll([
          CustomInterceptor(),
          prettryLogger,
        ]);

  @preResolve
  Future<Box> box() => LocalDataSourceImpl.init();

  // @lazySingleton
  // GoogleSignIn get googleSignIn =>
  //     GoogleSignIn(signInOption: SignInOption.standard);

  @lazySingleton
  LocalDataSource get localDataSource => LocalDataSourceImpl(sl.get<Box>());
}

final prettryLogger = PrettyDioLogger(
    requestHeader: true,
    requestBody: true,
    responseBody: true,
    responseHeader: false,
    error: true,
    compact: true,
    maxWidth: 90,
    enabled: kDebugMode,
    filter: (options, args) {
      // don't print requests with uris containing '/posts'
      if (options.path.contains('/posts')) {
        return false;
      }
      // don't print responses with unit8 list data
      return !args.isResponse || !args.hasUint8ListData;
    });
