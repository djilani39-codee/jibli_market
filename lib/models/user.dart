import 'dart:convert';

import 'package:market/models/wheel_state.dart';

enum UserState { available, away, busy }

// class User {
//   String? id;
//   String? name;
//   String? email;
//   String? password;
//   String? apiToken;
//   String? address;
//   String? phone;
//
//   User({
//     this.name,
//     this.email,
//     this.password,
//     this.id,
//     this.phone,
//     this.apiToken,
//     this.address,
//   });
//
//   User.fromJSON(Map<String, dynamic> jsonMap) {
//     id = jsonMap['id'].toString();
//     name = jsonMap['name'] ?? '';
//     email = jsonMap['email'] ?? '';
//     apiToken = jsonMap['api_token'];
//     try {
//       phone = jsonMap['custom_fields']['phone']['value'];
//     } catch (e) {
//       phone = jsonMap['phone'];
//     }
//     try {
//       address = jsonMap['custom_fields']['address']['view'];
//     } catch (e) {
//       address = '0';
//     }
//   }
//
//   Map<String, dynamic> toMap(User user) {
//     final map = <String, dynamic>{};
//     map["id"] = user.id;
//     map["email"] = user.email;
//     map["name"] = user.name;
//     map["password"] = user.password;
//     map["api_token"] = user.apiToken;
//     map["phone"] = user.phone;
//     map["address"] = user.address;
//     return map;
//   }
//
// }
class User {
  final String? id;
  final String? name;
  final String? email;
  final String? password;
  final String? apiToken;
  final String? address;
  final String? phone;

  const User({
    this.id,
    this.name,
    this.email,
    this.password,
    this.apiToken,
    this.address,
    this.phone,
  });

  /// ========================
  /// 🔄 FROM JSON
  /// ========================
  factory User.fromJson(Map<dynamic, dynamic> json) {
    final customFields = json['custom_fields'] as Map<dynamic, dynamic>?;

    return User(
      id: json['id']?.toString(),
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      apiToken: json['api_token'],
      phone: customFields?['phone']?['value'] ?? json['phone'],
      address: customFields?['address']?['view'] ?? json['address'],
    );
  }

  /// ========================
  /// 📦 TO MAP
  /// ========================
  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "email": email,
      "name": name,
      if (password != null) "password": password,
      "api_token": apiToken,
      "phone": phone,
      "address": address,
    };
  }

  /// ========================
  /// 🧠 COPY WITH (مهم جدًا)
  /// ========================
  User copyWith({
    String? id,
    String? name,
    String? email,
    String? password,
    String? apiToken,
    String? address,
    String? phone,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      apiToken: apiToken ?? this.apiToken,
      address: address ?? this.address,
      phone: phone ?? this.phone,
    );
  }
}

extension Serialize on User {
  String serialize() => json.encode(toMap());
}

extension WheelSerialize on WheelState {
  String serialize() => json.encode(toJson());
}

extension Deserialize on User {
  User deserialize(json) => User.fromJson(jsonDecode(json));
}

extension WheelDeserialize on WheelState {
  WheelState deserialize(json) => WheelState.fromJson(jsonDecode(json));
}

class OtpResource {
  final bool success;
  final String? code;
  final int? length;

  OtpResource({
    required this.success,
    required this.code,
    required this.length,
  });

  factory OtpResource.fromJson(Map<String, dynamic> json) {
    return OtpResource(
      success: json['success'],
      code: json['code'],
      length: json['length'],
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
