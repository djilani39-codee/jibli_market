import 'dart:math';

import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoder2/geocoder2.dart';
import 'package:geolocator/geolocator.dart';
import 'package:injectable/injectable.dart';
import 'package:market/app/infrastructure/models/address.dart';
import 'package:market/app/infrastructure/models/failure.dart';

import '../../infrastructure/data_sources/remote_data_source/delivery_cost_remote_data_source.dart';
import '../../infrastructure/models/delivery_price.dart';
import '../../infrastructure/models/market.dart';

part 'location_event.dart';

part 'location_state.dart';

@injectable
class LocationBloc extends Bloc<LocationEvent, LocationState> {
  static late Market market;

  final DeliveryCostRemoteDataSource _deliveryCostRemoteDataSource;

  LocationBloc(this._deliveryCostRemoteDataSource)
      : super(LocationState(
          locationState: LocationStates.initial,
          locationPermission: LocationPermission.denied,
          deliveryFee: 0,
        )) {
    on<OnLocationRequested>((event, emit) async {
      emit(state.copyWith(locationState: LocationStates.loading));
      try {
        final deliveryCost =
            await _deliveryCostRemoteDataSource.getDeliveryCost();

        final either = await getCurrentAddress();

        either.fold(
          (failure) =>
              emit(state.copyWith(locationState: LocationStates.error)),
          (address) async {
            var deliveryFee =
                getDeliveryPrice(address, market, deliveryCost.prices!);
            if (event.isFreeDelivery || deliveryCost.free_delivery!) {
              deliveryFee = 0;
            }
            emit(state.copyWith(
              locationState: LocationStates.loaded,
              address: address,
              deliveryFee: deliveryFee,
            ));
          },
        );
      } catch (e) {
        emit(state.copyWith(locationState: LocationStates.error));
      }
    });
  }

  int getDeliveryPrice(Address currentAddress, Market market,
      List<DeliveryPrice> deliveryPrices) {
    int cost = -1;
    var distance = distanceBetween(
      currentAddress.latitude!,
      currentAddress.longitude!,
      double.parse(market.latitude!),
      double.parse(market.longitude!),
    );

    for (var deliveryPrice in deliveryPrices) {
      if (distance >= double.parse(deliveryPrice.from!) &&
          distance <= double.parse(deliveryPrice.to!)) {
        cost = int.parse(deliveryPrice.price!);
      }
    }
    return cost;
  }

  double distanceBetween(
    double startLatitude,
    double startLongitude,
    double endLatitude,
    double endLongitude,
  ) {
    var earthRadius = 6378137.0;
    var dLat = _toRadians(endLatitude - startLatitude);
    var dLon = _toRadians(endLongitude - startLongitude);

    var a = pow(sin(dLat / 2), 2) +
        pow(sin(dLon / 2), 2) *
            cos(_toRadians(startLatitude)) *
            cos(_toRadians(endLatitude));
    var c = 2 * asin(sqrt(a));

    return (earthRadius * c) / 1000;
  }

  static _toRadians(double degree) {
    return degree * pi / 180;
  }
}

Future<Either<Failure, Address>> getCurrentAddress() async {
  final permission = await checkPermission();
  if (!permission) {
    return Left(PermissionFailure(''));
  }
  try {
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    GeoData geoData = await Geocoder2.getDataFromCoordinates(
        latitude: position.latitude,
        longitude: position.longitude,
        googleMapApiKey: "AIzaSyDDtCbWd0nfW9mT7ls4K1GePOWFavRVEcQ");
    Address address = Address();
    address.latitude = position.latitude;
    address.longitude = position.longitude;
    address.description = geoData.toString();
    address.address =
        '${geoData.state} , ${geoData.city}  ,${geoData.streetNumber}';
    return Right(address);
  } catch (e) {
    return Left(ServerFailure(''));
  }
}

Future<bool> checkPermission() async {
  try {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      Geolocator.openLocationSettings();
    }
    LocationPermission permission = await Geolocator.requestPermission();

    if (permission == LocationPermission.denied) {
      return false;
    } else if (permission == LocationPermission.deniedForever) {
      Geolocator.openLocationSettings();

      return false;
    } else {
      return true;
    }
  } catch (e) {
    return false;
  }
}
