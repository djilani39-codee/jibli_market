import 'package:easy_localization/easy_localization.dart';
import 'package:market/app/router.dart';
import 'package:market/models/product_order.dart';

import 'category.dart';
import 'market.dart';
import 'media.dart';
import 'option.dart';
import 'option_group.dart';

// class Offer {
//   String? id;
//   String? _name;
//   String? _name_en;
//   String? _name_ar;
//   double? price;
//   double? discountPrice;
//   Media? image;
//   Media? productImage;
//   String? _description;
//   String? _description_ar;
//   String? _description_en;
//   String? ingredients;
//   bool? deliverable;
//   Market? market;
//   Category? category;
//   List<Option>? options;
//   List<OptionGroup>? optionGroups;
//
//   Offer();
//
//
//   Offer.fromJSON(Map<String, dynamic> jsonMap) {
//     id = jsonMap['id'].toString();
//     _name = jsonMap['name'];
//     _name_ar = jsonMap['name_ar'];
//     _name_en = jsonMap['name_en'];
//     price = jsonMap['price'] != null ? jsonMap['price'].toDouble() : 0.0;
//
//     discountPrice = jsonMap['discount_price']?.toDouble();
//     _description = jsonMap['description'];
//     _description_en = jsonMap['description_en'];
//     _description_ar = jsonMap['description_ar'];
//     deliverable = jsonMap['deliverable'] ?? true;
//     market = Market.fromJSON(jsonMap['market']);
//     category = jsonMap['category'] != null
//         ? Category.fromJson(jsonMap['category'])
//         : Category.fromJson({});
//     // image =
//     //     jsonMap['media'] != null ? Media.fromJSON(jsonMap['media']) : Media();
//     productImage = jsonMap['media'] != null
//         ? Media.fromJSON(jsonMap['media'][0])
//         : Media();
//     options =
//         jsonMap['options'] != null && (jsonMap['options'] as List).isNotEmpty
//             ? List.from(jsonMap['options'])
//                 .map((element) => Option.fromJSON(element))
//                 .toSet()
//                 .toList()
//             : [];
//
//     optionGroups = jsonMap['option_groups'] != null &&
//             (jsonMap['option_groups'] as List).isNotEmpty
//         ? List.from(jsonMap['option_groups'])
//             .map((element) => OptionGroup.fromJSON(element))
//             .toSet()
//             .toList()
//         : [];
//   }
//
//   String productName(BuildContext context) {
//     if (context.locale == const Locale('ar')) {
//       return _name_ar ?? _name!;
//     } else if (context.locale == const Locale('en')) {
//       return _name_en ?? _name!;
//     } else {
//       return _name ?? '';
//     }
//   }
//
//   static String productDescription(BuildContext context, Offer product) {
//     if (context.locale == const Locale('ar')) {
//       return product._description_ar ?? product._description!;
//     } else if (context.locale == const Locale('en')) {
//       return product._description_en ?? product._description!;
//     } else {
//       return product._description ?? '';
//     }
//   }
//
//   static String descriptionString(Offer product, BuildContext context) {
//     final description = product._description;
//     try {
//       if (context.locale == const Locale('ar')) {
//         return productDescription(context, product);
//       } else {
//         return productDescription(context, product);
//       }
//     } catch (e) {
//       return '';
//     }
//   }
//
//   Map toMap() {
//     var map = <String, dynamic>{};
//     map["id"] = id;
//     map["name"] = _name;
//     map["price"] = price;
//     map["discountPrice"] = discountPrice;
//     map["description"] = _description;
//     map["market"] = market?.toMap();
//     return map;
//   }
//
//   @override
//   bool operator ==(dynamic other) {
//     return other.id == id;
//   }
//
//   @override
//   int get hashCode => id.hashCode;
// }

class Offer {
  final String id;

  final String? name;
  final String? nameAr;
  final String? nameEn;

  final double price;
  final double? discountPrice;

  /// Delivery price attached to an offer by the markets endpoint.
  ///
  /// A value of `0` means this offer comes with free delivery. The field is
  /// only sent with banner offers, so it stays `null` for regular products.
  final double? deliveryPrice;

  final String? description;
  final String? descriptionAr;
  final String? descriptionEn;

  final bool deliverable;

  final Media? productImage;
  final Market? market;
  final Category? category;

  final List<Option> options;
  final List<OptionGroup> optionGroups;

  const Offer({
    required this.id,
    required this.price,
    this.name,
    this.nameAr,
    this.nameEn,
    this.discountPrice,
    this.deliveryPrice,
    this.description,
    this.descriptionAr,
    this.descriptionEn,
    this.deliverable = true,
    this.productImage,
    this.market,
    this.category,
    this.options = const [],
    this.optionGroups = const [],
  });

  // =========================
  // 🧩 From JSON
  // =========================
  factory Offer.fromJson(Map<String, dynamic> json) {
    return Offer(
      id: json['id'].toString(),
      name: json['name'],
      nameAr: json['name_ar'],
      nameEn: json['name_en'],
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      discountPrice: (json['discount_price'] as num?)?.toDouble(),
      deliveryPrice: double.tryParse(json['delivery_price']?.toString() ?? ''),
      description: json['description'],
      descriptionAr: json['description_ar'],
      descriptionEn: json['description_en'],
      deliverable: json['deliverable'] ?? true,
      market: json['market'] != null
          ? Market.fromJSON(safeMap(json['market']))
          : null,
      category: json['category'] != null
          ? Category.fromJson(safeMap(json['category']))
          : null,
      productImage: (json['media'] is List && json['media'].isNotEmpty)
          ? Media.fromJSON(safeMap((json['media'] as List).first))
          : null,
      options: (json['options'] as List?)
              ?.map((e) => Option.fromJSON(safeMap(e)))
              .toList() ??
          const [],
      optionGroups: (json['option_groups'] as List?)
              ?.map((e) => OptionGroup.fromJSON(safeMap(e)))
              .toList() ??
          const [],
    );
  }

  // =========================
  // 🌍 Localization helpers
  // =========================
  String _currentLangCode() {
    final context = rootNavigatorKey.currentContext;
    return context?.locale.languageCode ?? 'en';
  }

  String get localizedName {
    switch (_currentLangCode()) {
      case 'ar':
        return nameAr ?? name ?? '';
      case 'en':
        return nameEn ?? name ?? '';
      default:
        return name ?? '';
    }
  }

  String get localizedDescription {
    switch (_currentLangCode()) {
      case 'ar':
        return descriptionAr ?? description ?? '';
      case 'en':
        return descriptionEn ?? description ?? '';
      default:
        return description ?? '';
    }
  }

  // =========================
  // 🧮 Helpers
  // =========================
  bool get hasDiscount => discountPrice != null && discountPrice! < price;

  double get finalPrice => hasDiscount ? discountPrice! : price;

  /// Whether the markets endpoint attached a delivery price to this offer.
  ///
  /// The offer may be free (`0`) or use a fixed custom delivery price.
  bool get hasDeliveryOffer => deliveryPrice != null;

  /// Whether this offer ships with free delivery (delivery price is zero).
  bool get hasFreeDelivery => deliveryPrice != null && deliveryPrice! <= 0;

  // =========================
  // 🔁 copyWith
  // =========================
  Offer copyWith({
    String? id,
    String? name,
    String? nameAr,
    String? nameEn,
    double? price,
    double? discountPrice,
    double? deliveryPrice,
    String? description,
    String? descriptionAr,
    String? descriptionEn,
    bool? deliverable,
    Media? productImage,
    Market? market,
    Category? category,
    List<Option>? options,
    List<OptionGroup>? optionGroups,
  }) {
    return Offer(
      id: id ?? this.id,
      name: name ?? this.name,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      price: price ?? this.price,
      discountPrice: discountPrice ?? this.discountPrice,
      deliveryPrice: deliveryPrice ?? this.deliveryPrice,
      description: description ?? this.description,
      descriptionAr: descriptionAr ?? this.descriptionAr,
      descriptionEn: descriptionEn ?? this.descriptionEn,
      deliverable: deliverable ?? this.deliverable,
      productImage: productImage ?? this.productImage,
      market: market ?? this.market,
      category: category ?? this.category,
      options: options ?? this.options,
      optionGroups: optionGroups ?? this.optionGroups,
    );
  }

  toJson() {
    return {
      "id": id,
      "name": name,
      "name_ar": nameAr,
      "name_en": nameEn,
      "price": price,
      "discount_price": discountPrice,
      "delivery_price": deliveryPrice,
      "description": description,
      "description_ar": descriptionAr,
      "description_en": descriptionEn,
      "deliverable": deliverable,
      "product_image": productImage?.toJson(),
      "market": market?.toJson(),
      "category": category?.toJson(),
      "options": options.map((e) => e.toJson()).toList(),
      "option_groups": optionGroups.map((e) => e.toJson()).toList(),
    };
  }

  // =========================
  // ⚖ Equality
  // =========================
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Offer && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
