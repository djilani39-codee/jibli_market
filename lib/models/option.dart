
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'media.dart';

class Option {
  final String id;
  final String optionGroupId;
  final String name;
  final String nameEn;
  final String nameAr;
  final double price;
  final Media image;
  final String description;
  bool checked;

  Option({
    required this.id,
    required this.optionGroupId,
    required this.name,
    required this.nameEn,
    required this.nameAr,
    required this.price,
    required this.image,
    required this.description,
    this.checked = false,
  });

  /* ================= From JSON (API / Local) ================= */

  factory Option.fromJSON(Map<String, dynamic> json) {
    return Option(
      id: json['id']?.toString() ?? '',
      optionGroupId: json['option_group_id']?.toString() ?? '0',
      name: json['name']?.toString() ?? '',
      nameEn: json['name_en']?.toString() ?? '',
      nameAr: json['name_ar']?.toString() ?? '',
      price: (json['price'] ?? 0).toDouble(),
      description: json['description']?.toString() ?? '',
      checked: json['checked'] ?? false,
      image: (json['media'] is List && json['media'].isNotEmpty)
          ? Media.fromJSON(json['media'][0])
          : Media.empty(),
    );
  }

  /* ================= Local Storage ================= */

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "option_group_id": optionGroupId,
      "name": name,
      "name_en": nameEn,
      "name_ar": nameAr,
      "price": price,
      "description": description,
      "checked": checked,
      "media": image.toJson(),
    };
  }

  /* ================= API Payload ================= */

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "price": price,
      "description": description,
    };
  }

  /* ================= Helpers ================= */

  String localizedName(Locale locale) {
    if (locale.languageCode == 'ar') {
      return nameAr.isNotEmpty ? nameAr : name;
    }
    if (locale.languageCode == 'en') {
      return nameEn.isNotEmpty ? nameEn : name;
    }
    return name;
  }

  Option copyWith({
    bool? checked,
  }) {
    return Option(
      id: id,
      optionGroupId: optionGroupId,
      name: name,
      nameEn: nameEn,
      nameAr: nameAr,
      price: price,
      image: image,
      description: description,
      checked: checked ?? this.checked,
    );
  }

  /* ================= Equality ================= */

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is Option && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
