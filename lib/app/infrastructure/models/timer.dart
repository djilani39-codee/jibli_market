import 'package:easy_localization/easy_localization.dart';

class Timer {
  String? openingHour;
  String? openingMinute;
  String? closingHour;
  String? closingMinute;

  Timer();

  Timer.fromJson(Map<String, dynamic> map) {
    openingHour = map['openingHour'];
    openingMinute = map['openingMinute'];
    closingHour = map['closingHour'];
    closingMinute = map['closingMinute'];
  }

  Map<String, dynamic> toMap() {
    return {
      'openingHour': openingHour,
      'openingMinute': openingMinute,
      'closingHour': closingHour,
      'closingMinute': closingMinute,
    };
  }

  @override
  String toString() {
    return "${'from'.tr()}$openingHour:$openingMinute ${'to'.tr()}$closingHour:$closingMinute";
  }

  bool isOpen() {
    final hour = DateTime.now().hour;
    final minute = DateTime.now().minute;
    if (hour < int.parse(openingHour!) || hour > int.parse(closingHour!)) {
      return false;
    } else if (hour == int.parse(openingHour!)) {
      if (minute < int.parse(openingMinute!)) {
        return false;
      } else {
        return true;
      }
    } else if (hour == int.parse(closingHour!)) {
      if (minute > int.parse(closingMinute!)) {
        return false;
      } else {
        return true;
      }
    } else {
      return true;
    }
  }
}
