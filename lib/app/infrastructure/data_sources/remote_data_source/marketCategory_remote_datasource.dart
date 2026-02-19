import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../models/address.dart';
import '../../../../models/market_category.dart';
import '../../../../models/wheel_state.dart';
import '../../../locator.dart';
import '../../repositories/marketCategory_repository.dart';

// @lazySingleton
class MarketCategoryRemoteDataSource {
  final http.Client _client;

  MarketCategoryRemoteDataSource(this._client, this._secureStorage);

  final FlutterSecureStorage _secureStorage;

  Future<ResponseMarketCategory> getCategories({Address? address}) async {
    final uri = Uri.https('foodwood.site', '/jibli/api/markets.php', {
      if (address != null)
        'coordinates': '${address.latitude},${address.longitude}',
    });

    final response = await _client.get(
      uri,
      headers: {
        HttpHeaders.contentTypeHeader: 'application/json;charset=utf-8',
      },
    );
    final res = json.decode(utf8.decode(response.bodyBytes));
    if (!res['success']) {
      throw AppClosedException(res['message']);
    }

    final parsed = json.decode(utf8.decode(response.bodyBytes));
    try {
      final wheelState = WheelState.formJson(
          json.decode(utf8.decode(response.bodyBytes))["wheel_of_fortune"]);
      sl<SettingsRepository>().wheelState.value = wheelState;
      sl<SettingsRepository>().phoneNumber.value =
          json.decode(utf8.decode(response.bodyBytes))["admin_phone"];
      // saveWheelState(wheelState);
    } catch (e) {
      if (kDebugMode) {
        print("error in wheel state");
      }
    }

    return ResponseMarketCategory.fromJson(parsed);
  }

// Future<void> saveWheelState(WheelState state) async {
//   await _secureStorage.write(
//     key: Keys.WheelPoints,
//     value: state.serialize(),
//     aOptions: const AndroidOptions(encryptedSharedPreferences: true),
//   );
// }
//
// Future<void> saveAdminPhone(String phone) async {
//   await _secureStorage.write(
//     key: Keys.AdminPhone,
//     value: phone,
//     aOptions: const AndroidOptions(encryptedSharedPreferences: true),
//   );
// }
}
