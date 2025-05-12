import 'package:market/app/infrastructure/models/product.dart';

import 'option.dart';

class ProductOrder {
  String? id;
  double? price;
  double? quantity;
  List<Option>? options;
  Product? product;

  DateTime? dateTime;

  ProductOrder({
    this.id,
    this.price,
    this.quantity,
    this.options,
    this.product,

    this.dateTime,
  });

  ProductOrder.fromJSON(Map<String, dynamic> jsonMap) {
    try {
      id = jsonMap['id'].toString();
      price = jsonMap['price'] != null ? jsonMap['price'].toDouble() : 0.0;
      quantity =
          jsonMap['quantity'] != null ? jsonMap['quantity'].toDouble() : 0.0;
      product = jsonMap['product'] != null
          ? Product.fromJSON(jsonMap['product'])
          : Product.fromJSON({});
      dateTime = DateTime.parse(jsonMap['updated_at']);

      options = jsonMap['options'] != null
          ? List.from(jsonMap['options'])
              .map((element) => Option.fromJSON(element))
              .toList()
          : [];
    } catch (e) {
      id = '';
      price = 0.0;
      quantity = 0.0;
      product = Product.fromJSON({});
      dateTime = DateTime(0);
      options = [];
    }
  }

  Map toMap() {
    var map = <String, dynamic>{};
    map["id"] = id;
    map["price"] = price;
    map["quantity"] = quantity;
    map["product_id"] = product?.id!;

    map["options"] = options?.map((element) => element.id).toList();
    return map;
  }
}

extension GetTotal on List<ProductOrder> {
  double getTotalPrice() {
    double total = 0;
    for (var i = 0; i < length; i++) {
      total = total + (this[i].price! * this[i].quantity!);
    }
    return total;
  }
}
