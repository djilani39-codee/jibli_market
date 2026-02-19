class DeliveryCost {
  // ignore: non_constant_identifier_names
  bool? free_delivery;

  // ignore: non_constant_identifier_names
  String? delivery_max_distance;

  // ignore: non_constant_identifier_names
  String? msg_out_max_delivery;

  List<DeliveryPrice>? prices;

  DeliveryCost();

  DeliveryCost.fromJson(Map<String, dynamic> json) {
    free_delivery = json['free_delivery'];
    delivery_max_distance = json['delivery_max_distance'].toString();
    msg_out_max_delivery = json['msg_out_max_delivery'];
    prices = json['delivery prices'] != null &&
            (json['delivery prices'] as List).isNotEmpty
        ? List.from(json['delivery prices'])
            .map((element) => DeliveryPrice.fromJson(element))
            .toSet()
            .toList()
        : [];
  }
}

class DeliveryPrice {
  String? from;
  String? to;
  String? price;

  DeliveryPrice();

  DeliveryPrice.fromJson(Map<String, dynamic> json) {
    from = json['from'].toString();
    to = json['to'].toString();
    price = json['price'].toString();
  }
}
