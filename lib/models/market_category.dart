import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:market/core/exceptions/exceptions.dart';
import 'package:market/models/product.dart';

import 'market.dart';

class MarketCategory {
  String? id;
  String? _name;
  String? _nameEn;
  String? _nameAr;
  String? description;
  List<Market>? markets;

  MarketCategory.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    _name = json['name'];
    _nameEn = json['name_en'];
    _nameAr = json['name_ar'];
    description = json['description'];
    markets = json['markets'] != null && (json['markets'] as List).isNotEmpty
        ? List.from(json['markets'] as Iterable)
            .map((element) => Market.fromJSON(element))
            .toSet()
            .toList()
        : [];
  }

  String name(BuildContext context) {
    if (context.locale == const Locale('ar')) {
      return _nameAr ?? _name!;
    } else if (context.locale == const Locale('en')) {
      return _nameEn ?? _name!;
    } else {
      return _name! ?? '';
    }
  }

  String coverUrl() {
    const start = '>';
    const end = '<';
    final startIndex = description!.indexOf(start);

    final endIndex = description!.indexOf(end, startIndex + start.length);
    return description!.substring(startIndex + start.length, endIndex);
  }
}

class ResponseMarketCategory {
  final List<MarketCategory> data;
  final List<Offer> offres;
  final ErrorHelper? helper;

  ResponseMarketCategory({
    required this.data,
    required this.offres,
    this.helper,
  });

  factory ResponseMarketCategory.fromJson(Map<String, dynamic> json) {
    return ResponseMarketCategory(
      data: (json['data'] as List?)
              ?.map((e) => MarketCategory.fromJson(e))
              .toList() ??
          [],
      offres:
          (json['offres'] as List?)?.map((e) => Offer.fromJson(e)).toList() ??
              [],
      helper: json["success"] == false ? ErrorHelper.fromJson(json) : null,
    );
  }
}

class ErrorHelper {
  final String? message;
  final bool? success;
  final Exceptions? exceptions;

  ErrorHelper({
    this.message,
    this.exceptions,
    this.success,
  });

  factory ErrorHelper.fromJson(Map<String, dynamic> json) {
    return ErrorHelper(
      message: json["message"],
      success: json["success"],
      exceptions: Exceptions.other(
        json["message"],
      ),
    );
  }
}
