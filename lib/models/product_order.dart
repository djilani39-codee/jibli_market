import 'package:market/models/product.dart';

import 'option.dart';

class ProductOrder {
  final String id;
  final double price;
  final double quantity;
  final List<Option> options;
  final Offer product;
  final DateTime dateTime;

  ProductOrder({
    required this.id,
    required this.price,
    required this.quantity,
    required this.options,
    required this.product,
    required this.dateTime,
  });

  /* ================= JSON (Local / API Read) ================= */

  factory ProductOrder.fromJSON(Map<String, dynamic> json) {
    return ProductOrder(
      id: json['id']?.toString() ?? '',
      price: (json['price'] ?? 0).toDouble(),
      quantity: (json['quantity'] ?? 0).toDouble(),
      product: json['product'] != null
          ? Offer.fromJson(safeMap(json['product']))
          : Offer.fromJson({}),
      options: (json['options'] as List? ?? [])
          .map((e) => Option.fromJSON(safeMap(e)))
          .toList(),
      dateTime: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at']) ?? DateTime.now()
          : DateTime.now(),
    );
  }
  /* ================= JSON (Local Storage) ================= */

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "price": price,
      "quantity": quantity,
      "product": product.toJson(),
      "options": options.map((e) => e.toJson()).toList(),
      "updated_at": dateTime.toIso8601String(),
    };
  }

  /* ================= API Payload ================= */

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "price": price,
      "quantity": quantity,
      "product_id": product.id,
      "options": options.map((e) => e.id).toList(),
    };
  }

  /* ================= Helpers ================= */

  double get total => price * quantity;

  ProductOrder copyWith({
    double? price,
    double? quantity,
    List<Option>? options,
  }) {
    return ProductOrder(
      id: id,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      options: options ?? this.options,
      product: product,
      dateTime: DateTime.now(),
    );
  }
}

extension CartTotal on List<ProductOrder> {
  double getTotalPrice() {
    return fold(0, (sum, item) => sum + item.total);
  }
}

Map<String, dynamic> safeMap(dynamic value) {
  if (value is Map) {
    return Map<String, dynamic>.from(value);
  }
  return <String, dynamic>{};
}
