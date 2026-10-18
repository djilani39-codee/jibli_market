import 'package:market/models/payment.dart';
import 'package:market/models/user.dart';

import 'address.dart';
import 'order_status.dart';
import 'product_order.dart';

class OrderM {
  String? id;
  List<ProductOrder>? productOrders;
  OrderStatus? orderStatus;
  double? deliveryFee;
  double? serviceFee;
  bool? active;
  DateTime? dateTime;
  User? user;
  String? hint;
  String? clientHint;
  Payment? payment;
  Address? deliveryAddress;
  double? total;
  String? date;
  String? time;

  OrderM();

  OrderM.fromJSON(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'].toString();
    deliveryFee = jsonMap['delivery_fee'] != null
        ? jsonMap['delivery_fee'].toDouble()
        : 0.0;
    serviceFee = jsonMap['service_fee'] != null
        ? jsonMap['service_fee'].toDouble()
        : 0.0;
    active = jsonMap['active'] ?? false;

    clientHint =
        jsonMap['client_hint'] != null ? jsonMap['client_hint'].toString() : '';
    orderStatus =
        jsonMap['order_status_id'] != null && jsonMap['status'] != null
            ? OrderStatus(
                id: jsonMap['order_status_id'].toString(),
                status: jsonMap['status'].toString(),
              )
            : OrderStatus.fromJSON({});
    dateTime = (jsonMap['updated_at'] != null)
        ? DateTime.parse(jsonMap['updated_at'])
        : null;
    date = jsonMap['date'];
    time = jsonMap['time'];
    user = jsonMap['user'] != null
        ? User.fromJson(jsonMap['user'])
        : User.fromJson({});
    hint = jsonMap['hint'] != null ? jsonMap['hint'].toString() : '';
    deliveryAddress = jsonMap['delivery_address'] != null
        ? Address.fromJSON(jsonMap['delivery_address'])
        : Address.fromJSON({});
    payment = jsonMap['payment'] != null
        ? Payment.fromJSON(jsonMap['payment'])
        : Payment.fromJSON({});
    total =
        jsonMap['paid_cash'] != null ? jsonMap['paid_cash'].toDouble() : 0.0;
    productOrders = jsonMap['product_orders'] != null
        ? List.from(jsonMap['product_orders'])
            .map((element) => ProductOrder.fromJSON(element))
            .toList()
        : [];
  }

  Map toMap() {
    var map = <String, dynamic>{};
    map["id"] = id;
    map["user_id"] = user?.id;
    map["order_status_id"] = orderStatus?.id;
    map["delivery_fee"] = deliveryFee;
    map["service_fee"] = serviceFee;
    map['hint'] = hint;
    map['client_hint'] = clientHint;
    map["products"] = productOrders?.map((element) => element.toMap()).toList();
    map["payment"] = payment?.toMap();
    if (!deliveryAddress!.isUnknown()) {
      map["delivery_address_id"] = deliveryAddress?.id;
    }
    return map;
  }
}

class OrderResponse {
  OrderM? data;
  final bool? success;
  final bool more;

  OrderResponse({this.data, this.more = false, this.success});

  factory OrderResponse.fromJSON(Map<String, dynamic> jsonMap) {
    return OrderResponse(
      data: jsonMap['data'] != null ? OrderM.fromJSON(jsonMap['data']) : null,
      more: jsonMap['more'] ?? false,
      success: jsonMap['success'] ?? false,
    );
  }
}

class HistoryOrderResponse {
  List<OrderM>? data;
  final bool? success;
  final bool more;

  HistoryOrderResponse({this.data, this.more = false, this.success});

  factory HistoryOrderResponse.fromJSON(Map<String, dynamic> jsonMap) {
    return HistoryOrderResponse(
      data: jsonMap['data'] != null
          ? List.from(jsonMap['data'])
          .map((element) => OrderM.fromJSON(element))
          .toList()
          : [],      more: jsonMap['more'] ?? false,
      success: jsonMap['success'] ?? false,
    );
  }
}
