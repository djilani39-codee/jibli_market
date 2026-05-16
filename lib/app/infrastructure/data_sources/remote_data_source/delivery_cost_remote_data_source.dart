import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

import '../../../../models/address.dart';
import '../../../../models/delivery_price.dart';

// @lazySingleton
class DeliveryCostRemoteDataSource {
  final http.Client _client;

  DeliveryCostRemoteDataSource(this._client);

  Future<DeliveryCost> getDeliveryCost() async {
    final response = await _client
        .get(Uri.parse('https://foodwood.site/jibli/api/delivery_cost.php'));

    return DeliveryCost.fromJson(json.decode(response.body));
  }

  Future<DeliveryInfo> getDeliveryFee(
      {required String id, required Address address}) async {
    final uri = Uri.https('foodwood.site', '/jibli/api/markets.php', {
      'coordinates': '${address.latitude},${address.longitude}',
      'get': 'delivery_infos',
      'market_id': id.toString(),
    });
    final response = await _client.get(uri);

    return DeliveryInfo.fromJson(json.decode(response.body));
  }

  Future<List<DeliveryPrice>> getDeliveryPrices() async {
    final response = await _client
        .get(Uri.parse('https://foodwood.site/jibli/api/delivery_cost.php'));

    final parsed = json
        .decode(response.body)['delivery prices']
        .cast<Map<String, dynamic>>();
    return parsed
        .map<DeliveryPrice>((json) => DeliveryPrice.fromJson(json))
        .toList();
  }
}

class DeliveryInfo {
  final bool success;
  final String address;
  final double? distance;
  final int? deliveryFee;
  final String? mapLink;
  final String? plusCode;
  final String? messageAr;
  final String? messageEn;
  final String? messageFr;

  DeliveryInfo({
    required this.success,
    required this.address,
    required this.distance,
    required this.deliveryFee,
    required this.mapLink,
    required this.plusCode,
    required this.messageAr,
    required this.messageEn,
    required this.messageFr,
  });

  factory DeliveryInfo.fromJson(Map<String, dynamic> json) {
    return DeliveryInfo(
      success: json['success'] as bool,
      address: json['address'] != null ? json['address'] as String : '',
      distance: (json['distance'] as num?)?.toDouble(),
      deliveryFee: json['delivery_fee'] as int?,
      mapLink: json['map_link'] as String?,
      plusCode: json['plus_code'] as String?,
      messageAr: json['message_ar'] as String?,
      messageEn: json['message_en'] as String?,
      messageFr: json['message_fr'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'address': address,
      'distance': distance,
      'delivery_fee': deliveryFee,
      'map_link': mapLink,
      'plus_code': plusCode,
    };
  }
}
