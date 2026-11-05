import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/core/api_service.dart';
import 'package:market/core/helpers/base_state.dart';
import 'package:market/data/services/orders/order_service.dart';

import '../../../models/address.dart';
import '../../../models/gift.dart';
import '../../../models/order.dart';
import '../../../models/product_order.dart';

class AddOrderVm extends Cubit<BaseState<OrderResponse>> {
  AddOrderVm() : super(BaseState());

  addOrder(
      {required List<ProductOrder> products,
      required Address address,
      required double deliveryFee,
      Reward? reward,
      String? note,
      required double serviceFee}) {
    if (state.isLoading || state.isSuccess) return;
    emit(state.copyWith(isLoading: true));
    apiInterceptor(
      apiCall: () async {
        final result = await addOrderService(
            address: address,
            note: note,
            reward: reward,
            deliveryFee: deliveryFee,
            products: products,
            serviceFee: serviceFee);
        emit(state.copyWith(isSuccess: true, data: result));
      },
      orElse: (error) {
        emit(state.copyWith(exception: error));
      },
    );
  }
}
