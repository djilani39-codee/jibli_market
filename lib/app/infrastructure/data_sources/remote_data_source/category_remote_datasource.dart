import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:market/config/constants/url.dart';
import 'package:market/config/error/exceptions.dart';

import '../../models/category.dart';

@lazySingleton
class CategoryRemoteDataSource {
  final http.Client _client;

  CategoryRemoteDataSource(this._client);

  Future<List<Category>> getCategories({
    required String market,
  }) async {
    try {
      Uri uri = Uri.parse('${Url.apiBaseUrl}categories');
      Map<String, dynamic> queryParams = {'market_id': market};
      uri = uri.replace(queryParameters: queryParams);
      final response = await _client.get(uri);
      final parsed =
          json.decode(response.body)['data'].cast<Map<String, dynamic>>();
      return parsed.map<Category>((json) => Category.fromJSON(json)).toList();
    } catch (e) {
      throw ServerException('');
    }
  }
}
