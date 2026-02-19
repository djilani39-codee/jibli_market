class OptionGroup {
  final String id;
  final String name;

  OptionGroup({
    required this.id,
    required this.name,
  });

  /* ================= From JSON ================= */

  factory OptionGroup.fromJSON(Map<String, dynamic> json) {
    return OptionGroup(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
    );
  }

  /* ================= Local / API ================= */

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
    };
  }

  Map<String, dynamic> toMap() => toJson();

  /* ================= Equality ================= */

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is OptionGroup &&
              runtimeType == other.runtimeType &&
              id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => toJson().toString();
}
