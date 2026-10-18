import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/core/helpers/base_state.dart';
import 'package:market/core/controllers/location_controller.dart';
import 'package:market/core/api_service.dart';

import '../../../app/infrastructure/data_sources/remote_data_source/delivery_cost_remote_data_source.dart';
import '../../../app/locator.dart';
import '../../../data/services/delivery_cost/delivery_cost_service.dart';

class GetDeliveryFeeViewModel extends Cubit<BaseState<DeliveryFeeState>> {
  GetDeliveryFeeViewModel() : super(BaseState());

  Future<void> fetchDeliveryFee(
      {required String id, required String? offerId}) async {
    emit(state.copyWith(isLoading: true));
    apiInterceptor(
      apiCall: () async {
        final address = await sl<LocationController>().getCurrentAddress();
        if (address != null) {
          final result = await getDeliveryFeeService(
            address: address,
            id: id,
            offerId: offerId,
          );
          emit(state.copyWith(
              data: DeliveryFeeState(deliveryInfo: result), isSuccess: true));
        } else {
          emit(state.copyWith(isSuccess: false));
        }
      },
      orElse: (error) {
        emit(state.copyWith(exception: error, isSuccess: false));
      },
    );
  }

  void setFreeDelivery() {
    emit(state.copyWith(
        data: state.data?.copyWith(freeDelivery: true), isSuccess: true));
  }
}

class DeliveryFeeState {
  final DeliveryInfo? deliveryInfo;
  final bool freeDelivery;

  DeliveryFeeState({required this.deliveryInfo, this.freeDelivery = false});

  copyWith({DeliveryInfo? deliveryInfo, bool? freeDelivery}) =>
      DeliveryFeeState(
        deliveryInfo: deliveryInfo ?? this.deliveryInfo,
        freeDelivery: freeDelivery ?? this.freeDelivery,
      );
}
