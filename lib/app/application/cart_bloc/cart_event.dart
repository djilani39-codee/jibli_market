part of 'cart_bloc.dart';

abstract class CartEvent {}

class OnProductOrderAddRequested extends CartEvent {
  final double price;
  final double quantity;
  final List<Option> options;
  final Product product;
  final Reward reward;

  OnProductOrderAddRequested({
    required this.price,
    required this.quantity,
    required this.options,
    required this.product,
    required this.reward,
  });
}

class OnCartUpdated extends CartEvent {
  final Product product;
  final double? quantity;
  final List<Option>? options;
  final Reward reward;

  OnCartUpdated({
    required this.product,
    this.quantity,
    this.options,
    required this.reward,
  });
}

class OnProductOrderRemoveRequested extends CartEvent {
  final Product product;
  final Reward reward;

  OnProductOrderRemoveRequested({
    required this.product,
    required this.reward,
  });
}

class OnInitializeCart extends CartEvent {}
