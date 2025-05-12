import 'package:geolocator/geolocator.dart';

class Address {
  String? id;
  String? description;
  String? address;
  double? latitude;
  double? longitude;
  bool? isDefault;
  String? userId;
  Position? position;

  Address();

  Address.fromJSON(Map<String, dynamic> jsonMap) {
      id = jsonMap['id'].toString();
      description = (jsonMap['description'] != null
          ? jsonMap['description'].toString()
          : '');
      address = jsonMap['address'];
      latitude = jsonMap['latitude'];
      longitude = jsonMap['longitude'];
      isDefault = jsonMap['is_default'] ?? false;

  }

  Address copyWith({
    String? newAddress,
    String? userId,
  }) {
    Address address = Address();
    address.userId = userId ?? this.userId;
    address.id = id;
    address.description = description;
    address.address = newAddress ?? this.address;
    address.latitude = latitude;
    address.longitude = longitude;
    address.isDefault = isDefault;
    return address;
  }

  bool isUnknown() {
    return latitude == null || longitude == null;
  }

  Map toMap() {
    var map = <String, dynamic>{};
    map["id"] = id;
    map["description"] = description;
    map["address"] = address;
    map["latitude"] = latitude;
    map["longitude"] = longitude;
    map["is_default"] = isDefault;
    map["user_id"] = userId;
    return map;
  }
}
