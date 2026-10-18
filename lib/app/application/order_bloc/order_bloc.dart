import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../models/address.dart';
import '../../../models/gift.dart';
import '../../../models/product_order.dart';
import '../../infrastructure/repositories/order_repository.dart';
import '../../../models/order.dart'as o;

part 'order_event.dart';

part 'order_state.dart';

// @injectable
class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final OrderRepository _orderRepository;

  OrderBloc(this._orderRepository)
      : super(OrderState(
          orderState: OrderStates.loading,
          orders: [],
        )) {
    on<OnGetAllOrdersRequested>((event, emit) async {
      emit(state.copyWith(orderState: OrderStates.loading));
      final either = await _orderRepository.getOrders(0);
      // either.fold(
      //   (failure) => emit(
      //       state.copyWith(orderState: OrderStates.error, msg: failure.cause)),
      //   (orders) => emit(state.copyWith(
      //       orderState: OrderStates.loaded, orders: orders.data)),
      // );
    });
    on<OnAddNewOrder>((event, emit) async {
      emit(state.copyWith(orderState: OrderStates.sending));
      final either = await _orderRepository.addOrder(
        products: applyCoupon(event.products, event.reward),
        address: event.address,
        deliveryFee: event.deliveryFee,
        reward: event.reward,
        note: event.note,
        serviceFee: event.serviceFee,
      );

      either.fold(
        (failure) {
          emit(state.copyWith(
              orderState: OrderStates.error, msg: failure.cause));
        },
        (order) {
          emit(state.copyWith(orderState: OrderStates.added));
        },
      );
    });
  }

  List<ProductOrder> applyCoupon(List<ProductOrder> products, Reward? reward) {
    var discountValue = reward?.value;
    // for (var productOrder in products) {
    //   if (discountValue != null &&
    //       discountValue > 0 &&
    //       reward?.type == RewardType.discount) {
    //     if (discountValue > productOrder.price! * productOrder.quantity!) {
    //       discountValue = discountValue -
    //           (productOrder.price! * productOrder.quantity!).toInt();
    //       productOrder.price = 0;
    //     } else {
    //       productOrder.price =
    //           productOrder.price! - (discountValue / productOrder.quantity!);
    //       discountValue = 0;
    //     }
    //   }
    // }
    return products;
  }
}
