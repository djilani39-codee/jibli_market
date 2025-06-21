import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:market/app/infrastructure/models/product.dart';

import 'media.dart';

class Category {
  String? id;
  String? _name;
  String? _name_en;
  String? _name_ar;
  Media? image;
  String? order_by;
  List<Offer>? foods;

  Category();

  Category.fromJSON(Map<String, dynamic> jsonMap) {
    try {
      id = jsonMap['id'].toString();
      _name = jsonMap['name'];
      _name_ar = jsonMap['name_ar'];
      _name_en = jsonMap['name_en'];
      order_by = jsonMap['order_by'];
      image = jsonMap['media'] != null && (jsonMap['media'] as List).isNotEmpty
          ? Media.fromJSON(jsonMap['media'][0])
          : Media();
      foods = [];
    } catch (e) {
      id = '';
      _name = '';
      image = Media();
    }
  }

  String categoryName(BuildContext context) {
    try {
      if (context.locale == const Locale('ar')) {
        return _name_ar ?? _name ?? "";
      } else if (context.locale == const Locale('en')) {
        return _name_en ?? _name ?? "";
      } else {
        return _name ?? '';
      }
    }
    catch (e) {

      return '';
    }
    if (context.locale == const Locale('ar')) {
      return _name_ar ?? _name ?? "";
    } else if (context.locale == const Locale('en')) {
      return _name_en ?? _name ?? "";
    } else {
      return _name ?? '';
    }
  }
}
