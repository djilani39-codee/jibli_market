import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';

import 'category.dart';
import 'market.dart';
import 'media.dart';
import 'option.dart';
import 'option_group.dart';

class Product {
  String? id;
  String? _name;
  String? _name_en;
  String? _name_ar;
  double? price;
  double? discountPrice;
  Media? image;
  String? _description;
  String? _description_ar;
  String? _description_en;
  String? ingredients;
  bool? deliverable;
  Market? market;
  Category? category;
  List<Option>? options;
  List<OptionGroup>? optionGroups;

  Product();

  Product.fromJSON(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'].toString();
    _name = jsonMap['name'];
    _name_ar = jsonMap['name_ar'];
    _name_en = jsonMap['name_en'];
    price = jsonMap['price'] != null ? jsonMap['price'].toDouble() : 0.0;

    discountPrice = jsonMap['discount_price'] != null
        ? jsonMap['discount_price'].toDouble()
        : null;
    _description = jsonMap['description'];
    _description_en = jsonMap['description_en'];
    _description_ar = jsonMap['description_ar'];
    deliverable = jsonMap['deliverable'] ?? true;
    market = Market.fromJSON(jsonMap['market']);
    category = jsonMap['category'] != null
        ? Category.fromJSON(jsonMap['category'])
        : Category.fromJSON({});
    image = jsonMap['media'] != null && (jsonMap['media'] as List).isNotEmpty
        ? Media.fromJSON(jsonMap['media'][0])
        : Media();
    options =
        jsonMap['options'] != null && (jsonMap['options'] as List).isNotEmpty
            ? List.from(jsonMap['options'])
                .map((element) => Option.fromJSON(element))
                .toSet()
                .toList()
            : [];

    optionGroups = jsonMap['option_groups'] != null &&
            (jsonMap['option_groups'] as List).isNotEmpty
        ? List.from(jsonMap['option_groups'])
            .map((element) => OptionGroup.fromJSON(element))
            .toSet()
            .toList()
        : [];
  }


  String productName(BuildContext context) {
    if (context.locale == const Locale('ar')) {
      return _name_ar ?? _name!;
    } else if (context.locale == const Locale('en')) {
      return _name_en ?? _name!;
    } else {
      return _name ?? '';
    }
  }

  static String productDescription(BuildContext context, Product product) {
    if (context.locale == const Locale('ar')) {
      return product._description_ar ?? product._description!;
    } else if (context.locale == const Locale('en')) {
      return product._description_en ?? product._description!;
    } else {
      return product._description ?? '';
    }
  }

  static String descriptionString(Product product, BuildContext context) {
    final description = product._description;
    try {
      if (context.locale == const Locale('ar')) {
        return productDescription(context, product);
      } else {
        return productDescription(context, product);
      }
    } catch (e) {
      return '';
    }
  }

  Map toMap() {
    var map = <String, dynamic>{};
    map["id"] = id;
    map["name"] = _name;
    map["price"] = price;
    map["discountPrice"] = discountPrice;
    map["description"] = _description;
    map["market"] = market?.toMap();
    return map;
  }

  @override
  bool operator ==(dynamic other) {
    return other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
