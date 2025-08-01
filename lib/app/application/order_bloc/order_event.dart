part of 'order_bloc.dart';

abstract class OrderEvent {}

class OnGetAllOrdersRequested extends OrderEvent {}

class OnAddNewOrder extends OrderEvent {
  List<ProductOrder> _products;

  List<ProductOrder> get products => _products;

  set products(List<ProductOrder> products) {
    _products = products;
  }

  final Address address;
  final double deliveryFee;
  final double serviceFee;
  final Reward? reward;
  final String? note;

  OnAddNewOrder(
    this._products,
    this.address,
    this.deliveryFee,
    this.reward,
    this.note,
    this.serviceFee,
  );
}
