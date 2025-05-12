import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:market/config/constants/url.dart';
import 'package:market/config/error/exceptions.dart';

import '../../models/order.dart' as o;
import '../../models/order_status.dart';
import '../../models/user.dart';

@lazySingleton
class OrderRemoteDataSource {
  final http.Client _client;

  OrderRemoteDataSource(
    this._client,
  );

  Future<List<o.Order>> getOrders(User user) async {
    final String apiToken = 'api_token=${user.apiToken}&';
    final String url =
        '${Url.apiBaseUrl}orders?${apiToken}with=user;productOrders;productOrders.product;productOrders.options;orderStatus&search=user.id:${user.id}&searchFields=user.id:=&orderBy=id&sortedBy=desc';
    try {
      final response = await _client.get(Uri.parse(url));
      final parsed =
          json.decode(response.body)['data'].cast<Map<String, dynamic>>();

      return parsed.map<o.Order>((json) => o.Order.fromJSON(json)).toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  Future<int> addOrder({
    required o.Order order,
    required User user,
  }) async {
    if (user.apiToken == null) {
      return 0;
    }
    order.user = user;
    final String apiToken = 'api_token=${user.apiToken}';
    final String url = '${Url.apiBaseUrl}orders?$apiToken';
    Map params = order.toMap();
    final response = await _client.post(
      Uri.parse(url),
      headers: {HttpHeaders.contentTypeHeader: 'application/json'},
      body: json.encode(params),
    );
    return response.statusCode;
  }

  Future<List<OrderStatus>> getOrderStatus(User user) async {
    if (user.apiToken == null) {
      return [];
    }
    final String apiToken = 'api_token=${user.apiToken}';
    final String url = '${Url.apiBaseUrl}order_statuses?$apiToken';

    final response = await _client.get(Uri.parse(url));
    final parsed =
        json.decode(response.body)['data'].cast<Map<String, dynamic>>();
    return parsed
        .map<OrderStatus>((json) => OrderStatus.fromJSON(json))
        .toList();
  }
}
