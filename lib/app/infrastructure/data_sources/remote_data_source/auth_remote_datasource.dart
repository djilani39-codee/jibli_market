import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:market/config/constants/url.dart';
import 'package:market/config/error/exceptions.dart';

import '../../../presentation/index/market.dart';
import '../../models/user.dart';

@lazySingleton
class AuthRemoteDataSource {
  final http.Client httpClient;

  AuthRemoteDataSource(this.httpClient);

  Future<User> signIn(
    String email,
    String password,
  ) async {
    try {
      Map<String, dynamic> jsonMap = {
        'email': email,
        'password': password,
      };
      const String url = '${Url.apiBaseUrl}login';
      final response = await httpClient.post(
        Uri.parse(url),
        headers: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: json.encode(jsonMap),
      );
      if (validateResponse(response)) {
        return User.fromJSON(json.decode(response.body)['data']);
      }
      throw ResponseException('Something wrong happened');
    } catch (e) {
      throw UserNotFoundException('User not found in the database');
    }
  }

  Future<User> signInUpApple({
    required String? id,
    required String? name,
    String? phone,
  }) async {
    try {
      Map<String, dynamic> jsonMap = {
        'email': "$id@foodwood.site",
        'password': "123456789",
        if (phone != null) 'phone': phone,
        if (name != null && name.trim().isNotEmpty) 'name': name
      };
      const String url = '${Url.apiBaseUrl}signup_signin';
      final response = await httpClient.post(
        Uri.parse(url),
        headers: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: json.encode(jsonMap),
      );
      if (validateResponse(response)) {
        return User.fromJSON(json.decode(response.body)['data']);
      }
      throw ResponseException('Something wrong happened');
    } catch (e) {
      throw UserNotFoundException("User not found in the database");
    }
  }

  Future<User> signUp({required User user}) async {
    try {
      const String url = '${Url.apiBaseUrl}register';
      final response = await httpClient.post(
        Uri.parse(url),
        headers: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: json.encode(user.toMap(user)),
      );
      if (validateResponse(response)) {
        return User.fromJSON(json.decode(response.body)['data']);
      } else {
        throw ('response not validated');
      }
    } catch (e) {
      throw ('something wrong happened while register user$e');
    }
  }

  Future<OtpResource> sendOtp({required String phone}) async {
    try {
      final String url =
          "https://foodwood.site/jibli/api/sms.php?verify=$phone&lng=${navigatorKey.currentContext!.locale.languageCode}";
      final response = await httpClient.post(
        Uri.parse(url),
        headers: {
          HttpHeaders.contentTypeHeader: 'application/json',
          HttpHeaders.userAgentHeader: "Jibli"
        },
      );
      if (validateResponse(response)) {
        return OtpResource.fromJson(json.decode(response.body));
      } else {
        throw ('response not validated');
      }
    } catch (e) {
      throw ('something wrong happened while register user$e');
    }
  }

  bool validateResponse(http.Response response) {
    if (response.statusCode == 200 &&
        json.decode(response.body)['success'] == true) {
      return true;
    }
    return false;
  }

  Future<User> update(User user) async {
    try {
      final String url = '${Url.apiBaseUrl}users/${user.id}?${user.apiToken}';
      final response = await httpClient.post(
        Uri.parse(url),
        headers: {HttpHeaders.contentTypeHeader: 'application/json'},
        body: json.encode(user.toMap(user)),
      );
      return User.fromJSON(json.decode(response.body)['data']);
    } catch (e) {
      throw ('something wrong happened while updating user ** $e');
    }
  }
}
