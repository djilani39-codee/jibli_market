class WheelState {
  final bool active;
  final num points;

  WheelState({required this.active, required this.points});

  factory WheelState.fromJson(Map<dynamic, dynamic> json) {
    return WheelState(
      active: json["active"],
      points: json["points"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "active": active,
      "points": points,
    };
  }
}
