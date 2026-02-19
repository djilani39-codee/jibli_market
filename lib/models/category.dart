// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:market/models/product.dart';
//
// import 'media.dart';
//
// class Category {
//   final String id;
//   final String? name;
//    final String? nameEn;
//    final String? nameAr;
//   Media? image;
//   String? orderBy;
//   List<Offer>? foods;
//
//   Category();
//
//   Category.fromJSON(Map<String, dynamic> jsonMap) {
//     try {
//       id = jsonMap['id'].toString();
//       _name = jsonMap['name'];
//       _name_ar = jsonMap['name_ar'];
//       _name_en = jsonMap['name_en'];
//       order_by = jsonMap['order_by'];
//       image = jsonMap['media'] != null && (jsonMap['media'] as List).isNotEmpty
//           ? Media.fromJSON(jsonMap['media'][0])
//           : Media();
//       foods = [];
//     } catch (e) {
//       id = '';
//       _name = '';
//       image = Media();
//     }
//   }
//
//   String categoryName(BuildContext context) {
//     try {
//       if (context.locale == const Locale('ar')) {
//         return _name_ar ?? _name ?? "";
//       } else if (context.locale == const Locale('en')) {
//         return _name_en ?? _name ?? "";
//       } else {
//         return _name ?? '';
//       }
//     }
//     catch (e) {
//
//       return '';
//     }
//     if (context.locale == const Locale('ar')) {
//       return _name_ar ?? _name ?? "";
//     } else if (context.locale == const Locale('en')) {
//       return _name_en ?? _name ?? "";
//     } else {
//       return _name ?? '';
//     }
//   }
// }
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:market/app/router.dart';
import 'package:market/models/product.dart';

import 'media.dart';

class Category {
  final String id;
  final String? name;
  final String? nameEn;
  final String? nameAr;
  final Media image;
  final String? orderBy;
  final List<Offer> foods;

  Category({
    required this.id,
    this.name,
    this.nameEn,
    this.nameAr,
    Media? image,
    this.orderBy,
    List<Offer>? foods,
  })  : image = image ?? Media.empty(),
        foods = foods ?? [];

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id']?.toString() ?? '',
      name: json['name'],
      nameAr: json['name_ar'],
      nameEn: json['name_en'],
      orderBy: json['order_by'],
      image: json['media'] != null &&
              json['media'] is List &&
              (json['media'] as List).isNotEmpty
          ? Media.fromJSON(json['media'][0])
          : null,
    );
  }

  // String categoryName(BuildContext context) {
  //   final lang = context.locale.languageCode;
  //
  //   if (lang == 'ar') {
  //     return nameAr ?? name ?? '';
  //   } else if (lang == 'en') {
  //     return nameEn ?? name ?? '';
  //   }
  //   return name ?? '';
  // }
  String get nam => rootNavigatorKey.currentContext!.locale.languageCode == 'ar'
      ? nameAr ?? nameEn ?? name ?? ""
      : nameEn ?? nameAr ?? name ?? "";

  Category copyWithFoods(List<Offer> foods) {
    return Category(
      id: id,
      name: name,
      nameEn: nameEn,
      nameAr: nameAr,
      image: image,
      orderBy: orderBy,
      foods: foods,
    );
  }
  toJson() {
    return {
      'id': id,
      'name': name,
      'name_ar': nameAr,
      'name_en': nameEn,
      'order_by': orderBy,
      'media': image.toJson(),
    };
  }
}
