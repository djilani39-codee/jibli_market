
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'media.dart';

class Option {
  String? id;
  String? optionGroupId;
  String? _name;
  String? _name_en;
  String? _name_ar;
  double? price;
  Media? image;
  String? description;
  bool? checked;

  Option();

  Option.fromJSON(Map<String, dynamic> jsonMap) {
    try {
      id = jsonMap['id'].toString();
      optionGroupId = jsonMap['option_group_id'] != null
          ? jsonMap['option_group_id'].toString()
          : '0';
      _name = jsonMap['name'].toString();
      _name_en = jsonMap['name_en'].toString();
      _name_ar = jsonMap['name_ar'].toString();
      price = jsonMap['price'] != null ? jsonMap['price'].toDouble() : 0;
      description = jsonMap['description'];
      checked = false;
      image = jsonMap['media'] != null && (jsonMap['media'] as List).isNotEmpty
          ? Media.fromJSON(jsonMap['media'][0])
          : Media();
    } catch (e) {
      id = '';
      optionGroupId = '0';
      _name = '';
      price = 0.0;
      description = '';
      checked = false;
      image = Media();
    }
  }

  String optionName(BuildContext context){
    if (context.locale == const Locale('ar')) {
      return _name_ar ?? _name!;
    } else if (context.locale == const Locale('en')) {
      return _name_en ?? _name!;
    } else {
      return _name ?? '';
    }
  }

  Map toMap() {
    var map = <String, dynamic>{};
    map["id"] = id;
    map["name"] = _name;
    map["price"] = price;
    map["description"] = description;
    return map;
  }

  @override
  bool operator ==(dynamic other) {
    return other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
