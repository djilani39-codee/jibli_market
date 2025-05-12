import 'package:market/config/constants/url.dart';

class Media {
  String? id;
  String? name;
  String? url;
  String? thumb;
  String? icon;
  String? size;

  Media() {
    url = "${Url.baseUrl}images/image_default.png";
    thumb = "${Url.baseUrl}images/image_default.png";
    icon = "${Url.baseUrl}images/image_default.png";
  }

  Media.fromJSON(Map<String, dynamic> jsonMap) {
    try {
      id = jsonMap['id'].toString();
      name = jsonMap['name'];
      url = jsonMap['url'];
      thumb = jsonMap['thumb'];
      icon = jsonMap['icon'];
      size = jsonMap['formated_size'];
    } catch (e) {
      url = "${Url.baseUrl}images/image_default.png";
      thumb = "${Url.baseUrl}images/image_default.png";
      icon = "${Url.baseUrl}images/image_default.png";
    }
  }

  Map toMap() {
    var map = <String, dynamic>{};
    map["id"] = id;
    map["name"] = name;
    map["url"] = url;
    map["thumb"] = thumb;
    map["icon"] = icon;
    map["formated_size"] = size;
    return map;
  }

  @override
  bool operator ==(dynamic other) {
    return other.url == url;
  }

  @override
  int get hashCode => url.hashCode;

  @override
  String toString() {
    return toMap().toString();
  }
}
