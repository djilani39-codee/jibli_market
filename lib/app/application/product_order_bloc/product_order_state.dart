part of 'product_order_bloc.dart';

class ProductOrderState {
  final double quantity;
  final double price;
  final List<Option> options;
  final double optionsPrice;

  ProductOrderState({
    required this.quantity,
    required this.price,
    required this.options,
    required this.optionsPrice,
  });

  ProductOrderState copyWith({
    double? quantity,
    double? price,
    List<Option>? options,
    double? optionsPrice,
  }) =>
      ProductOrderState(
        quantity: quantity ?? this.quantity,
        price: price ?? this.price,
        options: options ?? this.options,
        optionsPrice: optionsPrice ?? this.optionsPrice,
      );
}
