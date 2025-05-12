import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:market/config/constants/url.dart';
import 'package:market/config/error/exceptions.dart';

import '../../models/product.dart';

@lazySingleton
class ProductRemoteDataSource {
  final http.Client _client;

  ProductRemoteDataSource(this._client);

  Future<List<Product>> getProducts({
    required String market,
    required String category,
  }) async {
    Uri uri = Uri.parse('${Url.apiBaseUrl}products/categories');
    Map<String, dynamic> query = {
      'with': 'market;category;options;productReviews',
      'search': 'market_id:$market',
      'searchFields': 'market_id:=',
    };

    query['categories[]'] = category;

    uri = uri.replace(queryParameters: query);
    try {
      final response = await _client.get(uri);
      final parsed =
          json.decode(response.body)['data'].cast<Map<String, dynamic>>();
      return parsed.map<Product>((json) => Product.fromJSON(json)).toList();
    } catch (e) {
      throw ServerException('');
    }
  }

  Future<List<Product>> getFeaturedProductsOfMarket(
      {required String marketId}) async {
    Uri uri = Uri.parse('${Url.apiBaseUrl}products');
    uri = uri.replace(queryParameters: {
      'with': 'category;options;productReviews',
      'search': 'market_id:$marketId;featured:1',
      'searchFields': 'market_id:=;featured:=',
      'searchJoin': 'and',
    });
    try {
      final response = await _client.get(uri);
      final parsed =
          json.decode(response.body)['data'].cast<Map<String, dynamic>>();
      return parsed.map<Product>((json) => Product.fromJSON(json)).toList();
    } catch (e) {
      throw ServerException('');
    }
  }

  Future<Product> getProduct(String productId) async {
    Uri uri = Uri.parse('${Url.apiBaseUrl}products/$productId');
    try {
      final response = await _client.get(uri);
      Product.fromJSON(json.decode(response.body)['data']).toMap();
      return Product.fromJSON(json.decode(response.body)['data']);
    } catch (e) {
      throw ServerException('');
    }
  }

  Future<List<Product>> getOffers() async {
    Uri uri = Uri.parse('${Url.apiBaseUrl}products');
    Map<String, dynamic> queryParams = {};
    queryParams['search'] = 'category_id:22';
    queryParams['with'] = 'market';
    uri = uri.replace(queryParameters: queryParams);
    try {
      final response = await _client.get(uri);
      final parsed =
          json.decode(response.body)['data'].cast<Map<String, dynamic>>();
      return parsed.map<Product>((json) => Product.fromJSON(json)).toList();
    } catch (e) {
      throw ServerException('');
    }
  }
}
