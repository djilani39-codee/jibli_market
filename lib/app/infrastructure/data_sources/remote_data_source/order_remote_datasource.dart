import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

import '../../../../core/constants/url.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../models/order.dart' as o;
import '../../../../models/order_status.dart';
import '../../../../models/user.dart';

// @lazySingleton
class OrderRemoteDataSource {
  final http.Client _client;

  OrderRemoteDataSource(
    this._client,
  );

  Future<o.OrderResponse> getOrders(User user, {int page = 1}) async {
    final String url =
        'https://foodwood.site/jibli/api/orders.php?user_id=${user.id}&api_token=${user.apiToken}&page=$page';
    https: //foodwood.site/jibli/public/api/orders.php?user_id=5228&api_token=LRwtQSmO2AeyFaXUp6m4WHlxnMIpeKNaQm4hlI8mc9Ba4QaPuT7jzA8w7blM
    try {
      final response = await _client.get(Uri.parse(url));
      final decodedBody = utf8.decode(latin1.encode(response.body));
      final parsed = json.decode(decodedBody);

// الآن تمرره لـ OrderResponse:
      return o.OrderResponse.fromJSON(parsed);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  Future<int> addOrder({
    required o.OrderM order,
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
