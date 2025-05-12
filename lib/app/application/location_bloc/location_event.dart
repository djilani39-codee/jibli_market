part of 'location_bloc.dart';

abstract class LocationEvent {}

class OnLocationRequested extends LocationEvent {
  final bool isFreeDelivery;

  OnLocationRequested({this.isFreeDelivery = false});
}
