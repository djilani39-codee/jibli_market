import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/core/api_service.dart';
import 'package:market/core/helpers/base_state.dart';
import 'package:market/data/services/category/category_service/category_service.dart';
import 'package:market/models/address.dart';

import '../../../app/application/location_bloc/location_bloc.dart';
import '../../../app/infrastructure/data_sources/remote_data_source/delivery_cost_remote_data_source.dart';
import '../../../data/services/delivery_cost/delivery_cost_service.dart';
import '../../../models/market_category.dart';

class GetDeliveryFeeViewModel extends Cubit<BaseState<DeliveryFeeState>> {
  GetDeliveryFeeViewModel() : super(BaseState());

  fetchDeliveryFee({required String id}) {
    emit(state.copyWith(isLoading: true));
    apiInterceptor(
      apiCall: () async {
        final result = await getDeliveryFeeService(address: Address(), id: id);
        emit(state.copyWith(
            data: DeliveryFeeState(deliveryInfo: result), isSuccess: true));
      },
      orElse: (error) {
        emit(state.copyWith(exception: error));
      },
    );
  }

  setFreeDelivery() {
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
