import 'dart:io';

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:market/app/router.dart';
import 'package:market/data/local_data_source/auth_data_source.dart';
import 'package:market/data/services/auth/request/auth_request.dart';

import '../../../app/locator.dart';
import '../../../core/custom_interceptor.dart';
import '../../../models/user.dart';

Future<void> loginService({required LoginRequest request}) async {
  final result = await sl<Dio>().post('api/login', data: request.toJson());
  await sl<AuthUtils>().saveUserData(result.data);
  return;
}

Future<void> loginWithAppleService({required LoginRequest request}) async {
  final result =
      await sl<Dio>().post('/api/signup_signin', data: request.toJsonApple());
  await sl<AuthUtils>().saveUserData(result.data);
  return;
}

Future<void> signUpService({required LoginRequest request}) async {
  final result = await sl<Dio>().post('api/register', data: request.toJson());
  await sl<AuthUtils>().saveUserData(result.data);
  return;
}

Future<OtpResource> sendOtpService({required String phone}) async {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://foodwood.site/jibli/api/',
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        HttpHeaders.userAgentHeader: 'Jibli',
      },
    ),
  )..interceptors.addAll([
      CustomInterceptor(),
      prettryLogger,
    ]);
  final result = await dio.post(
    'sms.php',
    queryParameters: {
      'verify': phone,
      'lng': rootNavigatorKey.currentContext!.locale.languageCode,
    },
  );

  return OtpResource.fromJson(result.data);
}

// final String url = '${Url.apiBaseUrl}users/${user.id}?${user.apiToken}';
Future<void> updateProfileService({required User user}) async {
  final result = await sl<Dio>().post(
    'api/users/${user.id}?${user.apiToken}',
    data: user.toMap(),
  );
  await sl<AuthUtils>().saveUserData(result.data);
  return;
}

// save token
Future<void> saveTokenService({required String token}) async {
  final User? user = sl<AuthUtils>().getUser(parser: User.fromJson);
  await sl<Dio>().post(
    'api/fcm/token',
    data: {
      'device_token': token,
      'api_token': user?.apiToken,
    },
  );
  return;
}
