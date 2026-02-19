class WheelState {
  final bool active;
  final num points;

  WheelState({required this.active, required this.points});

  factory WheelState.formJson(Map<String, dynamic> json) {
    return WheelState(active: json["active"], points: json["points"]);
  }

  Map<String, dynamic> toJson() {
    return {
      "active": active,
      "points": points,
    };
  }
}
