import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show compute;

import '../../../../app/locator.dart';
import '../../../../core/constants/app_version.dart';
import '../../../../core/custom_interceptor.dart';
import '../../../../models/address.dart';
import '../../../../models/category.dart';
import '../../../../models/delivery_company.dart';
import '../../../../models/market_category.dart';
import '../../../../models/product.dart';
import '../../../local_data_source/local_data_source.dart';
import '../../../local_data_source/locale_data_keys.dart';

Future<List<Category>> getCategoriesService({
  required String marketId,
}) async {
  final response = await sl<Dio>().get(
    '/api/categories',
    queryParameters: {
      'market_id': marketId,
    },
  );

  final categories = (response.data['data'] as List)
      .map<Category>((e) => Category.fromJson(e))
      .toList();

  const concurrency = 2;

  final result = <Category>[];

  for (var i = 0; i < categories.length; i += concurrency) {
    final batch = categories.skip(i).take(concurrency);

    final categoriesWithProducts = await Future.wait(
      batch.map((category) async {
        final products = await getProducts(
          market: marketId,
          category: category.id,
        );

        return category.copyWithFoods(products);
      }),
    );

    result.addAll(categoriesWithProducts);
  }

  return result;
}

Future<List<Offer>> getProducts(
    {required String market, required String category}) async {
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

  // لو الداتا صغيرة، compute نفسه عنده overhead (فتح isolate).
  // نحط threshold بسيط باش نتفادى overhead على قوائم صغيرة.
  if (data.length < 50) {
    return _parseOffers(data);
  }

  return compute(_parseOffers, data);
}

// top-level function — لازم تكون خارج الكلاس أو static
List<Offer> _parseOffers(List<dynamic> data) {
  return data.map((e) => Offer.fromJson(e)).toList();
}

Future<ResponseMarketCategory> getMarketsCategoriesService(
    {required Address? address}) async {
  final dio = Dio(
    BaseOptions(baseUrl: 'https://foodwood.site/jibli/api/'),
  )..interceptors.addAll([
      CustomInterceptor(),
      prettryLogger,
    ]);
  final response = await dio.get(
    "markets.php",
    queryParameters: {
      'app_vc': AppVersion.code,
      if (address != null)
        "coordinates": '${address.latitude},${address.longitude}',
    },
  );
  if (response.data["wheel_of_fortune"] != null) {
    sl<LocalDataSource>().setValue(
        LocaleDataKeys.wheel_of_fortune, response.data["wheel_of_fortune"]);
  }
  DeliveryCompanies.update(response.data["delivery_companies"]);
  if (response.data["admin_phone"] != null) {
    sl<LocalDataSource>()
        .setValue(LocaleDataKeys.admin_phone, response.data["admin_phone"]);
  }

  return ResponseMarketCategory.fromJson(response.data);
}
