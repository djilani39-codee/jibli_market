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
import '../adress/address_service.dart';

Future<HistoryOrderResponse> fetchHistoryOrders({required int page}) async {
  final dio = Dio(
    BaseOptions(baseUrl: 'https://foodwood.site/jibli/api/'),
  )..interceptors.addAll([
      CustomInterceptor(),
      prettryLogger,
    ]);
  final response = await dio.get("orders.php", queryParameters: {"page": page});
  return HistoryOrderResponse.fromJSON(response.data);
}

Future<OrderResponse?> addOrderService({
  required List<ProductOrder> products,
  required Address address,
  required double deliveryFee,
  Reward? reward,
  String? note,
  required double serviceFee,
}) async {
  final dio = Dio(
    BaseOptions(baseUrl: 'https://foodwood.site/jibli/public/api/'),
  )..interceptors.addAll([
      CustomInterceptor(),
      prettryLogger,
    ]);
  late List<OrderStatus> orderStatus;
  late Address currentAddress;
  final user = sl<AuthUtils>().getUser(parser: User.fromJson);

  orderStatus = await getOrderStatus(user!);
  currentAddress = await addAddressService(user: user, address: address);
  final newOrder = OrderM();
  newOrder.dateTime = DateTime.now();
  newOrder.clientHint = note;
  newOrder.productOrders = products;
  newOrder.orderStatus = orderStatus[0];
  newOrder.user = user;
  newOrder.deliveryAddress = currentAddress;
  newOrder.active = false;
  if (reward != null && reward.value != null) {
    reward.value == 1000
        ? newOrder.hint = 'توصيل مجاني'
        : newOrder.hint = '${reward.value.toString()}  تخفيض بقيمة ';
  } else {
    newOrder.hint = '';
  }
  newOrder.payment = Payment('Cash on Delivery');
  newOrder.deliveryFee = deliveryFee;
  newOrder.serviceFee = serviceFee;

  final response = await dio.post(
    "orders",
    data: newOrder.toMap(),
  );
  return OrderResponse.fromJSON(response.data);
}

Future<List<OrderStatus>> getOrderStatus(User user) async {
  final dio = Dio(
    BaseOptions(baseUrl: 'https://foodwood.site/jibli/public/api/'),
  )..interceptors.addAll([
      CustomInterceptor(),
      prettryLogger,
    ]);
  final response = await dio.get("order_statuses");
  final parsed = response.data['data'].cast<Map<String, dynamic>>();
  return parsed.map<OrderStatus>((json) => OrderStatus.fromJSON(json)).toList();
}
