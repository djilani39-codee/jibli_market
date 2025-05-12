part of 'product_order_bloc.dart';

abstract class ProductOrderEvent {}

class OnQuantityChanged extends ProductOrderEvent {
  final double quantity;

  OnQuantityChanged(this.quantity);
}

class OnProductOrderUpdated extends ProductOrderEvent {
  final double quantity;
  final List<Option> options;
  final Product product;
  final double price;

  OnProductOrderUpdated({
    required this.quantity,
    required this.options,
    required this.product,
    required this.price,
  });
}

class OnOptionAdded extends ProductOrderEvent {
  final Option option;

  OnOptionAdded(this.option);
}

class OnOptionRemoved extends ProductOrderEvent {
  final Option option;

  OnOptionRemoved(this.option);
}
