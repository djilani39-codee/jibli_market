import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:market/config/constants/url.dart';

import '../../models/market.dart';

@lazySingleton
class MarketRemoteDataSource {
  final http.Client _client;

  MarketRemoteDataSource(this._client);

  Future<List<Market>> getMarkets() async {
    final response =
        await _client.get(Uri.parse('${Url.apiBaseUrl}markets'));

    final parsed =
        json.decode(response.body)['data'].cast<Map<String, dynamic>>();

    List<Market> markets =
        parsed.map<Market>((json) => Market.fromJSON(json)).toList();
    return markets;
  }

  Future<Market> getMarket(String id) async {
    Uri uri = Uri.parse('${Url.apiBaseUrl}api/markets/$id');
    final response = await _client.get(uri);
    final parsed = (json.decode(response.body)['data']);
    final Market market = Market.fromJSON(parsed);
    return market;
  }


}
