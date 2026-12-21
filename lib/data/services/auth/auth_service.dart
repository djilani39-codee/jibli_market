import 'dart:io';

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:market/app/router.dart';
import 'package:market/data/local_data_source/auth_data_source.dart';
import 'package:market/data/services/auth/request/auth_request.dart';

import '../../../app/locator.dart';
import '../../../core/custom_interceptor.dart';
import '../../../models/user.dart';

/// Re-reads the current user (incl. wheel points) from the server and
/// refreshes the local copy. Points are added server-side after a delivery,
/// so without this refresh the profile keeps showing stale points until the
/// user signs out and back in.
///
/// The `api/users/{id}` route only accepts POST (GET returns 405), which is
/// also what [updateProfileService] uses. We re-send the cached user map
/// unchanged — an idempotent re-save — and the response carries the fresh
/// server-side values (points included in custom_fields). Any failure
/// leaves the locally cached user untouched, so callers can fire it without
/// awaiting and the UI keeps working offline. The existing `api_token`
/// query-param contract ([CustomInterceptor]) is preserved as-is.
Future<void> refreshCurrentUserService({required User user}) async {
  if (user.id == null || user.id!.isEmpty) return;
  final result = await sl<Dio>().post(
    'api/users/${user.id}?${user.apiToken}',
    data: user.toMap(),
  );
  await sl<AuthUtils>().saveUserData(result.data);
}

Future<void> loginService({required LoginRequest request}) async {
  final result = await sl<Dio>().post('api/login', data: request.toJson());
  await sl<AuthUtils>().saveUserData(result.data);
  return;
}

Future<void> loginWithAppleService({required LoginRequest request}) async {
  final result =
      await sl<Dio>().post('api/signup_signin', data: request.toJsonApple());
  await sl<AuthUtils>().saveUserData(result.data);
  return;
}

Future<void> signUpService({required LoginRequest request}) async {
  final result = await sl<Dio>().post('api/register', data: request.toJson());
  await sl<AuthUtils>().saveUserData(result.data);
  return;
}

/// Creates (or signs in) an account through the social endpoint.
///
/// Used by Google sign-up so the account can be created without a phone
/// number. The phone + OTP step is then required at the first order only,
/// exactly like the Apple flow.
Future<void> signupWithGoogleService({required LoginRequest request}) async {
  final result = await sl<Dio>().post(
    'api/signup_signin',
    data: request.toJsonSocial(),
  );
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
