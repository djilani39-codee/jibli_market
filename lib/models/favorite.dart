import 'option.dart';
import 'product.dart';

class Favorite {
  String? id;
  Offer? product;
  List<Option>? options;
  String? userId;

  Favorite();

  Favorite.fromJSON(Map<String, dynamic> jsonMap) {
    try {
      id = jsonMap['id'] != null ? jsonMap['id'].toString() : null;
      product = jsonMap['product'] != null
          ? Offer.fromJson(jsonMap['product'])
          : Offer.fromJson({});
      options = jsonMap['options'] != null
          ? List.from(jsonMap['options'])
              .map((element) => Option.fromJSON(element))
              .toList()
          : null;
    } catch (e) {
      id = '';
      product = Offer.fromJson({});
      options = [];
    }
  }

  Map toMap() {
    var map = <String, dynamic>{};
    map["id"] = id;
    map["product_id"] = product!.id;
    map["user_id"] = userId;
    map["options"] = options!.map((element) => element.id).toList();
    return map;
  }
}
