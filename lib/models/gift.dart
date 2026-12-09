enum RewardType {
  discount,
  freeDelivery,
  gift,
}

class Reward {
  final RewardType? type;
  final int? value;
  final String? title;

  const Reward({
    this.type,
    this.value,
    this.title,
  });

  Map<String, dynamic> toJson() => {
        'type': type?.name,
        'value': value,
        'title': title,
      };

  factory Reward.fromJson(Map<String, dynamic> json) {
    final typeName = json['type']?.toString();
    RewardType? type;
    for (final t in RewardType.values) {
      if (t.name == typeName) {
        type = t;
        break;
      }
    }
    return Reward(
      type: type,
      value: int.tryParse(json['value']?.toString() ?? ''),
      title: json['title']?.toString(),
    );
  }

  @override
  String toString() => '$type  $value  $title';
}
