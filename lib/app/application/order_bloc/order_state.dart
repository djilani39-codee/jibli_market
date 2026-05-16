part of 'order_bloc.dart';

enum OrderStates {
  loading,
  loaded,
  added,
  sending,
  error,
}

class OrderState {
  final OrderStates orderState;
  final List<o.OrderM> orders;
  String? msg;

  OrderState({
    required this.orderState,
    required this.orders,
    this.msg,
  });

  OrderState copyWith({
    OrderStates? orderState,
    List<o.OrderM>? orders,
    String? msg,
  }) =>
      OrderState(
          orderState: orderState ?? this.orderState,
          orders: orders ?? this.orders,
          msg: msg ?? this.msg);
}
