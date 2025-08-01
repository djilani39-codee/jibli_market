import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:market/app/infrastructure/models/timer.dart';

import 'media.dart';

class Market {
  String? id;
  String? _name;
  String? _nameAr;
  String? _nameEn;
  Media? image;
  String? address;
  String? addressEn;
  String? addressAr;
  String? description;
  String? information;
  String? latitude;
  String? longitude;
  bool? closed;
  double? distance;
  double? deliveryFee;
  double? serviceFee;

  Market(
      this.id,
      this._name,
      this._nameAr,
      this._nameEn,
      this.image,
      this.address,
      this.addressEn,
      this.addressAr,
      this.description,
      this.information,
      this.latitude,
      this.longitude,
      this.closed,
      this.deliveryFee,
      this.serviceFee,
      this.distance);

  Market.fromJSON(Map<String, dynamic> jsonMap) {
    try {
      id = jsonMap['id'].toString();
      _name = jsonMap['name'] ?? '';
      _nameAr = jsonMap['name_ar'] ?? '';
      _nameEn = jsonMap['name_en'] ?? '';
      deliveryFee = jsonMap['delivery_fee'] != null
          ? double.parse(jsonMap['delivery_fee'].toString())
          : 0.0;

      serviceFee = jsonMap['service_fee'] != null
          ? double.parse(jsonMap['service_fee'].toString())
          : 0.0;
      address = jsonMap['address'] ?? '';
      addressEn = jsonMap['address_en'] ?? '';
      addressAr = jsonMap['address_ar'] ?? '';
      description = jsonMap['description'] ?? '';
      // description =
      //     '[{"openingHour" : "10", "openingMinute" : "30" ,"closingHour" : "12","closingMinute" : "30"},{"openingHour" : "14", "openingMinute" : "00" ,"closingHour" : "21","closingMinute" : "25"}]';
      information = jsonMap['information'] ?? '';
      latitude = jsonMap['latitude'] ?? '';
      longitude = jsonMap['longitude'] ?? '';
      closed = jsonMap['closed'] ?? '';
      distance = jsonMap['distance'] != null
          ? double.parse(jsonMap['distance'].toString())
          : 0.0;
      image =
          jsonMap['image'] != null ? Media.fromJSON(jsonMap['image']) : Media();
    } catch (e) {
      id = '';
      _name = '';
      image = Media();
      address = '';
      description =
          '[{"openingHour" : "10", "openingMinute" : "00" ,"closingHour" : "12","closingMinute" : "00"},{"openingHour" : "12", "openingMinute" : "00" ,"closingHour" : "22","closingMinute" : "00"}]';
      information = '';
      latitude = '0';
      longitude = '0';
      closed = false;
      distance = 0.0;
    }
  }

  String marketName(BuildContext context) {
    if (context.locale == const Locale('ar')) {
      return _nameAr ?? _name!;
    } else if (context.locale == const Locale('en')) {
      return _nameEn ?? _name!;
    } else {
      return _name ?? '';
    }
  }

  String marketDesc(BuildContext context) {
    if (context.locale == const Locale('ar')) {
      return addressAr ?? '';
    } else if (context.locale == const Locale('en')) {
      return addressEn ?? '';
    } else {
      return address ?? '';
    }
  }

  String getDescFormatted(String str) {
    try {
      const start = '*';
      const end = '**';
      final startIndex = str.indexOf(start);

      final endIndex = str.indexOf(end, startIndex + start.length);
      return str.substring(startIndex + start.length, endIndex);
    } catch (e) {
      return '[{"openingHour" : "10", "openingMinute" : "00" ,"closingHour" : "12","closingMinute" : "00"},{"openingHour" : "12", "openingMinute" : "00" ,"closingHour" : "22","closingMinute" : "00"}]';
    }
  }

  bool isMarketOpen(String desc) {
    final parsed =
        json.decode(getDescFormatted(desc)).cast<Map<String, dynamic>>();
    final times = parsed.map<Timer>((json) => Timer.fromJson(json)).toList();

    bool open = false;
    for (Timer timer in times) {
      if (timer.isOpen()) {
        open = true;
      }
    }
    return open && !closed!;
  }

  bool isOpen() {
    bool open = false;
    for (Timer timer in workingTimes) {
      if (timer.isOpen()) {
        open = true;
      }
    }
    return open && !closed!;
  }

  List<Timer> get workingTimes {
    final parsed = json
        .decode(getDescFormatted(description!))
        .cast<Map<String, dynamic>>();
    final times = parsed.map<Timer>((json) => Timer.fromJson(json)).toList();
    return times;
  }

  String workingTimeString() {
    String times = '';
    if (workingTimes.length == 1) {
      for (var time in workingTimes) {
        times = time.toString();
      }
    } else {
      for (var time in workingTimes) {
        times = '${times + time.toString()} \n';
      }
    }
    return times;
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': _name,
      'latitude': latitude,
      'longitude': longitude,
      'distance': distance,
      'description': description,
    };
  }
}
