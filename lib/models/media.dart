
import '../core/constants/url.dart';

class Media {
  final String id;
  final String name;
  final String url;
  final String thumb;
  final String icon;
  final String size;

  static String get _defaultImage =>
      "${Url.baseUrl}images/image_default.png";

  Media({
    required this.id,
    required this.name,
    required this.url,
    required this.thumb,
    required this.icon,
    required this.size,
  });

  /* ================= Default ================= */

  factory Media.empty() {
    return Media(
      id: '',
      name: '',
      url: _defaultImage,
      thumb: _defaultImage,
      icon: _defaultImage,
      size: '',
    );
  }

  /* ================= From JSON ================= */

  factory Media.fromJSON(Map<String, dynamic> json) {
    return Media(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      url: json['url']?.toString() ?? _defaultImage,
      thumb: json['thumb']?.toString() ?? _defaultImage,
      icon: json['icon']?.toString() ?? _defaultImage,
      size: json['formated_size']?.toString() ?? '',
    );
  }

  /* ================= Local Storage ================= */

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "url": url,
      "thumb": thumb,
      "icon": icon,
      "formated_size": size,
    };
  }

  /* ================= API ================= */

  Map<String, dynamic> toMap() => toJson();

  /* ================= Equality ================= */

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is Media && runtimeType == other.runtimeType && url == other.url;

  @override
  int get hashCode => url.hashCode;

  @override
  String toString() => toJson().toString();
}
