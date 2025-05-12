part of 'delivery_bloc.dart';

enum DeliveryStates {
  initial,
  loading,
  loaded,
  error,
}

class DeliveryState {
  final DeliveryStates locationState;
  final DeliveryInfo? deliveryinfo;
  final bool isFreeDelivery;

  DeliveryState({
    required this.locationState,
    this.deliveryinfo,
    this.isFreeDelivery = false,
  });

  DeliveryState copyWith({
    DeliveryStates? locationState,
    DeliveryInfo? deliveryinfo,
    bool? isFreeDelivery,
  }) =>
      DeliveryState(
        locationState: locationState ?? this.locationState,
        deliveryinfo: deliveryinfo ?? this.deliveryinfo,
        isFreeDelivery: isFreeDelivery ?? this.isFreeDelivery,
      );

  /// overide == operator
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is DeliveryState &&
        other.locationState == locationState &&
        other.deliveryinfo == deliveryinfo &&
        other.isFreeDelivery == isFreeDelivery;
  }

  /// overide hashCode
  @override
  int get hashCode =>
      locationState.hashCode ^ deliveryinfo.hashCode ^ isFreeDelivery.hashCode;
}
