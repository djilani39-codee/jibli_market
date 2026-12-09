import 'gift.dart';

class WheelState {
  final bool active;
  final num points;
  final List<Reward> rewards;

  WheelState({required this.active, required this.points, this.rewards = const []});

  factory WheelState.fromJson(Map<dynamic, dynamic> json) {
    final rawRewards = json["rewards"];
    return WheelState(
      active: json["active"],
      points: json["points"],
      rewards: rawRewards is List
          ? rawRewards
              .whereType<Map>()
              .map((e) => Reward.fromServer(Map<String, dynamic>.from(e)))
              .toList()
          : const [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "active": active,
      "points": points,
    };
  }
}
