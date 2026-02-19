import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:market/app/infrastructure/models/user.dart';
import 'package:market/models/address.dart';

import '../../../../core/constants/url.dart';
import '../../../../models/user.dart';

// @lazySingleton
class AddressRemoteDataSource {
  final http.Client client;

  AddressRemoteDataSource(this.client);

  Future<List<Address>> getUserAddresses(User user) async {
    final String apiToken = 'api_token=${user.apiToken}&';
    final String url =
        '${Url.apiBaseUrl}delivery_addresses?$apiToken&search=user_id:${user.id}&searchFields=user_id:=&orderBy=updated_at&sortedBy=desc';
    final response = await client.get(Uri.parse(url));
    final parsed =
        json.decode(response.body)['data'].cast<Map<String, dynamic>>();
    return parsed.map<Address>((json) => Address.fromJSON(json)).toList();
  }

  Future<Address> addAddress({
    required Address address,
    required User user,
  }) async {
    final String apiToken = 'api_token=${user.apiToken}';

    final String url = '${Url.apiBaseUrl}delivery_addresses?$apiToken';

    final response = await client.post(
      Uri.parse(url),
      headers: {HttpHeaders.contentTypeHeader: 'application/json'},
      body: json.encode(address
          .copyWith(
            userId: user.id!,
            newAddress:
                'Latitude : ${address.latitude} , Longitude : ${address.longitude}, Address : ${address.address}',
          )
          .toMap()),
    );
    return Address.fromJSON(json.decode(response.body)['data']);
  }
}
