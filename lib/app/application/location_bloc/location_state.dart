part of 'location_bloc.dart';

enum LocationStates {
  initial,
  loading,
  loaded,
  error,
}

class LocationState {
  final LocationStates locationState;
  final Address? address;
  final LocationPermission locationPermission;
  final int deliveryFee;

  LocationState({
    required this.locationState,
    required this.locationPermission,
    required this.deliveryFee,
    this.address,
  });

  LocationState copyWith({
    LocationStates? locationState,
    Address? address,
    LocationPermission? locationPermission,
    int? deliveryFee,
  }) =>
      LocationState(
          locationState: locationState ?? this.locationState,
          locationPermission: locationPermission ?? this.locationPermission,
          address: address ?? this.address,
          deliveryFee: deliveryFee ?? this.deliveryFee);
}
