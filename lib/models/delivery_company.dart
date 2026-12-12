class DeliveryCompany {
  final String id;
  final String name;
  final String? phone;
  final double latitude;
  final double longitude;
  final double deliveryRange;

  const DeliveryCompany({
    required this.id,
    required this.name,
    this.phone,
    required this.latitude,
    required this.longitude,
    this.deliveryRange = 0,
  });

  factory DeliveryCompany.fromJson(Map<String, dynamic> json) {
    return DeliveryCompany(
      id: json['id'].toString(),
      name: (json['name_ar'] ?? json['name'] ?? '').toString(),
      phone: json['phone']?.toString(),
      latitude: double.tryParse(json['latitude']?.toString() ?? '') ?? 0,
      longitude: double.tryParse(json['longitude']?.toString() ?? '') ?? 0,
      deliveryRange:
          double.tryParse(json['delivery_range']?.toString() ?? '') ?? 0,
    );
  }

  /// Delivery range in km. A company without its own range uses 8 km.
  double get effectiveRange => deliveryRange > 0 ? deliveryRange : 8;
}

/// Delivery companies sent by `markets.php` in `delivery_companies`.
class DeliveryCompanies {
  static List<DeliveryCompany> current = const [];

  /// Company chosen for the current order, cleared after the order succeeds.
  static DeliveryCompany? selected;

  static void update(dynamic raw) {
    current = raw is List
        ? raw
            .whereType<Map>()
            .map((e) => DeliveryCompany.fromJson(Map<String, dynamic>.from(e)))
            .where((c) => c.latitude != 0 || c.longitude != 0)
            .toList()
        : const [];
  }
}
