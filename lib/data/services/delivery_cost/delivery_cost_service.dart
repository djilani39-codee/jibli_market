import 'package:dio/dio.dart';
import 'package:market/app/locator.dart';
import 'package:market/core/custom_interceptor.dart';

import '../../../app/infrastructure/data_sources/remote_data_source/delivery_cost_remote_data_source.dart';
import '../../../models/address.dart';
import '../../../models/delivery_price.dart';
import '../../../models/market_category.dart';

Future<DeliveryInfo> getDeliveryFeeService(
    {required String id, required Address address}) async {
  final dio = Dio(BaseOptions(baseUrl: 'https://foodwood.site/jibli/api/'))
    ..interceptors.addAll([CustomInterceptor(), prettryLogger]);
  final response = await dio.get(
    "markets.php",
    queryParameters: {
      "coordinates": '${address.latitude},${address.longitude}',
      "get": 'delivery_infos',
      "market_id": id.toString(),
    },
  );

  return DeliveryInfo.fromJson(response.data);
}

Future<List<DeliveryPrice>> getDeliveryPricesService() async {
  final dio = Dio(BaseOptions(baseUrl: 'https://foodwood.site/jibli/api/'));
  final response = await dio.get(
    "delivery_cost.php",
  );

  final parsed = response.data['delivery prices'].cast<Map<String, dynamic>>();
  return parsed
      .map<DeliveryPrice>((json) => DeliveryPrice.fromJson(json))
      .toList();
}
