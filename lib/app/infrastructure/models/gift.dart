enum RewardType {
  discount,
  freeDelivery,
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

  @override
  String toString() => '$type  $value  $title';
}
