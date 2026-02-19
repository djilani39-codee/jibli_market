import 'package:dio/dio.dart';

import '../../../../app/locator.dart';
import '../../../../models/address.dart';
import '../../../../models/category.dart';
import '../../../../models/market_category.dart';
import '../../../../models/product.dart';

Future<List<Category>> getCategoriesService({
  required String marketId,
}) async {
  final response = await sl<Dio>().get(
    "/api/categories",
    queryParameters: {
      "market_id": marketId,
    },
  );

  final categories = (response.data["data"] as List)
      .map<Category>((e) => Category.fromJson(e))
      .toList();

  final categoriesWithProducts = await Future.wait(
    categories.map((category) async {
      final products = await getProducts(
        market: marketId,
        category: category.id!,
      );

      return category.copyWithFoods(products);
    }),
  );

  return categoriesWithProducts;
}

// final uri = Uri.https('foodwood.site', '/jibli/api/markets.php', {
//   if (address != null)
//     'coordinates': '${address.latitude},${address.longitude}',
// });
Future<ResponseMarketCategory> getMarketsCategoriesService(
    {required Address? address}) async {
  final dio = Dio(
    BaseOptions(baseUrl: 'https://foodwood.site/jibli/api/'),
  );
  final response = await dio.get(
    "markets.php",
    queryParameters: {
      if (address != null)
        "coordinates": '${address.latitude},${address.longitude}',
    },
  );
  return ResponseMarketCategory.fromJson(response.data);
}

Future<List<Offer>> getProducts({
  required String market,
  required String category,
}) async {
  final dio = sl<Dio>();

  final response = await dio.get(
    'api/products/categories',
    queryParameters: {
      'with': 'market;category;options;productReviews',
      'search': 'market_id:$market',
      'searchFields': 'market_id:=',
      'categories[]': [category],
    },
  );

  final data = response.data['data'] as List;
  return data.map((e) => Offer.fromJson(e)).toList();
}
