import 'dart:convert';

import 'package:market/app/infrastructure/models/wheel_state.dart';

enum UserState { available, away, busy }

class User {
  String? id;
  String? name;
  String? email;
  String? password;
  String? apiToken;
  String? address;
  String? phone;

  User({
    this.name,
    this.email,
    this.password,
    this.id,
    this.phone,
    this.apiToken,
    this.address,
  });

  User.fromJSON(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'].toString();
    name = jsonMap['name'] ?? '';
    email = jsonMap['email'] ?? '';
    apiToken = jsonMap['api_token'];
    try {
      phone = jsonMap['custom_fields']['phone']['value'];
    } catch (e) {
      phone = jsonMap['phone'];
    }
    try {
      address = jsonMap['custom_fields']['address']['view'];
    } catch (e) {
      address = '0';
    }
  }

  Map<String, dynamic> toMap(User user) {
    final map = <String, dynamic>{};
    map["id"] = user.id;
    map["email"] = user.email;
    map["name"] = user.name;
    map["password"] = user.password;
    map["api_token"] = user.apiToken;
    map["phone"] = user.phone;
    map["address"] = user.address;
    return map;
  }
}

extension Serialize on User {
  String serialize() => json.encode(toMap(this));
}

extension WheelSerialize on WheelState {
  String serialize() => json.encode(toJson());
}

extension Deserialize on User {
  User deserialize(json) => User.fromJSON(jsonDecode(json));
}

extension WheelDeserialize on WheelState {
  WheelState deserialize(json) => WheelState.formJson(jsonDecode(json));
}

class OtpResource {
  final bool success;
  final String code;
  final int length;

  OtpResource({
    required this.success,
    required this.code,
    required this.length,
  });

  factory OtpResource.fromJson(Map<String, dynamic> json) {
    return OtpResource(
      success: json['success'] as bool,
      code: json['code'] as String,
      length: json['length'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'code': code,
      'length': length,
    };
  }
}
