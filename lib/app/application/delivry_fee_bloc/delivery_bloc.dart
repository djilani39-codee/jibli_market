import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/app/infrastructure/models/address.dart';

import '../../infrastructure/data_sources/remote_data_source/delivery_cost_remote_data_source.dart';
import '../location_bloc/location_bloc.dart';

part 'delivery_fee_state.dart';

class DeliveryFeeBloc extends Cubit<DeliveryState> {
  final DeliveryCostRemoteDataSource _deliveryCostRemoteDataSource;

  DeliveryFeeBloc(this._deliveryCostRemoteDataSource)
      : super(DeliveryState(
          locationState: DeliveryStates.initial,
        )) {}

  setFreeDelivery(bool isFreeDelivery) {
    emit(state.copyWith(isFreeDelivery: isFreeDelivery));
  }

  Address? address;

  getDeliveryFee(String id) async {
    emit(state.copyWith(locationState: DeliveryStates.loading));
    Address? address;
    final either = await getCurrentAddress();
    if (kDebugMode) {
      address = Address()
        ..latitude = 33.3948505
        ..longitude = 6.8610528;
    } else {
      address = either.fold(
        (failure) => null,
        (address) => address,
      );
    }
    try {
      if (address == null) {
        emit(state.copyWith(locationState: DeliveryStates.error));
        return;
      }
      final DeliveryInfo deliveryCost = await _deliveryCostRemoteDataSource
          .getDeliveryFee(id: id, address: address);

      emit(
        state.copyWith(
          locationState: DeliveryStates.loaded,
          deliveryinfo: deliveryCost,
        ),
      );
    } catch (e) {
      emit(state.copyWith(locationState: DeliveryStates.error));
    }
  }
}
