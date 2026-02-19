import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:market/app/router.dart';
import 'package:market/data/local_data_source/auth_data_source.dart';
import 'package:market/data/services/auth/request/auth_request.dart';

import '../../../app/locator.dart';
import '../../../models/user.dart';

Future<void> loginService({required LoginRequest request}) async {
  final result = await sl<Dio>().post('login', data: request.toJson());
  return;
}

Future<void> loginWithAppleService({required LoginRequest request}) async {
  final result =
  await sl<Dio>().post('signup_signin', data: request.toJsonApple());
  await sl<AuthUtils>().saveUserData(result.data);
  return;
}

Future<void> signUpService({required LoginRequest request}) async {
  final result = await sl<Dio>().post('register', data: request.toJson());
  return;
}

Future<OtpResource> sendOtpService({required String phone}) async {
  final result = await sl<Dio>().post(
    'sms.php',
    queryParameters: {
      'verify': phone,
      'lng': rootNavigatorKey.currentContext!.locale.languageCode,
    },
  );

  return OtpResource.fromJson(result.data);
}

// final String url = '${Url.apiBaseUrl}users/${user.id}?${user.apiToken}';
Future<void> updateService({required User user}) async {
  final result = await sl<Dio>().post(
    'users/${user.id}?${user.apiToken}',
    data: user.toMap(user),
  );
  return;
}
