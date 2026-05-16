import 'package:dio/dio.dart';
import 'package:market/core/custom_interceptor.dart';
import 'package:market/data/local_data_source/auth_data_source.dart';
import 'package:market/models/order.dart';
import 'package:market/models/user.dart';

import '../../../app/locator.dart';
import '../../../core/constants/url.dart';
import '../../../models/address.dart';
import '../../../models/gift.dart';
import '../../../models/market_category.dart';
import '../../../models/order_status.dart';
import '../../../models/payment.dart';
import '../../../models/product_order.dart';

Future<Address> addAddressService({
  required Address address,
  required User user,
}) async {
  final dio = Dio(
    BaseOptions(baseUrl: 'https://foodwood.site/jibli/public/api/'),
  )..interceptors.addAll([
      CustomInterceptor(),
      prettryLogger,
    ]);
  final response = await dio.post("delivery_addresses",
      data: address
          .copyWith(
              userId: user.id!,
              newAddress:
                  'Latitude : ${address.latitude} , Longitude : ${address.longitude}, Address : ${address.address}')
          .toMap());

  return Address.fromJSON(response.data['data']);
}
