import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

import '../../../../core/constants/url.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../models/settings.dart';

// @lazySingleton
class SettingsRemoteDataSource {
  final http.Client _client;

  SettingsRemoteDataSource(this._client);

  Future<Settings> getSettings() async {
    const String url = '${Url.apiBaseUrl}settings';
    try {
      final response = await http.get(Uri.parse(url),
          headers: {HttpHeaders.contentTypeHeader: 'application/json'});

      return Settings.fromJSON(json.decode(response.body)['data']);
    } catch (e) {
      throw ServerException('');
    }
  }
}
